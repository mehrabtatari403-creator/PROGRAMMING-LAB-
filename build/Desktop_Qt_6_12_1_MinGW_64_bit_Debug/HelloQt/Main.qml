import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    width: 1000
    height: 650
    minimumWidth: 400
    minimumHeight: 400
    visible: true
    title: qsTr("Tatari Super Market")

    // "stock", "purchase" or "history"
    property string currentPage: "stock"

    Column {
        anchors.fill: parent
        spacing: 0

        Row {
            width: parent.width
            height: 55
            spacing: 10
            padding: 10

            Button {
                text: "Stock Management"
                onClicked: currentPage = "stock"
            }

            Button {
                text: "Purchase Management"
                onClicked: currentPage = "purchase"
            }

            Button {
                text: "Purchase History"
                onClicked: currentPage = "history"
            }
        }

        Loader {
            width: parent.width
            height: parent.height - 55
            source: currentPage === "purchase" ? "PurchasePage.qml"
                  : currentPage === "history" ? "PurchaseHistory.qml"
                  : "StockPage.qml"
        }
    }
}