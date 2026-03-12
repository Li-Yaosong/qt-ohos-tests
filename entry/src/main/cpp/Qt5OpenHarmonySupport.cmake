set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

set(CMAKE_CXX_STANDARD 17)

set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})
include_directories(${NATIVERENDER_ROOT_PATH} ${NATIVERENDER_ROOT_PATH}/include)

if(${QT_PREFIX} STREQUAL "")
    message(FATAL_ERROR "QT_PREFIX is not set. Please set QT_PREFIX to the path of your Qt installation.")
endif()
set(QT_INSTALL_PREFIX ${QT_PREFIX})
set(QT_INSTALL_HEADERS ${QT_INSTALL_PREFIX}/include)
set(QT_INSTALL_LIBS ${QT_INSTALL_PREFIX}/lib)
set(QT_INSTALL_BINS ${QT_INSTALL_PREFIX}/bin)
set(QT_INSTALL_PLUGINS ${QT_INSTALL_PREFIX}/plugins)
set(QT_INSTALL_IMPORTS ${QT_INSTALL_PREFIX}/imports)
set(QT_INSTALL_QML ${QT_INSTALL_PREFIX}/qml)
list(APPEND CMAKE_FIND_ROOT_PATH ${QT_PREFIX})
option(USE_QGIF off)
option(USE_QICNS off)
option(USE_QICON off)
option(USE_QJPEG off)
option(USE_QTGA off)
option(USE_QTIFF off)
option(USE_QWBMP off)
option(USE_QWEBP off)
option(USE_QIMAGE_FORMATS off)

function(find_module list_module value result_var)
    list(FIND ${list_module} "${value}" index)
    if(index EQUAL -1)
        set(${result_var} FALSE PARENT_SCOPE)
    else()
        set(${result_var} TRUE PARENT_SCOPE)
    endif()
endfunction()

