import QtQuick
import QtQuick.Controls
import QtQuick.Window

Rectangle {
    anchors.fill: parent
    color: "white"

    Column {
        anchors.centerIn: parent
        spacing: 10
        width: 320

        Text {
            text: "GROCERY POS"
            font.pixelSize: 26
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: "------------------------------"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text { text: "Bill No: 101" }
        Text { text: "Doodh - Rs. 200" }
        Text { text: "Bread - Rs. 150" }
        Text { text: "Chai - Rs. 100" }

        Text {
            text: "------------------------------"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: "Total: Rs. 450"
            font.pixelSize: 20
            font.bold: true
        }

        Text {
            text: "Shukriya! Phir Aaiyega"
            color: "grey"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Row {
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter
            Button {
                text: "Print"
                onClicked: printMsg.text = "Print ke liye bhej diya!"
            }
            Button {
                text: "⬅ Dashboard"
                onClicked: Window.window.currentScreen = "dashboard"
            }
        }

        Text {
            id: printMsg
            color: "green"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}