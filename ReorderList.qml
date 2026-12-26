
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Item {
    id: root

    property var products: []
    property var reorderProducts: []
    property string searchText: ""
    property string filterMode: "All"

    property int lowStockCount: {
        var count = 0
        for (var i = 0; i < reorderProducts.length; i++) {
            if (Number(reorderProducts[i].quantity) > 0)
                count++
        }
        return count
    }

    property int outOfStockCount: {
        var count = 0
        for (var i = 0; i < reorderProducts.length; i++) {
            if (Number(reorderProducts[i].quantity) <= 0)
                count++
        }
        return count
    }

    function loadProducts() {
        var data = productStore.loadJson()

        if (!data || data === "ERROR") {
            products = []
            reorderProducts = []
            return
        }

        try {
            products = JSON.parse(data)
            refreshList()
        } catch (e) {
            console.log("Inventory loading error:", e)
        }
    }

    function refreshList() {
        var result = []

        for (var i = 0; i < products.length; i++) {
            var p = products[i]
            var quantity = Number(p.quantity || 0)
            var level = Number(p.reorderLevel || 0)

            if (quantity <= level) {
                var matchesSearch =
                        String(p.name).toLowerCase().indexOf(searchText.toLowerCase()) !== -1 ||
                        String(p.brand).toLowerCase().indexOf(searchText.toLowerCase()) !== -1

                var matchesFilter =
                        filterMode === "All" ||
                        (filterMode === "Low Stock" && quantity > 0) ||
                        (filterMode === "Out of Stock" && quantity <= 0)

                if (matchesSearch && matchesFilter) {
                    result.push({
                        name: p.name,
                        brand: p.brand,
                        quantity: quantity,
                        reorderLevel: level,
                        suggested: Math.max(0, level - quantity),
                        status: quantity <= 0 ? "OUT OF STOCK" : "LOW STOCK"
                    })
                }
            }
        }

        reorderProducts = result
    }

    Component.onCompleted: loadProducts()

    Rectangle {
        anchors.fill: parent
        color: "#f5f7fb"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 22
            spacing: 15

            Label {
                text: "Reorder List"
                font.pixelSize: 25
                font.bold: true
                color: "#172554"
            }

            Label {
                text: "Monitor products that need restocking"
                color: "#64748b"
                font.pixelSize: 13
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 85
                    radius: 10
                    color: "white"
                    border.color: "#e2e8f0"

                    Column {
                        anchors.centerIn: parent
                        spacing: 5

                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "Low Stock"
                            color: "#b45309"
                        }

                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: root.lowStockCount
                            font.pixelSize: 23
                            font.bold: true
                            color: "#b45309"
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 85
                    radius: 10
                    color: "white"
                    border.color: "#e2e8f0"

                    Column {
                        anchors.centerIn: parent
                        spacing: 5

                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "Out of Stock"
                            color: "#b91c1c"
                        }

                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: root.outOfStockCount
                            font.pixelSize: 23
                            font.bold: true
                            color: "#b91c1c"
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 85
                    radius: 10
                    color: "white"
                    border.color: "#e2e8f0"

                    Column {
                        anchors.centerIn: parent
                        spacing: 5

                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "Total Reorder Items"
                            color: "#1d4ed8"
                        }

                        Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: root.reorderProducts.length
                            font.pixelSize: 23
                            font.bold: true
                            color: "#1d4ed8"
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                TextField {
                    Layout.fillWidth: true
                    placeholderText: "Search product or brand..."
                    onTextChanged: {
                        searchText = text
                        refreshList()
                    }
                }

                ComboBox {
                    Layout.preferredWidth: 180
                    model: ["All", "Low Stock", "Out of Stock"]
                    onActivated: {
                        filterMode = currentText
                        refreshList()
                    }
                }

                Button {
                    text: "Refresh"
                    onClicked: loadProducts()
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 42
                color: "#e2e8f0"
                radius: 6

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12

                    Label {
                        Layout.fillWidth: true
                        text: "Product"
                        font.bold: true
                    }

                    Label {
                        Layout.preferredWidth: 85
                        text: "Current"
                        font.bold: true
                    }

                    Label {
                        Layout.preferredWidth: 85
                        text: "Reorder"
                        font.bold: true
                    }

                    Label {
                        Layout.preferredWidth: 90
                        text: "Suggested"
                        font.bold: true
                    }

                    Label {
                        Layout.preferredWidth: 115
                        text: "Status"
                        font.bold: true
                    }
                }
            }

            ListView {
                id: reorderList
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                spacing: 8
                model: root.reorderProducts

                delegate: Rectangle {
                    width: reorderList.width
                    height: 75
                    radius: 8
                    color: "white"
                    border.color: "#e2e8f0"

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4

                            Label {
                                text: modelData.name
                                font.bold: true
                                color: "#1e293b"
                            }

                            Label {
                                text: modelData.brand
                                color: "#64748b"
                                font.pixelSize: 12
                            }
                        }

                        Label {
                            Layout.preferredWidth: 85
                            text: modelData.quantity
                        }

                        Label {
                            Layout.preferredWidth: 85
                            text: modelData.reorderLevel
                        }

                        Label {
                            Layout.preferredWidth: 90
                            text: modelData.suggested
                            font.bold: true
                            color: "#1d4ed8"
                        }

                        Label {
                            Layout.preferredWidth: 115
                            text: modelData.status
                            font.bold: true
                            font.pixelSize: 10
                            color: modelData.quantity <= 0
                                   ? "#b91c1c" : "#b45309"
                        }
                    }
                }

                Label {
                    anchors.centerIn: parent
                    visible: reorderList.count === 0
                    text: "No products need reordering"
                    color: "#64748b"
                }
            }
        }
    }
}
