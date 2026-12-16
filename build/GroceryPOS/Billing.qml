import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    width: 900
    height: 600

    Rectangle {
        anchors.fill: parent
        color: "#F5F5F5"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 15

            Text {
                text: "🧾 Billing - Grocery POS"
                font.pixelSize: 28
                font.bold: true
                color: "#1DB954"
            }

            // Product Row 1
            Rectangle {
                Layout.fillWidth: true
                height: 60
                color: "white"
                radius: 10
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    Text { text: "🍎 Apple - Rs 150"; font.pixelSize: 18; Layout.fillWidth: true }
                    Text { text: "Qty: 2"; font.pixelSize: 18 }
                    Text { text: "Rs 300"; font.pixelSize: 18; font.bold: true }
                }
            }

            // Product Row 2
            Rectangle {
                Layout.fillWidth: true
                height: 60
                color: "white"
                radius: 10
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    Text { text: "🥛 Milk - Rs 250"; font.pixelSize: 18; Layout.fillWidth: true }
                    Text { text: "Qty: 1"; font.pixelSize: 18 }
                    Text { text: "Rs 250"; font.pixelSize: 18; font.bold: true }
                }
            }

            // Total Box
            Rectangle {
                Layout.fillWidth: true
                height: 70
                color: "#1DB954"
                radius: 10
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 15
                    Text { text: "TOTAL"; font.pixelSize: 22; font.bold: true; color: "white"; Layout.fillWidth: true }
                    Text { text: "Rs 550"; font.pixelSize: 24; font.bold: true; color: "white" }
                }
            }

            Button {
                text: "Print Invoice 🖨️"
                Layout.fillWidth: true
                height: 50
                font.pixelSize: 18
                onClicked: console.log("Invoice Printed")
            }
        }
    }
}