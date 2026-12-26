import QtQuick
import QtQuick.Controls
import QtQuick.Window

Rectangle {
    anchors.fill: parent
    color: "#F5F5F5"

    Flickable {
        anchors.fill: parent
        contentHeight: page.height + 40
        clip: true

        Column {
            id: page
            anchors.horizontalCenter: parent.horizontalCenter
            width: 400
            spacing: 12
            topPadding: 30

            Text {
                text: "Tatari Super Market"
                font.pixelSize: 30
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Text {
                text: "Select a screen"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Button {
                text: "Billing"
                width: parent.width
                onClicked: Window.window.currentScreen = "billing"
            }
            Button {
                text: "Held Bills"
                width: parent.width
                onClicked: Window.window.currentScreen = "held"
            }
            Button {
                text: "Returns"
                width: parent.width
                onClicked: Window.window.currentScreen = "returns"
            }
            Button {
                text: "Invoice"
                width: parent.width
                onClicked: Window.window.currentScreen = "invoice"
            }
            Button {
                text: "More Hub"
                width: parent.width
                onClicked: Window.window.currentScreen = "more"
            }
            Button {
                text: "Stock Management"
                width: parent.width
                onClicked: Window.window.currentScreen = "stock"
            }
            Button {
                text: "Purchase Management"
                width: parent.width
                onClicked: Window.window.currentScreen = "purchase"
            }
            Button {
                text: "Purchase History"
                width: parent.width
                onClicked: Window.window.currentScreen = "history"
            }
            Button {
                text: "Barcode Labels"
                width: parent.width
                onClicked: Window.window.currentScreen = "barcode"
            }
            Button {
                text: "Expiry Tracking"
                width: parent.width
                onClicked: Window.window.currentScreen = "expiry"
            }
            Button {
                text: "Stock Count"
                width: parent.width
                onClicked: Window.window.currentScreen = "stockcount"
            }
            Button {
                text: "Purchase Returns"
                width: parent.width
                onClicked: Window.window.currentScreen = "purchasereturns"
            }
            Button {
                text: "Reorder List"
                width: parent.width
                onClicked: Window.window.currentScreen = "reorder"
            }
            Button {
                text: "Management & Reports"
                width: parent.width
                onClicked: Window.window.currentScreen = "management"
            }
            Button {
                text: "Customers"
                width: parent.width
                onClicked: Window.window.currentScreen = "customers"
            }
        }
    }
}