macro(setup_qt_for_openharmony TARGET_NAME)
    if(ARGC LESS 2)
        message(FATAL_ERROR "Usage: setup_qt_for_openharmony(<target> <QtModule1> <QtModule2> ...)")
    endif()
    if(USE_QIMAGE_FORMATS)
        set(USE_QGIF on)
        set(USE_QICNS on)
        set(USE_QICON on)
        set(USE_QJPEG on)
        set(USE_QTGA on)
        set(USE_QTIFF on)
        set(USE_QWBMP on)
        set(USE_QWEBP on)
    endif()
    set(modules ${ARGV})
    list(REMOVE_AT modules 0)

    # Find the Qt package.
    find_package(QT NAMES Qt5 Qt6 REQUIRED COMPONENTS Core)
    find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS ${modules})

    # Link the plugins_platforms_qopenharmony.
    target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QOpenHarmonyPlatformIntegrationPlugin)

    # Link each module.
    foreach(module ${modules})
        target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::${module})
    endforeach()
    find_module(modules "Gui" hasGui)
    if(hasGui)
        if(USE_QGIF)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QGifPlugin)
        endif()
        if(USE_QICNS)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QICNSPlugin)
        endif()
        if(USE_QICON)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QICOPlugin)
        endif()
        if(USE_QJPEG)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QJpegPlugin)
        endif()
        if(USE_QTGA)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QTgaPlugin)
        endif()
        if(USE_QTIFF)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QTiffPlugin)
        endif()
        if(USE_QWBMP)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QWbmpPlugin)
        endif()
        if(USE_QWEBP)
            target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QWebpPlugin)
        endif()
    endif()
    # If you use the Multimedia module, you also need to connect to the Audio and Mediaservice plug-in libraries
    find_module(modules "Multimedia" hasMultimedia)
    if(hasMultimedia)
        target_link_libraries(${TARGET_NAME} PRIVATE
            Qt${QT_VERSION_MAJOR}::AudioCaptureServicePlugin
            Qt${QT_VERSION_MAJOR}::QOPenHarmonyMediaServicePlugin)
    endif()

    # If you use the Network module, you also need to connect to the Network plug-in library
    find_module(modules "Network" hasNetwork)
    if(hasNetwork)
        target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QGenericEnginePlugin)
    endif()

    # If you use the PrintSupport module, you also need to connect to the PrintSupport plug-in library
    find_module(modules "PrintSupport" hasPrintSupport)
    if(hasPrintSupport)
        target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QOpenHarmonyPrinterSupportPlugin)
    endif()

    # If you use the SerialBus module, you also need to connect to the SerialBus plug-in library
    find_module(modules "SerialBus" hasSerialBus)
    if(hasSerialBus)
        target_link_libraries(${TARGET_NAME} PRIVATE
            Qt${QT_VERSION_MAJOR}::PassThruCanBusPlugin
            Qt${QT_VERSION_MAJOR}::PeakCanBusPlugin
            Qt${QT_VERSION_MAJOR}::SocketCanBusPlugin
            Qt${QT_VERSION_MAJOR}::TinyCanBusPlugin
            Qt${QT_VERSION_MAJOR}::VirtualCanBusPlugin)
    endif()

    # If you use the Sql module, you also need to connect to the Sql plug-in library
    find_module(modules "Sql" hasSql)
    if(hasSql)
        target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QSQLiteDriverPlugin)
    endif()

    # If you use the Svg module, you also need to connect to the Svg plug-in library
    find_module(modules "Svg" hasSvg)
    if(hasSvg)
        target_link_libraries(${TARGET_NAME} PRIVATE Qt${QT_VERSION_MAJOR}::QSvgPlugin Qt${QT_VERSION_MAJOR}::QSvgIconPlugin)
    endif()
    find_module(modules "Quick" hasQuick)
    if(hasQuick)
        find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS QmlWorkerScript QuickTest QuickWidgets)
        target_link_libraries(${TARGET_NAME} PRIVATE 
        Qt${QT_VERSION_MAJOR}::QmlWorkerScript
        Qt${QT_VERSION_MAJOR}::QuickTest
        Qt${QT_VERSION_MAJOR}::QuickWidgets
#        Qt${QT_VERSION_MAJOR}::QuickTemplates2
#        Qt${QT_VERSION_MAJOR}::QuickControls2
        )
    endif()

    find_module(modules "3DQuickRender" hasQuick)
    if(hasQuick)
        target_link_libraries(${TARGET_NAME} PRIVATE
        Qt${QT_VERSION_MAJOR}::OpenGLRendererPlugin
        )
    endif()

    find_module(modules "Sensors" hasSensors)
    if(hasSensors)
        target_link_libraries(${TARGET_NAME} PRIVATE
        Qt${QT_VERSION_MAJOR}::genericSensorPlugin
        Qt${QT_VERSION_MAJOR}::OPenHarmonySensorPlugin
        Qt${QT_VERSION_MAJOR}::QCounterGesturePlugin
        Qt${QT_VERSION_MAJOR}::QShakeSensorGesturePlugin
        Qt${QT_VERSION_MAJOR}::QtSensorGesturePlugin
        )
    endif()

    find_module(modules "TextToSpeech" hasTextToSpeech)
        if(hasTextToSpeech)
            target_link_libraries(${TARGET_NAME} PRIVATE
            Qt${QT_VERSION_MAJOR}::genericSensorPlugin
            Qt${QT_VERSION_MAJOR}::OPenHarmonySensorPlugin
            Qt${QT_VERSION_MAJOR}::QCounterGesturePlugin
            Qt${QT_VERSION_MAJOR}::QShakeSensorGesturePlugin
            Qt${QT_VERSION_MAJOR}::QtSensorGesturePlugin
            )
        endif()
    # Get the QT_ENABLED_PRIVATE_FEATURES property of the Qt5::Gui module
    get_property(features TARGET Qt${QT_VERSION_MAJOR}::Gui PROPERTY QT_ENABLED_PRIVATE_FEATURES)

    # Determine whether fontconfig support is enabled
    if(features MATCHES "fontconfig")
        target_link_libraries(${TARGET_NAME} PRIVATE
                ${QT_INSTALL_LIBS}/libfontconfig.so.1
                ${QT_INSTALL_LIBS}/libz.so.1
                ${QT_INSTALL_LIBS}/libxml2.so.2
                ${QT_INSTALL_LIBS}/liblzma.so.5)
    else()
        message(STATUS "FontConfig support is not enabled in Qt5::Gui")
    endif()
endmacro()
