import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: root
    width: 1000
    height: 650
    minimumWidth: 400
    minimumHeight: 400
    visible: true
    title: qsTr("Tatari Super Market")

    // stock, purchase, history, barcode, expiry, stockcount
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
                onClicked:root.currentPage = "stock"
            }

            Button {
                text: "Purchase Management"
                onClicked:root.currentPage = "purchase"
            }

            Button {
                text: "Purchase History"
                onClicked:root.currentPage = "history"
            }
            Button {
                text: "Barcode Labels"
                onClicked:root.currentPage = "barcode"
            }

            Button {
                text: "Expiry Tracking"
                onClicked:root.currentPage = "expiry"
            }
            Button {
                text: "Stock Count"
                onClicked: root.currentPage = "stockcount"
            }
            Button {
                text: "Purchase Returns"
                onClicked: root.currentPage = "returns"
            }
            Button {
                text: "Reorder List"
                onClicked: root.currentPage = "reorder"
            }
        }

        Loader {
            width: parent.width
            height: parent.height - 55
            source: root.currentPage === "purchase" ? "PurchasePage.qml"
                  : root.currentPage === "history" ? "PurchaseHistory.qml"
                  : root.currentPage === "barcode" ? "BarcodePage.qml"
                  : root.currentPage === "expiry" ? "ExpiryPage.qml"
                  : root.currentPage === "stockcount" ? "StockCount.qml"
                  : root.currentPage === "returns" ? "PurchaseReturns.qml"
                  : root.currentPage === "reorder" ? "ReorderList.qml"
                  : "StockPage.qml"
        }
    }
}