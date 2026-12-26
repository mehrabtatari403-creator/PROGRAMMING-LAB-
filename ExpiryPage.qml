import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Item {
    id: root

    property var products: []
    property string loadError: ""

    Component.onCompleted: {
        var savedData = productStore.loadJson()

        if (savedData === "ERROR") {
            loadError = "Unable to load inventory."
        } else if (savedData !== "") {
            try {
                var parsedData = JSON.parse(savedData)
                products = parsedData
            } catch (error) {
                loadError = "Inventory data could not be read."
            }
        }
    }

    function daysRemaining(dateString) {
        var today = new Date()
        today.setHours(0, 0, 0, 0)

        var expiryDate = new Date(dateString + "T00:00:00")
        return Math.ceil((expiryDate - today) / 86400000)
    }

    function expiryStatus(dateString) {
        if (!dateString)
            return "Not Set"
        var days = daysRemaining(dateString)

        if (days < 0)
            return "Expired"
        else if (days <= 30)
            return "Near Expiry"
        else
            return "Safe"
    }

    function countStatus(status) {
        var count = 0

        for (var i = 0; i < products.length; i++) {
            if (expiryStatus(products[i].expiry) === status)
                count++
        }

        return count
    }

    Rectangle {
        anchors.fill: parent
        color: "#F8F9FB"
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 14

        Text {
            text: "Expiry Tracking"
            font.pixelSize: 26
            font.bold: true
            color: "#363C82"
        }

        Text {
            text: "Monitor product expiry dates"
            font.pixelSize: 14
            color: "#666666"
        }
        Text {
            visible: root.products.length === 0
            text: root.loadError !== ""
                  ? root.loadError
                  : "No products found in inventory."
            color: "#C0392B"
            font.pixelSize: 12
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 3
            columnSpacing: 8

            Repeater {
                model: [
                    { title: "Expired", status: "Expired", color: "#DC4444" },
                    { title: "Near Expiry", status: "Near Expiry", color: "#E69A20" },
                    { title: "Safe", status: "Safe", color: "#239B65" }
                ]

                delegate: Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 85
                    radius: 10
                    color: "white"
                    border.color: "#E0E3EA"

                    Column {
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            text: root.countStatus(modelData.status)
                            font.pixelSize: 23
                            font.bold: true
                            color: modelData.color
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: modelData.title
                            font.pixelSize: 11
                            color: "#555555"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                }
            }
        }

        TextField {
            id: searchField
            Layout.fillWidth: true
            placeholderText: "Search product..."
            font.pixelSize: 14
        }

        Text {
            text: "Product Expiry Details"
            font.pixelSize: 18
            font.bold: true
            color: "#363C82"
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 38
            radius: 6
            color: "#363C82"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 8
                anchors.rightMargin: 8

                Text {
                    text: "Product"
                    color: "white"
                    font.bold: true
                    Layout.fillWidth: true
                }

                Text {
                    text: "Qty"
                    color: "white"
                    font.bold: true
                    width: 35
                }

                Text {
                    text: "Expiry"
                    color: "white"
                    font.bold: true
                    width: 90
                }
            }
        }

        ScrollView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true

            Column {
                width: parent.width
                spacing: 8

                Repeater {
                    model: root.products

                    delegate: Rectangle {
                        width: parent.width
                        height: 83
                        radius: 9
                        color: "white"
                        border.color: "#E0E3EA"
                        visible: modelData.name.toLowerCase().includes(
                                     searchField.text.toLowerCase())

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 9
                            spacing: 5

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 4

                                Text {
                                    text: modelData.name
                                    font.pixelSize: 13
                                    font.bold: true
                                    color: "#191A21"
                                }

                                Text {
                                    text: modelData.category
                                    font.pixelSize: 11
                                    color: "#777777"
                                }
                            }

                            Text {
                                text: modelData.quantity
                                width: 30
                                color: "#191A21"
                                font.pixelSize: 12
                            }

                            ColumnLayout {
                                width: 90
                                spacing: 4

                                Text {
                                    text: modelData.expiry
                                    font.pixelSize: 10
                                    color: "#555555"
                                }

                                Rectangle {
                                    radius: 5
                                    implicitWidth: 82
                                    implicitHeight: 23

                                    color: root.expiryStatus(modelData.expiry) === "Expired"
                                           ? "#FCE5E5"
                                           : root.expiryStatus(modelData.expiry) === "Near Expiry"
                                             ? "#FFF0D6"
                                             : root.expiryStatus(modelData.expiry) === "Not Set"
                                               ? "#EEEEEE" : "#DDF5E8"
                                    Text {
                                        anchors.centerIn: parent
                                        text: root.expiryStatus(modelData.expiry)
                                        font.pixelSize: 9
                                        font.bold: true

                                        color: root.expiryStatus(modelData.expiry) === "Expired"
                                               ? "#C62828"
                                               : root.expiryStatus(modelData.expiry) === "Near Expiry"
                                                 ? "#A66A00"
                                                 : root.expiryStatus(modelData.expiry) === "Not Set"
                                                   ? "#666666" : "#187A49"
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}