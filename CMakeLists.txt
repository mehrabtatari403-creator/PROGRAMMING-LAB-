cmake_minimum_required(VERSION 3.16)

project(HelloQt VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appHelloQt
    main.cpp
)

qt_add_qml_module(appHelloQt
    URI HelloQt
    QML_FILES
    Main.qml
    StockPage.qml
    PurchasePage.qml
        PurchaseHistory.qml
        BarcodePage.qml
        ExpiryPage.qml
        StockCount.qml
        PurchaseReturns.qml
        ReorderList.qml
    SOURCES productstore.h productstore.cpp
    purchasestore.h purchasestore.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appHelloQt PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appHelloQt
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appHelloQt
    PRIVATE Qt6::Quick
)

install(TARGETS appHelloQt
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
