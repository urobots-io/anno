QT += core gui opengl network qml

greaterThan(QT_MAJOR_VERSION, 4) {
    QT += widgets
}
greaterThan(QT_MAJOR_VERSION, 5) {
    QT += openglwidgets core5compat
}

CONFIG += c++17

# Headers of Qt 6.10.0 use __yield() without declaring it, which is an error with Xcode 27
# (QT_ARCH is x86_64 for universal Qt builds, -Xarch_arm64 applies the option to arm64 only)
macx: QMAKE_CXXFLAGS += -Xarch_arm64 -includearm_acle.h

# The following define makes your compiler emit warnings if you use
# any Qt feature that has been marked deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# Use Precompiled headers (PCH)
PRECOMPILED_HEADER = stdafx.h

# generate git_info.cpp
versionTarget.target = git_info.cpp
win32: versionTarget.commands += cd $$PWD && call scripts/generate_git_info.bat
else: versionTarget.commands += cd $$PWD; bash scripts/generate_git_info.sh
versionTarget.depends = FORCE
QMAKE_EXTRA_TARGETS += versionTarget
PRE_TARGETDEPS += git_info.cpp
!win32 {
    # update git_info.cpp before it is compiled, also if the build folder is not the source folder
    versionObject.target = git_info.o
    versionObject.depends = git_info.cpp
    QMAKE_EXTRA_TARGETS += versionObject
    # qmake does not find the path of a missing file (first build)
    !exists($$PWD/git_info.cpp): system(cd $$shell_quote($$PWD) && bash scripts/generate_git_info.sh)
}


# You can also make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    git_info.cpp \
    AboutDialog.cpp \
    ApplicationModel.cpp \
    CircleLabel.cpp ColorDisplayWidget.cpp \
    CreateLabelFileModelCommand.cpp \
    CustomPropertiesEditorTableItemDelegate.cpp \
    CustomPropertiesEditorTableModel.cpp \
    CustomPropertyTableItemDelegate.cpp \
    CustomPropertyTableModel.cpp \
    DeleteAllLabelsFileModelCommand.cpp \
    DeleteLabelFileModelCommand.cpp \
    Desktop3dWindow.cpp DesktopWidget.cpp \
    ElidedLabelWidget.cpp ErrorsListDialog.cpp \
    FileModel.cpp \
    Highlighter.cpp \
    FileTreeElement.cpp \
    FilenamesEditorWidget.cpp \
    ImageLoader.cpp ImageModel.cpp \
    ImageSettingsWidgetQt.cpp Label.cpp \
    LabelCategory.cpp \
    LabelDefinition.cpp \
    LabelDefinitionPropertiesWidget.cpp \
    ImagePropertiesTableModel.cpp \
    ImagePropertiesWidget.cpp \
    ImageModelQt.cpp \
    ImageModelOpenCV.cpp \
    ImageSettingsWidgetOpenCV.cpp \
    LabelDefinitionPropertiesDialog.cpp \
    LabelDefinitionsTreeModel.cpp \
    LabelHandle.cpp \
    LabelPropertiesWidget.cpp \
    LocalFilesystem.cpp \
    main.cpp \
    MainWindow.cpp messagebox.cpp \
    ModifyLabelCategoryFileModelCommand.cpp \
    ModifyLabelGeometryFileModelCommand.cpp \
    ModifyLabelTextFileModelCommand.cpp \
    NavigationModel.cpp \
    NavigationWidget.cpp \
    OrientedCircleLabel.cpp \
    OrientedPointLabel.cpp OrientedRectLabel.cpp \
    PointCloudDisplayWidget.cpp \
    PointLabel.cpp \
    PolygonLabel.cpp \
    PolylineLabel.cpp \
    ProjectDefinitionsDialog.cpp \
    ProjectSettingsWidget.cpp \
    PropertyTableModel.cpp \
    PropertyTableItemDelegate.cpp \
    PropertyDatabase.cpp \
    qjson_helpers.cpp \
    RecentActionsList.cpp \
    RectLabel.cpp \
    rest.cpp \
    RestDatasetFilesystem.cpp \
    SharedPropertiesEditorTableModel.cpp \
    ScriptPainter.cpp \
    settings.cpp \
    SourcePicturesTreeModel.cpp \
    StartupDialog.cpp \
    stdafx.cpp \
    Serialization.cpp \
    StampPropertiesEditorTableModel.cpp \
    SourcePicturesWidget.cpp \
    ToolLabel.cpp \
    ToolboxProxyModel.cpp \
    ToolboxWidget.cpp \
    VideoSlider.cpp \
    win_helpers.cpp

