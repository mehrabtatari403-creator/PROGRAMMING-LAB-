import QtQuick
import QtQuick.Controls
import QtQuick.Window

Rectangle {
    anchors.fill: parent
    color: "#F5F5F5"

    property int total: 0

    Column {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 10

        Row {
            spacing: 10
            Button {
                text: "⬅ Back"
                onClicked: ApplicationWindow.window.currentScreen = "dashboard"
            }
            Text {
                text: "Billing"
                font.pixelSize: 28
                font.bold: true
            }
        }

        Row {
            spacing: 10
            TextField {
                id: itemName
                placeholderText: "Cheez ka naam likho - jaise Doodh"
                width: 300
            }
            TextField {
                id: itemPrice
                placeholderText: "Price"
                width: 120
                inputMethodHints: Qt.ImhDigitsOnly
            }
            Button {
                text: "Add +"
                onClicked: {
                    if (itemName.text !== "" && itemPrice.text !== "") {
                        cartModel.append({"name": itemName.text, "price": Number(itemPrice.text)})
                        total += Number(itemPrice.text)
                        itemName.text = ""
                        itemPrice.text = ""
                    }
                }
            }
        }

        ListView {
            width: parent.width
            height: 280
            model: ListModel { id: cartModel }
            delegate: Rectangle {
                width: parent.width
                height: 40
                color: "white"
                border.color: "#DDDDDD"
                Row {
                    anchors.centerIn: parent
                    spacing: 20
                    Text { text: name; font.pixelSize: 16; width: 200 }
                    Text { text: "Rs. " + price; font.pixelSize: 16; font.bold: true }
                }
            }
        }

        Text {
            text: "Total: Rs. " + total
            font.pixelSize: 24
            font.bold: true
        }

        Row {
            spacing: 10
            Button {
                text: "⏸ Hold Bill"
                onClicked: ApplicationWindow.window.currentScreen = "held"
            }
            Button {
                text: "🧾 Checkout / Invoice"
                onClicked: ApplicationWindow.window.currentScreen = "invoice"
            }
            Button {
                text: "Clear"
                onClicked: { cartModel.clear(); total = 0 }
            }
        }

        Text {
            text: "Test ke liye: Doodh 200 likh ke Add dabao"
            color: "grey"
            font.pixelSize: 12
        }
    }
}