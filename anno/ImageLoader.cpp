// Anno Labeling Tool
// 2020-2024 (c) urobots GmbH, https://urobots.io/en/portfolio/anno/

#include "ImageLoader.h"
#include "FilesystemInterface.h"
#include <QImage>
#ifdef ANNO_USE_OPENCV
#pragma warning(disable: 4996)
#include <ImfHeader.h>
#include <ImfInputFile.h>
#include <ImfIO.h>
#include <ImfAttribute.h>
#include <ImfStringAttribute.h>
#endif

using namespace std;

ImageLoader::ImageLoader(QObject *parent)
	: QThread(parent)
{
}

ImageLoader::~ImageLoader()
{
}

void ImageLoader::StartLoading(QString filename, std::shared_ptr<FilesystemInterface> filesystem, std::shared_ptr<ImageConverter> converter) {
	filename_ = filename;
    converter_ = converter;
    filesystem_ = filesystem;
	start();
}

#ifdef ANNO_USE_OPENCV
class MemStream : public Imf::IStream
{
    QByteArray buffer_;
    uint64_t pos_ = 0;

public:
    MemStream(QByteArray buffer) : Imf::IStream("memory"), buffer_(buffer), pos_(0) {}

    bool read(char c[/*n*/], int n) override {
        if (pos_ + n < uint64_t(buffer_.size())) {
            memcpy(&c[0], buffer_.data() + pos_, n);
            pos_ += n;
            return true;
        }
        else {
            return false;
        }
    }
    uint64_t tellg() override { return pos_; }
    void seekg(uint64_t pos) override { pos_ = pos; }
    void clear() override {}
};

#endif

namespace {
void GetProperties(const QImage& image, const QByteArray& buffer, ImagePropertiesList &props) {
    props.push_back({ "Size", QString("%0 bytes").arg(buffer.size()) });
    props.push_back({ "Width", QString("%0 pix").arg(image.width()) });
    props.push_back({ "Height", QString("%0 pix").arg(image.height()) });
    for (auto key : image.textKeys()) {
        props.push_back({ key, image.text(key) });
    }
}
}

void ImageLoader::run() {
    auto buffer = filesystem_->LoadFile(filename_);
    bool image_ok = true;

    if (buffer.size()) {
#ifdef ANNO_USE_OPENCV
        if (filename_.endsWith("exr")) {
            cv::Mat rawData(1, int(buffer.size()), CV_8UC1, (void*)buffer.data());
            image_ = cv::imdecode(rawData, cv::IMREAD_ANYCOLOR | cv::IMREAD_ANYDEPTH);
            if (image_.empty()) {
                error_text_ = tr("Cannot load file %0").arg(filename_);
                image_ok = false;
            }

            properties_.push_back({ "Size", QString("%0 bytes").arg(buffer.size()) });
            properties_.push_back({ "Width", QString("%0 pix").arg(image_.cols) });
            properties_.push_back({ "Height", QString("%0 pix").arg(image_.rows) });
        
            MemStream ms(buffer);
            Imf::InputFile input(ms);
            auto header = input.header();
            for (auto i = header.begin(); i != header.end(); ++i) {
                if (auto text = dynamic_cast<Imf::StringAttribute*>(&i.attribute())) {
                    properties_.push_back({
                        QString::fromLatin1(i.name()),
                        QString::fromLatin1(text->value().c_str())
                        });
                }                                
            }
        }    
        else {
            QImage image;
            image.loadFromData(buffer);
            if (image.isNull()) {
                error_text_ = tr("Cannot load file %0").arg(filename_);
                image_ok = false;
            }
            image = image.convertToFormat(QImage::Format_BGR888);
            cv::Mat(image.height(), image.width(), CV_8UC3, (cv::Scalar*)image.bits(), image.bytesPerLine()).copyTo(image_);

            ::GetProperties(image, buffer, properties_);
        }
#else
        QImage image;
        image.loadFromData(buffer);
        image_ = image;
        image_ok = !image_.isNull();

        ::GetProperties(image, buffer, properties_);
#endif
    }

    if (converter_ && image_ok) {
        image_ = converter_->ConvertImage(image_, filename_, filesystem_, error_text_);
    }
}