HEADERS += \
    CustomPropertiesEditorTableItemDelegate.h \
    ImagePropertiesTableModel.h \
    ImagePropertiesWidget.h \
    LabelDefinitionPropertiesDialog.h \
    StartupDialog.h \
    AboutDialog.h \
    ApplicationModel.h \
    ArcBall.h \
    CircleLabel.h \
    ColorDisplayWidget.h \
    ColoredVertexData.h \
    ColorTransformer.h \
    CustomPropertiesEditorTableModel.h \
    CreateLabelFileModelCommand.h \
    CustomProperty.h \
    CustomPropertyTableItemDelegate.h \
    CustomPropertyTableModel.h \
    DeleteAllLabelsFileModelCommand.h \
    DeleteLabelFileModelCommand.h \
    Desktop3dWindow.h \
    DesktopWidget.h \
    ElidedLabelWidget.h \
    ErrorsListDialog.h \
    FilenamesEditorWidget.h \
    FileModel.h \
    FilesystemInterface.h \
    FileTreeItemInfo.h \
    geometry.h \
    Highlighter.h \
    ImageConverter.h \
    ImageData.h \
    ImageLoader.h \
    FileTreeElement.h \
    ImageModel.h \
    ImageSettingsWidgetQt.h \
    ImageSettingsWidgetOpenCV.h \
    implement_q_property.h \
    Label.h \
    LabelCategory.h \
    LabelDefinition.h \
    LabelDefinitionPropertiesWidget.h \
    LabelDefinitionsTreeModel.h \
    LabelFactory.h \
    LabelHandle.h \
    LabelPropertiesWidget.h \
    LabelType.h \
    LocalFilesystem.h \
    MainWindow.h \
    messagebox.h \
    ModifyLabelCategoryFileModelCommand.h \
    ModifyLabelGeometryFileModelCommand.h \
    ModifyLabelTextFileModelCommand.h \
    NavigationModel.h \
    NavigationWidget.h \
    OrientedCircleLabel.h \
    OrientedPointLabel.h \
    OrientedRectLabel.h \
    PaintInfo.h \
    PointCloudDisplayShaders.h \
    PointCloudDisplayWidget.h \
    PointLabel.h \
    PolygonLabel.h \
    PolylineLabel.h \
    ProjectDefinitionsDialog.h \
    ProjectSettingsWidget.h \
    PropertyDatabase.h \
    ProxyLabel.h \
    qjson_helpers.h \
    RecentActionsList.h \
    RectLabel.h rest.h \
    RestDatasetFilesystem.h \
    PropertyTableModel.h \
    PropertyTableItemDelegate.h \
    ScriptPainter.h \
    settings.h SharedPropertyDefinition.h \
    SharedPropertiesEditorTableModel.h \
    SourcePicturesTreeModel.h \
    SourcePicturesWidget.h \
    migration_helpers.h \
    stdafx.h \
    Serialization.h \
    StampPropertiesEditorTableModel.h \
    ToolboxProxyModel.h \
    ToolboxWidget.h \
    ToolLabel.h win_helpers.h\
    VideoSlider.h \
    WorldInfo.h \
    earcut/earcut.hpp

FORMS += \
    AboutDialog.ui \
    Desktop3dWindow.ui \
    ErrorsListDialog.ui \
    ImageSettingsWidgetQt.ui \
    ImageSettingsWidgetOpenCV.ui \
    LabelDefinitionPropertiesWidget.ui \
    ImagePropertiesWidget.ui \
    LabelDefinitionPropertiesDialog.ui \
    LabelPropertiesWidget.ui \
    MainWindow.ui \
    NavigationWidget.ui \
    ProjectDefinitionsDialog.ui \
    ProjectSettingsWidget.ui \
    SourcePicturesWidget.ui \
    ToolboxWidget.ui \
    StartupDialog.ui

RESOURCES += MainWindow.qrc

# icon of the app bundle (Finder, Dock)
macx: ICON = Resources/anno.icns

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

# OpenCV and OpenEXR (optional, see opencv.pri)
include(opencv.pri)

# example projects next to the binary, for File > Open Example
win32 {
    CONFIG(debug, debug|release): EXAMPLES_OUT = $$OUT_PWD/debug/examples
    else: EXAMPLES_OUT = $$OUT_PWD/release/examples
    QMAKE_POST_LINK += xcopy /E /D /Y /I /Q $$shell_quote($$shell_path($$PWD/data/examples)) $$shell_quote($$shell_path($$EXAMPLES_OUT)) $$escape_expand(\\n\\t)
} else {
    macx: EXAMPLES_OUT = $$OUT_PWD/$${TARGET}.app/Contents/Resources/examples
    else: EXAMPLES_OUT = $$OUT_PWD/examples
    QMAKE_POST_LINK += mkdir -p $$shell_quote($$EXAMPLES_OUT) && cp -R $$shell_quote($$PWD/data/examples/.) $$shell_quote($$EXAMPLES_OUT/) $$escape_expand(\\n\\t)
}

# Windows libs
win32  {
    LIBS += Ole32.lib
    LIBS += User32.lib
}
