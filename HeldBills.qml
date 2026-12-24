import QtQuick
import QtQuick.Controls
import QtQuick.Window

Rectangle {
    anchors.fill: parent
    color: "#F5F5F5"

    Column {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Row {
            spacing: 10
            Button {
                text: "⬅ Back"
                onClicked: Window.window.currentScreen = "dashboard"
            }
            Text {
                text: "Held Bills"
                font.pixelSize: 28
                font.bold: true
            }
        }

        Text {
            text: "Yahan wo bill aayenge jo tumne Hold kiye the"
            font.pixelSize: 14
            color: "grey"
        }

        Rectangle {
            width: parent.width
            height: 60
            color: "white"
            border.color: "#DDDDDD"
            Text {
                anchors.centerIn: parent
                text: "Bill #1 - Doodh, Bread - Rs. 450 - Resume"
                font.pixelSize: 16
            }
            MouseArea {
                anchors.fill: parent
                onClicked: Window.window.currentScreen = "billing"
            }
        }

        Rectangle {
            width: parent.width
            height: 60
            color: "white"
            border.color: "#DDDDDD"
            Text {
                anchors.centerIn: parent
                text: "Bill #2 - Chai, Cheeni - Rs. 320 - Resume"
                font.pixelSize: 16
            }
            MouseArea {
                anchors.fill: parent
                onClicked: Window.window.currentScreen = "billing"
            }
        }

        Button {
            text: "Billing pe wapis jao"
            onClicked: Window.window.currentScreen = "billing"
        }
    }
}