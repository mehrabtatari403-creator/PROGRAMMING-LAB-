cmake_minimum_required(VERSION 3.16)

project(GroceryPOS VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appGroceryPOS
    main.cpp
)

qt_add_qml_module(appGroceryPOS
    URI GroceryPOS
    QML_FILES
        Main.qml
        Billing.qml
        HeldBills.qml
        MoreHub.qml
        splash.qml
        login.qml
        dashboard.qml
        invoice.qml
        returns.qml
        Customers.qml
        Management.qml
        StockPage.qml
        PurchasePage.qml
        PurchaseHistory.qml
        BarcodePage.qml
        ExpiryPage.qml
        StockCount.qml
        PurchaseReturns.qml
        ReorderList.qml
    SOURCES
        productstore.h
        productstore.cpp
        purchasestore.h
        purchasestore.cpp
)

set_target_properties(appGroceryPOS PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appGroceryPOS PRIVATE Qt6::Quick)

install(TARGETS appGroceryPOS
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
