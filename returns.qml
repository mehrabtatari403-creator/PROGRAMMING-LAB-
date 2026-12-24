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
                text: "Returns - Wapsi"
                font.pixelSize: 28
                font.bold: true
            }
        }

        TextField {
            placeholderText: "Bill Number likho - jaise 101"
            width: 300
        }

        TextField {
            placeholderText: "Wapis wali cheez - jaise Doodh"
            width: 300
        }

        TextField {
            placeholderText: "Wajah - Kharab / Galat"
            width: 300
        }

        Button {
            text: "Return Karo"
            onClicked: returnMsg.text = "Return ho gaya! Paise wapis kar do."
        }

        Text {
            id: returnMsg
            font.pixelSize: 16
            color: "green"
            font.bold: true
        }
    }
}