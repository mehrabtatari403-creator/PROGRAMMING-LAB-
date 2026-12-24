import QtQuick
import QtQuick.Controls
import QtQuick.Window

Rectangle {
    anchors.fill: parent
    color: "#F5F5F5"

    Column {
        anchors.centerIn: parent
        spacing: 14
        width: 400

        Text {
            text: "Dashboard"
            font.pixelSize: 34
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: "Kis screen pe jana hai? Button dabao"
            font.pixelSize: 14
            color: "grey"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Button {
            text: "🧾 Billing - Bill Banao"
            width: parent.width
            onClicked: Window.window.currentScreen = "billing"
        }

        Button {
            text: "⏸️ Held Bills - Ruke Hue Bill"
            width: parent.width
            onClicked: Window.window.currentScreen = "held"
        }

        Button {
            text: "↩️ Returns - Wapsi"
            width: parent.width
            onClicked: Window.window.currentScreen = "returns"
        }

        Button {
            text: "🧾 Invoice - Parchi"
            width: parent.width
            onClicked: Window.window.currentScreen = "invoice"
        }

        Button {
            text: "⚙️ More Hub"
            width: parent.width
            onClicked: Window.window.currentScreen = "more"
        }
    }
}