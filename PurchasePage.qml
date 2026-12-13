
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root
        property var purchaseItems: []

    Rectangle {
        anchors.fill: parent
        color: "#F8F9FB"
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 18

        // Header
        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                spacing: 4

                Label {
                    text: "Purchase Management"
                    font.pixelSize: 26
                    font.bold: true
                    color: "#191A21"
                }

                Label {
                    text: "Manage suppliers and incoming stock"
                    color: "#777A87"
                    font.pixelSize: 13
                }
            }

            Item {
                Layout.fillWidth: true
            }

            Label {
                text: "NEW PURCHASE"
                color: "#2781F6"
                font.bold: true
                font.pixelSize: 13
            }
        }

        // Supplier Details
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 145
            radius: 12
            color: "white"
            border.color: "#E8E9EF"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 12

                Label {
                    text: "Supplier Details"
                    font.pixelSize: 17
                    font.bold: true
                    color: "#363C82"
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    TextField {
                        id: supplierField
                        Layout.fillWidth: true
                        placeholderText: "Supplier Name"
                    }

                    TextField {
                        id: invoiceField
                        Layout.fillWidth: true
                        placeholderText: "Invoice Number"
                    }

                    TextField {
                        id: dateField
                        Layout.fillWidth: true
                        placeholderText: "Purchase Date"
                        text: Qt.formatDate(new Date(), "yyyy-MM-dd")
                    }
                }
            }
        }

        // Purchase Items
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 12
            color: "white"
            border.color: "#E8E9EF"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 14

                Label {
                    text: "Purchase Items"
                    font.pixelSize: 17
                    font.bold: true
                    color: "#363C82"
                }
                Button {
                    text: "+ Add Item"

                    onClicked: {
                        purchaseItems = purchaseItems.concat([{
                            product: "",
                            quantity: "",
                            cost: ""
                        }])
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    Label {
                        text: "Product"
                        Layout.fillWidth: true
                        font.bold: true
                    }

                    Label {
                        text: "Quantity"
                        Layout.preferredWidth: 90
                        font.bold: true
                    }

                    Label {
                        text: "Unit Cost"
                        Layout.preferredWidth: 110
                        font.bold: true
                    }

                    Item {
                        Layout.preferredWidth: 100
                    }
                }
                Repeater {
                    model: purchaseItems

                    delegate: RowLayout {
                        required property int index
                        required property var modelData

                        Layout.fillWidth: true
                        spacing: 10

                        TextField {
                            Layout.fillWidth: true
                            placeholderText: "Product Name"
                            text: modelData.product

                            onEditingFinished: {
                                var items = purchaseItems.slice()
                                var item = Object.assign({}, items[index])
                                item.product = text
                                items[index] = item
                                purchaseItems = items
                            }
                        }

                        TextField {
                            Layout.preferredWidth: 90
                            placeholderText: "Qty"
                            validator: IntValidator { bottom: 1 }
                            text: modelData.quantity

                            onEditingFinished: {
                                var items = purchaseItems.slice()
                                var item = Object.assign({}, items[index])
                                item.quantity = text
                                items[index] = item
                                purchaseItems = items
                            }
                        }

                        TextField {
                            Layout.preferredWidth: 110
                            placeholderText: "Rs."
                            validator: DoubleValidator { bottom: 0 }
                            text: modelData.cost

                            onEditingFinished: {
                                var items = purchaseItems.slice()
                                var item = Object.assign({}, items[index])
                                item.cost = text
                                items[index] = item
                                purchaseItems = items
                            }
                        }
                        Button {
                            text: "Remove"
                                                        Layout.preferredWidth: 100

                            onClicked: {
                                var items = purchaseItems.slice()
                                items.splice(index, 1)
                                purchaseItems = items
                            }
                        }
                    }
                }
                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#E8E9EF"
                }


                Item {
                    Layout.fillHeight: true
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#E8E9EF"
                }

                RowLayout {
                    Layout.fillWidth: true

                    Label {
                        text: "Purchase Total"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#191A21"
                    }

                    Item {
                        Layout.fillWidth: true
                    }

                        Label {
                            text: "Rs. " + purchaseItems.reduce(function(sum, item) {
                                return sum + (Number(item.quantity) * Number(item.cost))
                            }, 0).toFixed(2).toLocaleString(Qt.locale(), 'f', 2)
                            font.pixelSize: 21
                            font.bold: true
                            color: "#363C82"
                        }
                }

                Button {
                    text: "Save Purchase"
                    Layout.fillWidth: true
                    Layout.preferredHeight: 46
                    onClicked: {
                        if (supplierField.text.trim() === "") {
                            console.log("Please enter Supplier Name")
                        } else if (invoiceField.text.trim() === "") {
                            console.log("Please enter Invoice Number")
                        } else if (purchaseItems.length === 0) {
                            console.log("Please add at least one product")
                        } else if (purchaseItems.some(item =>
                                                      item.product.trim() === "" ||
                                                      !Number.isInteger(Number(item.quantity)) ||
                                                      Number(item.quantity) < 1 ||
                                                      item.quantity === "" ||
                                                      item.cost === "" ||
                                                      !Number.isFinite(Number(item.cost)) ||
                                                      Number(item.cost) <= 0
                                                  )) {
                            console.log("Please enter valid product details")
                        } else {
                            var existing = purchaseStore.loadJson()
                            var purchases = []

                            if (existing === "ERROR") {
                                console.log("Could not read purchases file")
                            } else {
                                if (existing !== "") {
                                    try {
                                        purchases = JSON.parse(existing)
                                    } catch (error) {
                                        console.log("Invalid purchases file")
                                        return
                                    }
                                }

                                var maxNumber = 0
                                for (var k = 0; k < purchases.length; k++) {
                                    if (purchases[k].id && String(purchases[k].id).indexOf("PO-") === 0) {
                                        var num = parseInt(String(purchases[k].id).substring(3))
                                        if (num > maxNumber)
                                            maxNumber = num
                                    }
                                }

                                var newPurchase = {
                                    id: "PO-" + (maxNumber + 1),
                                    status: "PENDING",
                                    supplier: supplierField.text.trim(),
                                    invoice: invoiceField.text.trim(),
                                    date: dateField.text,
                                    items: purchaseItems,
                                    total: purchaseItems.reduce(function(sum, item) {
                                        return sum + Number(item.quantity) * Number(item.cost)
                                    }, 0)
                                }

                                purchases.push(newPurchase)

                                if (purchaseStore.saveJson(JSON.stringify(purchases, null, 2))) {
                                    console.log("Purchase saved successfully!")
                                } else {
                                    console.log("Purchase could not be saved")
                                }
                            }
                        }                    }

                    background: Rectangle {
                        color: "#363C82"
                        radius: 8
                    }

                    contentItem: Label {
                        text: parent.text
                        color: "white"
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }
    }
}
