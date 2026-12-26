
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property var countItems: []
    property bool countStarted: false

    property int countedItems: {
        var total = 0
        for (var i = 0; i < countItems.length; i++)
            if (countItems[i].counted) total++
        return total
    }

    property int totalShort: {
        var total = 0
        for (var i = 0; i < countItems.length; i++)
            if (countItems[i].counted && countItems[i].physical < countItems[i].system)
                total += countItems[i].system - countItems[i].physical
        return total
    }

    property int totalExtra: {
        var total = 0
        for (var i = 0; i < countItems.length; i++)
            if (countItems[i].counted && countItems[i].physical > countItems[i].system)
                total += countItems[i].physical - countItems[i].system
        return total
    }

    function loadCountItems() {
        var json = productStore.loadJson()

        if (json === "" || json === "ERROR") {
            messageLabel.text = "Could not load inventory data."
            return
        }

        try {
            var products = JSON.parse(json)
            var items = []

            for (var i = 0; i < products.length; i++) {
                items.push({
                    productId: String(products[i].productId),
                    name: String(products[i].name),
                    system: Number(products[i].quantity) || 0,
                    physical: Number(products[i].quantity) || 0,
                    counted: false
                })
            }

            countItems = items
            messageLabel.text = items.length + " inventory products loaded."
        } catch (e) {
            messageLabel.text = "Inventory JSON could not be read."
        }
    }

    function updateCount(index, value) {
        var items = countItems.slice()
        items[index].physical = Math.max(0, value)
        items[index].counted = true
        countItems = items
    }

    function finishCount() {
        var json = productStore.loadJson()

        if (json === "" || json === "ERROR") {
            messageLabel.text = "Could not read inventory."
            return
        }

        try {
            var products = JSON.parse(json)

            for (var i = 0; i < countItems.length; i++) {
                if (!countItems[i].counted)
                    continue

                for (var j = 0; j < products.length; j++) {
                    if (String(products[j].productId) === countItems[i].productId) {
                        products[j].quantity = countItems[i].physical
                        break
                    }
                }
            }

            if (productStore.saveJson(JSON.stringify(products, null, 2))) {
                messageLabel.text = "Stock adjustments saved successfully."
                countStarted = false
                loadCountItems()
            } else {
                messageLabel.text = "Could not save stock adjustments."
            }
        } catch (e) {
            messageLabel.text = "Error while updating inventory."
        }
    }

    Component.onCompleted: loadCountItems()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 14

        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                Label {
                    text: "Stock Count"
                    font.pixelSize: 25
                    font.bold: true
                }
                Label {
                    text: "Compare physical stock with system quantity"
                    color: "#777777"
                }
            }

            Item { Layout.fillWidth: true }

            Button {
                text: countStarted ? "Counting Started" : "Start Count"
                enabled: !countStarted
                onClicked: {
                    countStarted = true
                    messageLabel.text = "Update the physical quantities below."
                }
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 3
            columnSpacing: 12

            Rectangle {
                Layout.fillWidth: true
                height: 78
                radius: 8
                color: "#EAF2FF"
                Column {
                    anchors.centerIn: parent
                    Label { text: "Items Counted"; color: "#456080" }
                    Label {
                        text: countedItems + " / " + countItems.length
                        font.pixelSize: 21
                        font.bold: true
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 78
                radius: 8
                color: "#FFF0EF"
                Column {
                    anchors.centerIn: parent
                    Label { text: "Short Units"; color: "#9B4540" }
                    Label {
                        text: totalShort
                        font.pixelSize: 21
                        font.bold: true
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 78
                radius: 8
                color: "#EAF8EF"
                Column {
                    anchors.centerIn: parent
                    Label { text: "Extra Units"; color: "#34764A" }
                    Label {
                        text: totalExtra
                        font.pixelSize: 21
                        font.bold: true
                    }
                }
            }
        }

        Label {
            text: "Stock Items"
            font.pixelSize: 18
            font.bold: true
        }

        Rectangle {
            Layout.fillWidth: true
            height: 38
            color: "#EDF0F4"
            radius: 5

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                Label { text: "Product"; Layout.fillWidth: true; font.bold: true }
                Label { text: "System Qty"; width: 85; font.bold: true }
                Label { text: "Physical Qty"; width: 105; font.bold: true }
                Label { text: "Difference"; width: 85; font.bold: true }
            }
        }

        ScrollView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true

            Column {
                width: parent.width
                spacing: 6

                Repeater {
                    model: countItems

                    delegate: Rectangle {
                        required property int index
                        required property string name
                        required property int system
                        required property int physical
                        required property bool counted

                        width: parent.width
                        height: 58
                        radius: 5
                        color: index % 2 === 0 ? "#FFFFFF" : "#F7F8FA"
                        border.color: "#E5E7EB"

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 12

                            Label {
                                text: name
                                Layout.fillWidth: true
                                elide: Text.ElideRight
                            }

                            Label {
                                text: system
                                width: 85
                                horizontalAlignment: Text.AlignHCenter
                            }

                            SpinBox {
                                width: 105
                                from: 0
                                to: 999999
                                value: physical
                                editable: true
                                enabled: countStarted
                                onValueModified: root.updateCount(index, value)
                            }

                            Label {
                                width: 85
                                text: counted
                                      ? ((physical - system > 0 ? "+" : "") + (physical - system))
                                      : "—"
                                horizontalAlignment: Text.AlignHCenter
                                color: !counted ? "#777777" :
                                       physical < system ? "#C0392B" :
                                       physical > system ? "#27834A" : "#333333"
                                font.bold: true
                            }
                        }
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true

            Label {
                id: messageLabel
                text: "Loading inventory..."
                color: "#666666"
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
            }

            Button {
                text: "Refresh"
                enabled: !countStarted
                onClicked: loadCountItems()
            }

            Button {
                text: "Finish Count & Post Adjustments"
                enabled: countStarted && countedItems > 0
                onClicked: finishCount()
            }
        }
    }
}
