import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

Item {
    id: root

    // Counted automatically from the product list below
    property int totalProducts: 0
    property int availableStock: 0
    property int lowStock: 0
    property int outOfStock: 0

    // Search text and selected filter chip
    property string searchText: ""
    property string filterMode: "all"   // "all", "low" or "out"

    // Next number used to build a new Product ID (PR-1001, PR-1002, ...)
    property int nextProductNumber: 1001

    function recount() {
        var available = 0
        var low = 0
        var out = 0
        for (var i = 0; i < productModel.count; i++) {
            var p = productModel.get(i)
            if (p.quantity === 0)
                out++
            else if (p.quantity <= p.reorderLevel)
                low++
            else
                available++
        }
        totalProducts = productModel.count
        availableStock = available
        lowStock = low
        outOfStock = out
    }

    // Is the text a real date written as YYYY-MM-DD ?
    function isValidDate(text) {
        var m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(text)
        if (!m)
            return false
        var y = parseInt(m[1])
        var mo = parseInt(m[2])
        var d = parseInt(m[3])
        var dt = new Date(y, mo - 1, d)
        return dt.getFullYear() === y && dt.getMonth() === mo - 1 && dt.getDate() === d
    }

    // Returns an error message, or "" if everything is fine.
    // editIndex is the row being edited (-1 when adding a new product).
    function validateProduct(editIndex, name, barcode, costText, saleText, qtyText, reorderText, expiry) {
        if (name.trim() === "")
            return "Product name is required."
        if (costText === "" || parseInt(costText) <= 0)
            return "Cost price must be greater than 0."
        if (saleText === "" || parseInt(saleText) <= 0)
            return "Sale price must be greater than 0."
        if (parseInt(saleText) < parseInt(costText))
            return "Sale price cannot be lower than the cost price."
        if (qtyText === "")
            return "Quantity is required (use 0 if there is none yet)."
        if (reorderText === "")
            return "Reorder level is required."
        if (barcode.trim() !== "") {
            for (var i = 0; i < productModel.count; i++) {
                if (i === editIndex)
                    continue   // a product may keep its own barcode
                if (productModel.get(i).barcode === barcode.trim())
                    return "This barcode is already used by " + productModel.get(i).name + "."
            }
        }
        if (expiry.trim() !== "" && !isValidDate(expiry.trim()))
            return "Expiry date must be a real date like 2027-03-31."
        return ""
    }

    // Adds a new product (editIndex = -1) or updates an existing one
    function saveProduct(editIndex, p) {
        if (editIndex < 0) {
            productModel.append({
                productId: "PR-" + nextProductNumber,
                name: p.name,
                brand: p.brand,
                barcode: p.barcode,
                costPrice: p.costPrice,
                price: p.price,
                quantity: p.quantity,
                reorderLevel: p.reorderLevel,
                expiry: p.expiry
            })
            nextProductNumber++
        } else {
            productModel.set(editIndex, {
                name: p.name,
                brand: p.brand,
                barcode: p.barcode,
                costPrice: p.costPrice,
                price: p.price,
                quantity: p.quantity,
                reorderLevel: p.reorderLevel,
                expiry: p.expiry
            })
        }
        recount()
                saveProducts()
    }

    // false = do NOT overwrite the file (it could not be read or is damaged)
    property bool canSave: true

    function loadProducts() {
        var text = productStore.loadJson()
        if (text === "") {
            // First run: no file yet, keep the sample products and create the file
            saveProducts()
            return
        }
        if (text === "ERROR") {
            canSave = false
            return
        }
        try {
            var list = JSON.parse(text)
            var maxNumber = 1000
            productModel.clear()
            for (var i = 0; i < list.length; i++) {
                var p = list[i]
                productModel.append({
                    productId: String(p.productId),
                    name: String(p.name),
                    brand: String(p.brand),
                    barcode: String(p.barcode),
                    costPrice: Number(p.costPrice),
                    price: Number(p.price),
                    quantity: Number(p.quantity),
                    reorderLevel: Number(p.reorderLevel),
                    expiry: String(p.expiry)
                })
                if (String(p.productId).indexOf("PR-") === 0) {
                    var n = parseInt(String(p.productId).substring(3))
                    if (n > maxNumber)
                        maxNumber = n
                }
            }
            nextProductNumber = maxNumber + 1
        } catch (e) {
            console.log("products.json is damaged, not overwriting it:", e)
            canSave = false
        }
    }

    function saveProducts() {
        if (!canSave)
            return
        var list = []
        for (var i = 0; i < productModel.count; i++) {
            var p = productModel.get(i)
            list.push({
                productId: p.productId,
                name: p.name,
                brand: p.brand,
                barcode: p.barcode,
                costPrice: p.costPrice,
                price: p.price,
                quantity: p.quantity,
                reorderLevel: p.reorderLevel,
                expiry: p.expiry
            })
        }
        if (!productStore.saveJson(JSON.stringify(list, null, 2)))
            console.log("Could not save products.json")
    }

    Component.onCompleted: {
        loadProducts()
        recount()
        console.log("Products file:", productStore.filePath())
    }

    // Temporary sample products (later they will be loaded from a JSON file)
    ListModel {
        id: productModel
        ListElement { productId: "GR-0142"; name: "Dalda Cooking Oil 5L"; brand: "Dalda";  barcode: "8961008200142"; costPrice: 2610; price: 2790; quantity: 4;  reorderLevel: 12; expiry: "2027-08-31" }
        ListElement { productId: "GR-0101"; name: "Basmati Rice 5kg";     brand: "Guard";  barcode: "8964000101025"; costPrice: 1690; price: 1850; quantity: 9;  reorderLevel: 15; expiry: "" }
        ListElement { productId: "DY-0007"; name: "Fresh Milk 1L";        brand: "Olpers"; barcode: "8961014000072"; costPrice: 205;  price: 230;  quantity: 22; reorderLevel: 30; expiry: "2026-12-20" }
        ListElement { productId: "DY-0012"; name: "Plain Yogurt 500g";    brand: "Nestle"; barcode: "8961014000120"; costPrice: 150;  price: 175;  quantity: 18; reorderLevel: 10; expiry: "2026-12-15" }
        ListElement { productId: "GR-0118"; name: "Chakki Atta 10kg";     brand: "Sunridge"; barcode: "8964000118019"; costPrice: 1240; price: 1320; quantity: 38; reorderLevel: 15; expiry: "" }
        ListElement { productId: "BV-0031"; name: "Tapal Danedar 950g";   brand: "Tapal";  barcode: "8961002000310"; costPrice: 1480; price: 1590; quantity: 26; reorderLevel: 10; expiry: "2027-06-30" }
        ListElement { productId: "PC-0054"; name: "Shampoo 360ml";        brand: "Sunsilk"; barcode: "8961007000540"; costPrice: 580;  price: 650;  quantity: 0;  reorderLevel: 5;  expiry: "" }
    }

    // A reusable summary card
    component StatCard: Rectangle {
        id: card
        property string title: ""
        property int value: 0
        property color accent: "#2e7d32"

        radius: 10
        color: "white"
        border.color: "#dddddd"
        Layout.fillWidth: true
        Layout.preferredHeight: 100

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 6

            Text {
                text: card.title
                color: "#666666"
                font.pixelSize: 14
                Layout.alignment: Qt.AlignHCenter
            }
            Text {
                text: card.value
                color: card.accent
                font.pixelSize: 32
                font.bold: true
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }

    // A reusable filter chip
    component FilterChip: Rectangle {
        id: chip
        property string label: ""
        property string mode: "all"
        readonly property bool selected: root.filterMode === chip.mode

        implicitWidth: chipText.implicitWidth + 28
        implicitHeight: 34
        radius: 17
        color: chip.selected ? "#191a21" : "white"
        border.color: chip.selected ? "#191a21" : "#cccccc"

        Text {
            id: chipText
            anchors.centerIn: parent
            text: chip.label
            font.pixelSize: 13
            font.bold: true
            color: chip.selected ? "white" : "#444444"
        }

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: root.filterMode = chip.mode
        }
    }

    // A reusable form field: small label on top, input box below
    component FormField: ColumnLayout {
        id: ff
        property string label: ""
        property string hint: ""
        property alias text: input.text
        property alias validator: input.validator

        Layout.fillWidth: true
        spacing: 4

        Text {
            text: ff.label
            font.pixelSize: 12
            font.bold: true
            color: "#444444"
        }
        TextField {
            id: input
            Layout.fillWidth: true
            implicitHeight: 38
            placeholderText: ff.hint
            color: "#191a21"
            leftPadding: 10

            background: Rectangle {
                radius: 6
                color: "white"
                border.color: input.activeFocus ? "#2781f6" : "#cccccc"
            }
        }
    }

    // Light page background
    Rectangle {
        anchors.fill: parent
        color: "#f8f9fb"
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 14

        // Title and Add Item button
        RowLayout {
            Layout.fillWidth: true

            Text {
                text: "Stock Management"
                font.pixelSize: 26
                font.bold: true
                color: "#191a21"
                Layout.fillWidth: true
            }

            Button {
                id: addButton
                text: "+ Add Item"
                implicitHeight: 40
                implicitWidth: 120
                onClicked: productDialog.openForAdd()

                contentItem: Text {
                    text: addButton.text
                    color: "white"
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
                background: Rectangle {
                    radius: 8
                    color: addButton.pressed ? "#1d62c4" : "#2781f6"
                }
            }
        }

        // The 4 summary cards
        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            StatCard { title: "Total Products";  value: root.totalProducts;  accent: "#363c82" }
            StatCard { title: "Available Stock"; value: root.availableStock; accent: "#2e7d32" }
            StatCard { title: "Low Stock";       value: root.lowStock;       accent: "#ef6c00" }
            StatCard { title: "Out of Stock";    value: root.outOfStock;     accent: "#c62828" }
        }

        // Search box
        TextField {
            id: searchField
            Layout.fillWidth: true
            implicitHeight: 42
            placeholderText: "Search name or product ID..."
            leftPadding: 14
            color: "#191a21"
            onTextChanged: root.searchText = text

            background: Rectangle {
                radius: 8
                color: "white"
                border.color: searchField.activeFocus ? "#2781f6" : "#cccccc"
            }
        }

        // Filter chips
        RowLayout {
            Layout.fillWidth: true
            spacing: 8

            FilterChip { label: "All · " + root.totalProducts;        mode: "all" }
            FilterChip { label: "Low stock · " + root.lowStock;       mode: "low" }
            FilterChip { label: "Out of stock · " + root.outOfStock;  mode: "out" }

            Item { Layout.fillWidth: true }

            Text {
                text: "Click a row to edit"
                color: "#888888"
                font.pixelSize: 12
            }
        }

        // Products table
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 10
            color: "white"
            border.color: "#dddddd"
            clip: true

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                // Table header
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 44
                    color: "#363c82"

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 16
                        anchors.rightMargin: 16
                        spacing: 8

                        Text { text: "Product ID";   color: "white"; font.bold: true; Layout.fillWidth: true; Layout.preferredWidth: 110 }
                        Text { text: "Product Name"; color: "white"; font.bold: true; Layout.fillWidth: true; Layout.preferredWidth: 300 }
                        Text { text: "Quantity";     color: "white"; font.bold: true; Layout.fillWidth: true; Layout.preferredWidth: 90;  horizontalAlignment: Text.AlignRight }
                        Text { text: "Price";        color: "white"; font.bold: true; Layout.fillWidth: true; Layout.preferredWidth: 110; horizontalAlignment: Text.AlignRight }
                        Text { text: "Status";       color: "white"; font.bold: true; Layout.fillWidth: true; Layout.preferredWidth: 130; leftPadding: 24 }
                    }
                }

                // Table rows
                ListView {
                    id: productList
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true
                    model: productModel

                    delegate: Rectangle {
                        id: row
                        required property int index
                        required property string productId
                        required property string name
                        required property int quantity
                        required property int price
                        required property int reorderLevel

                        readonly property string status: quantity === 0 ? "OUT OF STOCK" : (quantity <= reorderLevel ? "LOW" : "IN STOCK")

                        readonly property bool matchesFilter:
                            root.filterMode === "all"
                            || (root.filterMode === "low" && status === "LOW")
                            || (root.filterMode === "out" && status === "OUT OF STOCK")
                        readonly property bool matchesSearch:
                            root.searchText === ""
                            || name.toLowerCase().indexOf(root.searchText.toLowerCase()) !== -1
                            || productId.toLowerCase().indexOf(root.searchText.toLowerCase()) !== -1

                        visible: matchesFilter && matchesSearch
                        width: productList.width
                        height: visible ? 48 : 0
                        color: rowMouse.containsMouse ? "#f0f4ff" : "white"

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 16
                            anchors.rightMargin: 16
                            spacing: 8

                            Text { text: row.productId; color: "#666666"; elide: Text.ElideRight; Layout.fillWidth: true; Layout.preferredWidth: 110 }
                            Text { text: row.name; color: "#191a21"; font.bold: true; elide: Text.ElideRight; Layout.fillWidth: true; Layout.preferredWidth: 300 }
                            Text { text: row.quantity; color: "#191a21"; Layout.fillWidth: true; Layout.preferredWidth: 90; horizontalAlignment: Text.AlignRight }
                            Text { text: "Rs " + row.price.toLocaleString(Qt.locale("en_US"), "f", 0); color: "#191a21"; Layout.fillWidth: true; Layout.preferredWidth: 110; horizontalAlignment: Text.AlignRight }

                            Item {
                                Layout.fillWidth: true
                                Layout.preferredWidth: 130
                                Layout.fillHeight: true

                                Rectangle {
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.left: parent.left
                                    anchors.leftMargin: 24
                                    width: badgeText.implicitWidth + 20
                                    height: 24
                                    radius: 12
                                    color: row.status === "OUT OF STOCK" ? "#fdecea" : (row.status === "LOW" ? "#fff3e0" : "#e6f4ea")

                                    Text {
                                        id: badgeText
                                        anchors.centerIn: parent
                                        text: row.status
                                        font.pixelSize: 11
                                        font.bold: true
                                        color: row.status === "OUT OF STOCK" ? "#c62828" : (row.status === "LOW" ? "#ef6c00" : "#2e7d32")
                                    }
                                }
                            }
                        }

                        Rectangle {
                            anchors.bottom: parent.bottom
                            width: parent.width
                            height: 1
                            color: "#eeeeee"
                        }

                        // Clicking the row opens the Edit form
                        MouseArea {
                            id: rowMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: productDialog.openForEdit(row.index)
                        }
                    }
                }
            }
        }
    }

    // The Add / Edit form (a pop-up window inside the app)
    Popup {
        id: productDialog
        modal: true
        focus: true
        anchors.centerIn: Overlay.overlay
        width: Math.min(540, root.width - 40)
        padding: 20
        closePolicy: Popup.CloseOnEscape

        property string errorMessage: ""
        property int editIndex: -1          // -1 means "adding a new product"
        property string editId: ""

        function openForAdd() {
            editIndex = -1
            editId = ""
            nameField.text = ""
            brandField.text = ""
            barcodeField.text = ""
            costField.text = ""
            saleField.text = ""
            qtyField.text = ""
            reorderField.text = "10"
            expiryField.text = ""
            errorMessage = ""
            open()
        }

        function openForEdit(i) {
            var p = productModel.get(i)
            editIndex = i
            editId = p.productId
            nameField.text = p.name
            brandField.text = p.brand
            barcodeField.text = p.barcode
            costField.text = p.costPrice
            saleField.text = p.price
            qtyField.text = p.quantity
            reorderField.text = p.reorderLevel
            expiryField.text = p.expiry
            errorMessage = ""
            open()
        }

        background: Rectangle {
            radius: 12
            color: "#f8f9fb"
            border.color: "#dddddd"
        }

        contentItem: ColumnLayout {
            spacing: 12

            Text {
                text: productDialog.editIndex < 0 ? "Add Item" : "Edit Item · " + productDialog.editId
                font.pixelSize: 22
                font.bold: true
                color: "#191a21"
            }

            GridLayout {
                columns: 2
                columnSpacing: 12
                rowSpacing: 10
                Layout.fillWidth: true

                FormField { id: nameField; label: "Product name *"; hint: "e.g. Sugar 1kg"; Layout.columnSpan: 2 }
                FormField { id: brandField; label: "Brand"; hint: "e.g. Tapal" }
                FormField { id: barcodeField; label: "Barcode"; hint: "Scan or type" }
                FormField { id: costField; label: "Cost price (Rs) *"; hint: "e.g. 140"; validator: IntValidator { bottom: 0; top: 10000000 } }
                FormField { id: saleField; label: "Sale price (Rs) *"; hint: "e.g. 155"; validator: IntValidator { bottom: 0; top: 10000000 } }
                FormField { id: qtyField; label: "Quantity *"; hint: "e.g. 120"; validator: IntValidator { bottom: 0; top: 1000000 } }
                FormField { id: reorderField; label: "Reorder level *"; hint: "e.g. 10"; validator: IntValidator { bottom: 0; top: 1000000 } }
                FormField { id: expiryField; label: "Expiry date (optional)"; hint: "YYYY-MM-DD, e.g. 2027-03-31"; Layout.columnSpan: 2 }
            }

            // Red error message (shown only when something is wrong)
            Text {
                visible: productDialog.errorMessage !== ""
                text: productDialog.errorMessage
                color: "#c62828"
                font.bold: true
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                Item { Layout.fillWidth: true }

                Button {
                    id: cancelButton
                    text: "Cancel"
                    implicitHeight: 40
                    implicitWidth: 100
                    onClicked: productDialog.close()

                    contentItem: Text {
                        text: cancelButton.text
                        color: "#444444"
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle {
                        radius: 8
                        color: "white"
                        border.color: "#cccccc"
                    }
                }

                Button {
                    id: saveButton
                    text: productDialog.editIndex < 0 ? "Save Item" : "Save Changes"
                    implicitHeight: 40
                    implicitWidth: 140
                    onClicked: {
                        var err = root.validateProduct(
                            productDialog.editIndex,
                            nameField.text, barcodeField.text,
                            costField.text, saleField.text,
                            qtyField.text, reorderField.text,
                            expiryField.text)
                        if (err !== "") {
                            productDialog.errorMessage = err
                            return
                        }
                        root.saveProduct(productDialog.editIndex, {
                            name: nameField.text.trim(),
                            brand: brandField.text.trim(),
                            barcode: barcodeField.text.trim(),
                            costPrice: parseInt(costField.text),
                            price: parseInt(saleField.text),
                            quantity: parseInt(qtyField.text),
                            reorderLevel: parseInt(reorderField.text),
                            expiry: expiryField.text.trim()
                        })
                        productDialog.close()
                    }

                    contentItem: Text {
                        text: saveButton.text
                        color: "white"
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle {
                        radius: 8
                        color: saveButton.pressed ? "#1d62c4" : "#2781f6"
                    }
                }
            }
        }
    }
}