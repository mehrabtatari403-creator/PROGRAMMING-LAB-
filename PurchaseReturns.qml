
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Item {
    id: root

    property var products: []
    property var returnHistory: []
    property int selectedIndex: -1
    property string selectedReason: "Damaged"
    property int returnQuantity: 1

    property real refundAmount: {
        if (selectedIndex < 0 || selectedIndex >= products.length)
            return 0
        returnQuantity * Number(products[selectedIndex].costPrice || 0)
    }

    function loadProducts() {
        var data = productStore.loadJson()

        if (!data || data === "ERROR") {
            products = []
            return
        }

        try {
            products = JSON.parse(data)
        } catch (e) {
            products = []
            console.log("Product JSON error:", e)
        }

        productBox.model = products.map(function(p) {
            return p.name + " (" + p.brand + ")"
        })

        if (products.length > 0)
            selectedIndex = 0
    }

    function processReturn() {
        if (selectedIndex < 0 || selectedIndex >= products.length)
            return

        var product = products[selectedIndex]

        if (returnQuantity < 1 || returnQuantity > Number(product.quantity))
            return

        var amount = returnQuantity * Number(product.costPrice || 0)

        var updatedProducts = products.slice()
        var updatedProduct = Object.assign({}, product)

        updatedProduct.quantity =
                Number(updatedProduct.quantity) - returnQuantity

        updatedProducts[selectedIndex] = updatedProduct

        var success = productStore.saveJson(
                    JSON.stringify(updatedProducts, null, 2))

        if (!success) {
            messageLabel.text = "Error: Could not save inventory!"
            return
        }

        returnHistory.unshift({
            name: product.name,
            quantity: returnQuantity,
            reason: selectedReason,
            amount: amount.toFixed(2),
            date: new Date().toLocaleDateString()
        })

        returnHistory = returnHistory.slice()

        products = updatedProducts
        messageLabel.text = "Return processed successfully!"

        returnQuantity = 1
        quantityBox.value = 1
        productBox.currentIndex = selectedIndex
        historyList.model = returnHistory
    }

    Component.onCompleted: loadProducts()

    Rectangle {
        anchors.fill: parent
        color: "#f5f7fb"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 22
            spacing: 16

            Label {
                text: "Purchase Returns"
                font.pixelSize: 25
                font.bold: true
                color: "#172554"
            }

            Label {
                text: "Manage products returned to suppliers"
                color: "#64748b"
                font.pixelSize: 13
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 440
                radius: 12
                color: "white"
                border.color: "#e2e8f0"

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 13

                    Label {
                        text: "New Purchase Return"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#1e293b"
                    }

                    Label { text: "Select Product" }

                    ComboBox {
                        id: productBox
                        Layout.fillWidth: true
                        model: []
                        onActivated: {
                            selectedIndex = currentIndex
                            quantityBox.to = selectedIndex >= 0
                                    ? Math.max(1, Number(products[selectedIndex].quantity))
                                    : 1
                            quantityBox.value = 1
                        }
                    }

                    Label { text: "Return Quantity" }

                    SpinBox {
                        id: quantityBox
                        Layout.fillWidth: true
                        from: 1
                        to: selectedIndex >= 0
                           ? Math.max(1, Number(products[selectedIndex].quantity))
                           : 1
                        value: 1
                        onValueChanged: returnQuantity = value
                    }

                    Label { text: "Reason for Return" }

                    ComboBox {
                        Layout.fillWidth: true
                        model: [
                            "Damaged",
                            "Expired",
                            "Defective",
                            "Wrong Product",
                            "Other"
                        ]
                        onActivated: selectedReason = currentText
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        height: 48
                        radius: 8
                        color: "#eff6ff"

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 12

                            Label {
                                text: "Return Amount"
                                color: "#1e40af"
                                font.bold: true
                            }

                            Item { Layout.fillWidth: true }

                            Label {
                                text: "Rs. " + refundAmount.toFixed(2)
                                color: "#1e40af"
                                font.bold: true
                            }
                        }
                    }

                    Button {
                        text: "Confirm Return"
                        Layout.fillWidth: true
                        enabled: selectedIndex >= 0 &&
                                 products.length > 0 &&
                                 returnQuantity > 0 &&
                                 returnQuantity <= Number(products[selectedIndex].quantity)
                        onClicked: processReturn()
                    }

                    Label {
                        id: messageLabel
                        text: ""
                        color: "#15803d"
                        wrapMode: Text.WordWrap
                    }
                }
            }

            Label {
                text: "Return History"
                font.pixelSize: 18
                font.bold: true
                color: "#172554"
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 12
                color: "white"
                border.color: "#e2e8f0"

                ListView {
                    id: historyList
                    anchors.fill: parent
                    anchors.margins: 12
                    clip: true
                    spacing: 8
                    model: returnHistory

                    delegate: Rectangle {
                        width: historyList.width
                        height: 76
                        radius: 8
                        color: "#f8fafc"

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 12

                            ColumnLayout {
                                spacing: 4

                                Label {
                                    text: modelData.name
                                    font.bold: true
                                    color: "#1e293b"
                                }

                                Label {
                                    text: "Qty: " + modelData.quantity +
                                          " | " + modelData.reason
                                    color: "#64748b"
                                    font.pixelSize: 12
                                }

                                Label {
                                    text: modelData.date
                                    color: "#94a3b8"
                                    font.pixelSize: 11
                                }
                            }

                            Item { Layout.fillWidth: true }

                            Label {
                                text: "Rs. " + modelData.amount
                                font.bold: true
                                color: "#b91c1c"
                            }
                        }
                    }

                    Label {
                        anchors.centerIn: parent
                        visible: historyList.count === 0
                        text: "No returns recorded yet"
                        color: "#94a3b8"
                    }
                }
            }
        }
    }
}
