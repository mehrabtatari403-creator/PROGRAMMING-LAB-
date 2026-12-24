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
                onClicked: ApplicationWindow.window.currentScreen = "dashboard"
            }
            Text {
                text: "More Hub"
                font.pixelSize: 28
                font.bold: true
            }
        }

        Button {
            text: "📦 Stock Dekho"
            width: 300
            onClicked: stockMsg.text = "Stock: Doodh 20, Bread 15, Chai 30"
        }

        Button {
            text: "👥 Customers"
            width: 300
            onClicked: stockMsg.text = "Total Customers: 45"
        }

        Button {
            text: "📊 Aaj Ki Sale"
            width: 300
            onClicked: stockMsg.text = "Aaj Ki Sale: Rs. 5,450"
        }

        Button {
            text: "⚙️ Settings"
            width: 300
            onClicked: stockMsg.text = "Settings jald aa rahi hain!"
        }

        Text {
            id: stockMsg
            font.pixelSize: 16
            color: "green"
            font.bold: true
        }
    }
}