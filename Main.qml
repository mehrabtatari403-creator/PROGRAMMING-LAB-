import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: root
    width: 1100
    height: 700
    visible: true
    title: "Grocery POS"

    property string currentScreen: "splash"
    Timer {
        interval: 2000
        running: currentScreen === "splash"
        repeat: false
        onTriggered: currentScreen = "login"
    }

    Loader {
        id: mainLoader
        anchors.fill: parent
        source: {
            if (currentScreen === "splash") return "splash.qml"
            if (currentScreen === "login") return "login.qml"
            if (currentScreen === "dashboard") return "dashboard.qml"
            if (currentScreen === "billing") return "Billing.qml"
            if (currentScreen === "held") return "HeldBills.qml"
            if (currentScreen === "returns") return "returns.qml"
            if (currentScreen === "invoice") return "invoice.qml"
            if (currentScreen === "more") return "MoreHub.qml"
            return "dashboard.qml"
        }
    }
}