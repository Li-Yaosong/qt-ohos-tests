# the minimum version of CMake.
cmake_minimum_required(VERSION 3.5.0)
project(entry)

if(DEFINED PACKAGE_FIND_FILE)
    include(${PACKAGE_FIND_FILE})
endif()

if(OHOS)
    include(Qt5OpenHarmonySupport.cmake)
    add_library(entry SHARED main.cpp)
    set(USE_QIMAGE_FORMATS ON)
    setup_qt_for_openharmony(entry
        Core
        Widgets
        Gui
        Network
        PrintSupport
        Concurrent
        Xml
        OpenGL
        Sql
        Bluetooth
        Nfc
        Qml
        Quick
        QuickParticles
        QuickShapes
        Bodymovin
        Multimedia
        MultimediaWidgets
        MultimediaQuick
        Sensors
        Charts
        3DCore
        3DAnimation
        3DExtras
        3DInput
        3DLogic
        3DQuick
        3DQuickAnimation
        3DQuickExtras
        3DQuickInput
        3DQuickRender
        3DQuickScene2D
        3DRender
        DataVisualization
        NetworkAuth
        Purchasing
        QuickControls2
        QuickTemplates2
        Quick3D
        Quick3DAssetImport
        Quick3DRender
        Quick3DRuntimeRender
        Quick3DUtils
        RemoteObjects
        Svg
        DocGallery
        Feedback
        Scxml
        TextToSpeech
        WebChannel
        XmlPatterns
        Test
    )
    target_link_libraries(entry PUBLIC libnet_connection.so )
    add_library(plugins_platforms_qopenharmony SHARED napi_init.cpp)
    target_link_libraries(plugins_platforms_qopenharmony PUBLIC libace_napi.z.so )
else()
    set(CMAKE_AUTOUIC ON)
    set(CMAKE_AUTOMOC ON)
    set(CMAKE_AUTORCC ON)

    set(CMAKE_CXX_STANDARD 17)
    find_package(Qt5Core REQUIRED)
    find_package(Qt5Widgets REQUIRED)
    find_package(Qt5Gui REQUIRED)
    find_package(Qt5Network REQUIRED)
    find_package(Qt5Test REQUIRED)

    add_executable(entry main.cpp)
    target_link_libraries(entry PRIVATE
        Qt5::Core
        Qt5::Widgets
        Qt5::Gui
        Qt5::Network
        Qt5::Test
    )
endif()
target_link_libraries(entry PRIVATE
    Qt5::CorePrivate
    Qt5::GuiPrivate
    Qt5::WidgetsPrivate
)
