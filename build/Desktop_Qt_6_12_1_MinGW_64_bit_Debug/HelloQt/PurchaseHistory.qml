import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

Item {
    id: root

    // Saved purchases, newest first. Each entry: { index: position in the file, data: the purchase }
    property var purchases: []
    property string message: ""
    property bool messageIsError: false

    function showMessage(text, isError) {
        message = text
        messageIsError = isError
    }

    // Returns the list of purchases from purchases.json, or null if the file cannot be used
    function readPurchases() {
        var text = purchaseStore.loadJson()
        if (text === "ERROR")
            return null
        if (text === "")
            return []
        try {
            var list = JSON.parse(text)
            if (!Array.isArray(list))
                return null
            return list
        } catch (e) {
            return null
        }
    }

    function reload() {
        var list = readPurchases()
        if (list === null) {
            purchases = []
            showMessage("Could not read purchases.json.", true)
            return
        }
        var shown = []
        for (var i = list.length - 1; i >= 0; i--)
            shown.push({ index: i, data: list[i] })
        purchases = shown
    }

    // Marks one PENDING purchase as RECEIVED and adds its quantities to the stock
    function receivePurchase(index) {
        var list = readPurchases()
        if (list === null || index >= list.length) {
            showMessage("Could not read purchases.json.", true)
            return
        }
        var purchase = list[index]
        if (purchase.status !== "PENDING") {
            showMessage("This purchase is not pending.", true)
            reload()
            return
        }

        var oldProductsText = productStore.loadJson()
        if (oldProductsText === "" || oldProductsText === "ERROR") {
            showMessage("Could not read products.json. Open Stock Management once and try again.", true)
            return
        }
        var products
        try {
            products = JSON.parse(oldProductsText)
        } catch (e) {
            showMessage("products.json is damaged. Nothing was changed.", true)
            return
        }

        // Step 1: find every purchased product in the stock first
        var missing = []
        var matches = []
        for (var i = 0; i < purchase.items.length; i++) {
            var wanted = String(purchase.items[i].product).trim().toLowerCase()
            var found = -1
            for (var j = 0; j < products.length; j++) {
                if (String(products[j].name).trim().toLowerCase() === wanted) {
                    found = j
                    break
                }
            }
            if (found < 0)
                missing.push(purchase.items[i].product)
            else
                matches.push(found)
        }
        if (missing.length > 0) {
            showMessage("Not received. These products are not in Stock Management: "
                        + missing.join(", ") + ". Add them there first (same name).", true)
            return
        }

        // Step 2: add the quantities
        for (var k = 0; k < matches.length; k++) {
            var pr = products[matches[k]]
            pr.quantity = Number(pr.quantity) + Number(purchase.items[k].quantity)
        }

        // Step 3: save the stock, then the purchase status
        if (!productStore.saveJson(JSON.stringify(products, null, 2))) {
            showMessage("Could not save the stock. Nothing was changed.", true)
            return
        }

        purchase.status = "RECEIVED"
        purchase.receivedDate = Qt.formatDate(new Date(), "yyyy-MM-dd")
        if (!purchaseStore.saveJson(JSON.stringify(list, null, 2))) {
            productStore.saveJson(oldProductsText)   // put the old stock back
            showMessage("Could not save the purchase status. Stock was restored, nothing changed.", true)
            return
        }

        showMessage(purchase.id + " received. Stock updated.", false)
        reload()
    }

    Component.onCompleted: reload()

    Rectangle {
        anchors.fill: parent
        color: "#f8f9fb"
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 14

        Text {
            text: "Purchase History"
            font.pixelSize: 26
            font.bold: true
            color: "#191a21"
        }

        Text {
            text: "Receive goods to add the purchased quantity to the stock."
            font.pixelSize: 13
            color: "#777a87"
        }

        // Green / red message
        Rectangle {
            visible: root.message !== ""
            Layout.fillWidth: true
            implicitHeight: msgText.implicitHeight + 20
            radius: 8
            color: root.messageIsError ? "#fdecea" : "#e6f4ea"

            Text {
                id: msgText
                anchors.fill: parent
                anchors.margins: 10
                text: root.message
                wrapMode: Text.WordWrap
                font.bold: true
                color: root.messageIsError ? "#c62828" : "#2e7d32"
            }
        }

        Text {
            visible: root.purchases.length === 0
            text: "No purchases saved yet."
            color: "#777a87"
        }

        ListView {
            id: historyList
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 10
            model: root.purchases

            delegate: Rectangle {
                id: card
                required property var modelData

                readonly property var purchase: modelData.data
                readonly property int purchaseIndex: modelData.index
                readonly property string status: purchase.status ? purchase.status : "NO STATUS"

                width: historyList.width
                height: cardLayout.implicitHeight + 28
                radius: 10
                color: "white"
                border.color: "#e8e9ef"

                ColumnLayout {
                    id: cardLayout
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.margins: 14
                    spacing: 6

                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: (card.purchase.id ? card.purchase.id + " · " : "") + card.purchase.supplier
                            font.pixelSize: 16
                            font.bold: true
                            color: "#191a21"
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                        }

                        Rectangle {
                            implicitWidth: badge.implicitWidth + 20
                            implicitHeight: 24
                            radius: 12
                            color: card.status === "PENDING" ? "#fff3e0" : (card.status === "RECEIVED" ? "#e6f4ea" : "#eeeeee")

                            Text {
                                id: badge
                                anchors.centerIn: parent
                                text: card.status
                                font.pixelSize: 11
                                font.bold: true
                                color: card.status === "PENDING" ? "#ef6c00" : (card.status === "RECEIVED" ? "#2e7d32" : "#666666")
                            }
                        }
                    }

                    Text {
                        text: "Invoice " + card.purchase.invoice + " · " + card.purchase.date
                              + (card.purchase.receivedDate ? " · received " + card.purchase.receivedDate : "")
                        font.pixelSize: 12
                        color: "#777a87"
                    }

                    Repeater {
                        model: card.purchase.items ? card.purchase.items : []

                        delegate: Text {
                            required property var modelData
                            text: modelData.product + "  ×  " + modelData.quantity + "   @ Rs " + modelData.cost
                            font.pixelSize: 13
                            color: "#444444"
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Layout.topMargin: 4

                        Text {
                            text: "Total  Rs " + Number(card.purchase.total).toLocaleString(Qt.locale("en_US"), "f", 2)
                            font.pixelSize: 15
                            font.bold: true
                            color: "#363c82"
                            Layout.fillWidth: true
                        }

                        Button {
                            id: receiveButton
                            visible: card.status === "PENDING"
                            text: "Receive goods (GRN) & update stock"
                            implicitHeight: 38
                            onClicked: root.receivePurchase(card.purchaseIndex)

                            contentItem: Text {
                                text: receiveButton.text
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            background: Rectangle {
                                radius: 8
                                color: receiveButton.pressed ? "#1d62c4" : "#2781f6"
                            }
                        }
                    }
                }
            }
        }
    }
}