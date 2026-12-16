import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 900
    height: 600
    visible: true
    title: "Grocery POS"

    property bool showBilling: false
    property bool showManagement: false
    property bool showCustomers: false

    // SPLASH SCREEN
    Rectangle {
        anchors.fill: parent
        color: "#1DB954"
        visible: !showBilling && !showManagement && !showCustomers

        Column {
            anchors.centerIn: parent
            spacing: 15
            Text {
                text: "🛒 Grocery POS"
                font.pixelSize: 48
                font.bold: true
                color: "white"
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Text {
                text: "Billing System - Member 1"
                font.pixelSize: 22
                color: "white"
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Text {
                text: "Loading..."
                font.pixelSize: 16
                color: "white"
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Button {
                text: "Go to Billing →"
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: showBilling = true
            }
            Button {
                text: "Go to Management →"
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: showManagement = true
            }
            Button {
    text: "Go to Customers & Credit →"
    anchors.horizontalCenter: parent.horizontalCenter
    onClicked: showCustomers = true
}
        }
    }

    // BILLING SCREEN
    Billing {
        anchors.fill: parent
        visible: showBilling
    }

    // MANAGEMENT SCREEN - Member 3
    Management {
        anchors.fill: parent
        visible: showManagement
    }
    Customers {
        anchors.fill: parent
        visible: showCustomers
    }
}
