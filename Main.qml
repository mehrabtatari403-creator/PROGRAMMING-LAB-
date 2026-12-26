import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: root
    width: 1100
    height: 700
    visible: true
    title: "Tatari Super Market"

    property string currentScreen: "splash"

    Timer {
        interval: 2000
        running: root.currentScreen === "splash"
        repeat: false
        onTriggered: root.currentScreen = "login"
    }

    Loader {
        id: mainLoader
        anchors.fill: parent

        source: {
            if (root.currentScreen === "splash") return "splash.qml"
            if (root.currentScreen === "login") return "login.qml"
            if (root.currentScreen === "dashboard") return "dashboard.qml"
            if (root.currentScreen === "billing") return "Billing.qml"
            if (root.currentScreen === "held") return "HeldBills.qml"
            if (root.currentScreen === "returns") return "returns.qml"
            if (root.currentScreen === "invoice") return "invoice.qml"
            if (root.currentScreen === "more") return "MoreHub.qml"

            if (root.currentScreen === "stock") return "StockPage.qml"
            if (root.currentScreen === "purchase") return "PurchasePage.qml"
            if (root.currentScreen === "history") return "PurchaseHistory.qml"
            if (root.currentScreen === "barcode") return "BarcodePage.qml"
            if (root.currentScreen === "expiry") return "ExpiryPage.qml"
            if (root.currentScreen === "stockcount") return "StockCount.qml"
            if (root.currentScreen === "purchasereturns") return "PurchaseReturns.qml"
            if (root.currentScreen === "reorder") return "ReorderList.qml"

            if (root.currentScreen === "management") return "Management.qml"
            if (root.currentScreen === "customers") return "Customers.qml"

            return "dashboard.qml"
        }
    }
}
