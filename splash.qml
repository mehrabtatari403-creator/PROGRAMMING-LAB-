import QtQuick
import QtQuick.Controls

Rectangle {
    anchors.fill: parent
    color: "#1E3A34"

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
            text: "Fast Billing • Easy Returns • Smart Shop"
            font.pixelSize: 18
            color: "#C8E6C9"
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            text: "Loading..."
            font.pixelSize: 14
            color: "white"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}