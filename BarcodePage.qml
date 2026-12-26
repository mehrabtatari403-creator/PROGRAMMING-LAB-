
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

    property bool previewGenerated: false

    Rectangle {
        anchors.fill: parent
        color: "#F8F9FB"
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 14

        Text {
            text: "Barcode Labels"
            font.pixelSize: 26
            font.bold: true
            color: "#363C82"
        }

        Text {
            text: "Select a product and generate its label"
            font.pixelSize: 14
            color: "#666666"
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 245
            radius: 12
            color: "white"
            border.color: "#E0E3EA"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 12

                Text {
                    text: "Product Details"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#191A21"
                }

                Text {
                    text: "Select Product"
                    color: "#555555"
                }

                ComboBox {
                    id: productSelector
                    Layout.fillWidth: true
                    model: root.products
                    enabled: root.products.length > 0
                    textRole: "name"
                    onCurrentIndexChanged: root.previewGenerated = false
                }
                Text {
                    visible: root.products.length === 0
                    text: root.loadError !== "" ? root.loadError : "No products found in inventory."
                    color: "#C0392B"
                    font.pixelSize: 12
                }

                Text {
                    text: "Number of Labels"
                    color: "#555555"
                }

                TextField {
                    id: labelCount
                    Layout.fillWidth: true
                    text: "1"
                    placeholderText: "Enter quantity"
                    inputMethodHints: Qt.ImhDigitsOnly
                    validator: IntValidator {
                        bottom: 1
                        top: 100
                    }
                }

                Button {
                    Layout.fillWidth: true
                    text: "Generate Preview"
                    onClicked: {
                        if (labelCount.acceptableInput &&
                            productSelector.currentIndex >= 0 &&
                            productSelector.currentIndex < root.products.length) {
                            root.previewGenerated = true
                        } else {
                            root.previewGenerated = false
                        }
                    }
                }
            }
        }

        Text {
            text: "Barcode Label Preview"
            font.pixelSize: 19
            font.bold: true
            color: "#363C82"
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.minimumHeight: 180
            radius: 12
            color: "white"
            border.color: "#E0E3EA"

            ColumnLayout {
                anchors.centerIn: parent
                spacing: 10

                Text {
                    text: root.previewGenerated
                          ? root.products[productSelector.currentIndex].name
                          : "Your label will appear here"
                    font.pixelSize: 17
                    font.bold: true
                    color: "#191A21"
                }

                Row {
                    spacing: 3
                    Layout.alignment: Qt.AlignHCenter

                    Repeater {
                        model: [3,1,2,4,1,3,2,1,4,2,3,1,2,4,1,3,2,1,3,4,2,1,3,2]

                        Rectangle {
                            width: modelData
                            height: 55
                            color: "#191A21"
                        }
                    }
                }

                Text {
                    text: root.previewGenerated
                          ? root.products[productSelector.currentIndex].barcode
                          : "Barcode number"
                    font.pixelSize: 14
                    color: "#555555"
                    Layout.alignment: Qt.AlignHCenter
                }

                Text {
                    text: root.previewGenerated
                          ? "Rs. " + root.products[productSelector.currentIndex].price
                          : "Product price"
                    font.pixelSize: 15
                    font.bold: true
                    color: "#363C82"
                    Layout.alignment: Qt.AlignHCenter
                }

                Text {
                    visible: root.previewGenerated
                    text: "Labels to prepare: " + labelCount.text
                    color: "#555555"
                }
            }
        }
    }
}
