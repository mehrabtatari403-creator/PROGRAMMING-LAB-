import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    color: "#F5F5F5"
    property int totalAmount: 0
    property int totalMembers: 4
    property string savedStore: "Not Saved Yet"
    property string backupStatus: "No Backup Yet"

    Flickable {
        anchors.fill: parent
        contentHeight: mainColumn.height + 40
        clip: true
        ScrollBar.vertical: ScrollBar {}

        ColumnLayout {
            id: mainColumn
            width: parent.width
            anchors.margins: 20
            spacing: 15

            Text {
                text: "Management & Reports - Member 3"
                font.pixelSize: 26
                font.bold: true
                Layout.leftMargin: 20
                Layout.topMargin: 20
            }

            // ---- 1. DAILY EXPENSE SHEET ----
            Text {
                text: "Daily Expense Sheet"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            TextField {
                id: expenseName
                placeholderText: "Expense name - e.g. Electricity Bill"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            TextField {
                id: expenseAmount
                placeholderText: "Amount - e.g. 5000"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            Button {
                text: "Add Expense"
                Layout.leftMargin: 20
                onClicked: {
                    if(expenseName.text !== "" && expenseAmount.text !== "") {
                        totalAmount += parseInt(expenseAmount.text)
                        expenseModel.append({"name": expenseName.text, "amount": expenseAmount.text})
                        expenseName.text = ""
                        expenseAmount.text = ""
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                interactive: false
                model: ListModel { id: expenseModel }
                delegate: Rectangle {
                    width: parent.width
                    height: 40
                    color: "white"
                    border.color: "#DDDDDD"
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        Text { text: name; Layout.fillWidth: true }
                        Text { text: "Rs. " + amount; font.bold: true }
                    }
                }
            }

            // ---- 4. PROMOTIONS ----
            Text {
                text: "Promotions"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            TextField {
                id: promoName
                placeholderText: "Promotion name - e.g. Eid Sale"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            TextField {
                id: promoDiscount
                placeholderText: "Discount % - e.g. 10"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            Button {
                text: "Add Promotion"
                Layout.leftMargin: 20
                onClicked: {
                    if(promoName.text !== "" && promoDiscount.text !== "") {
                        promoModel.append({"pname": promoName.text, "discount": promoDiscount.text})
                        promoName.text = ""
                        promoDiscount.text = ""
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.preferredHeight: 120
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                interactive: false
                model: ListModel { id: promoModel }
                delegate: Rectangle {
                    width: parent.width
                    height: 40
                    color: "#FFF3CD"
                    border.color: "#DDDDDD"
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        Text { text: pname; Layout.fillWidth: true }
                        Text { text: discount + "% OFF"; font.bold: true }
                    }
                }
            }

            // ---- 3. REPORTS & DAY CLOSE ----
            Text {
                text: "Reports & Day Close"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            TextField {
                id: daySales
                placeholderText: "Today's Total Sales - e.g. 20000"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }

            Text {
                id: profitText
                text: "Profit: Rs. 0"
                font.pixelSize: 16
                font.bold: true
                Layout.leftMargin: 20
            }

            Button {
                text: "Calculate Day Close"
                Layout.leftMargin: 20
                onClicked: {
                    var sales = Number(daySales.text)
                    var profit = sales - totalAmount
                    profitText.text = "Sales: Rs. " + sales + " | Expenses: Rs. " + totalAmount + " | Profit: Rs. " + profit
                }
            }

            Button {
                text: "Close Day"
                Layout.leftMargin: 20
                onClicked: {
                    profitText.text = "Day Closed - Profit: Rs. " + (Number(daySales.text) - totalAmount)
                }
            }

            // ---- 5. LOYALTY POINTS ----
            Text {
                text: "Loyalty Points"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            TextField {
                id: loyaltyCustomer
                placeholderText: "Customer Name - e.g. Adnan"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            TextField {
                id: loyaltyPoints
                placeholderText: "Points - e.g. 100"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            Button {
                text: "Add Points"
                Layout.leftMargin: 20
                onClicked: {
                    if(loyaltyCustomer.text !== "" && loyaltyPoints.text !== "") {
                        loyaltyModel.append({"lname": loyaltyCustomer.text, "lpoints": loyaltyPoints.text})
                        loyaltyCustomer.text = ""
                        loyaltyPoints.text = ""
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.preferredHeight: 100
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                interactive: false
                model: ListModel { id: loyaltyModel }
                delegate: Rectangle {
                    width: parent.width
                    height: 40
                    color: "#E8F5E9"
                    border.color: "#DDDDDD"
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        Text { text: lname; Layout.fillWidth: true }
                        Text { text: lpoints + " pts"; font.bold: true }
                    }
                }
            }

            // ---- 6. STAFF & ROLES ----
            Text {
                text: "6. Staff & Roles"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            TextField {
                id: staffName
                placeholderText: "Staff Name - e.g. Bilal"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            ComboBox {
                id: staffRole
                model: ["Cashier", "Manager", "Helper", "Cleaner"]
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            TextField {
                id: staffSalary
                placeholderText: "Salary - e.g. 30000"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            Button {
                text: "Add Staff"
                Layout.leftMargin: 20
                onClicked: {
                    if(staffName.text !== "" && staffSalary.text !== "") {
                        staffModel.append({"sname": staffName.text, "srole": staffRole.currentText, "ssalary": staffSalary.text})
                        staffName.text = ""
                        staffSalary.text = ""
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.preferredHeight: staffModel.count * 42 + 10
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                interactive: false
                model: ListModel { id: staffModel }
                delegate: Rectangle {
                    width: parent.width
                    height: 40
                    color: "white"
                    border.color: "#DDDDDD"
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        Text { text: sname; Layout.fillWidth: true }
                        Text { text: srole + " - Rs. " + ssalary; font.bold: true }
                    }
                }
            }

            // ---- 7. SHIFTS & ATTENDANCE ----
            Text {
                text: "7. Shifts & Attendance"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            TextField {
                id: attName
                placeholderText: "Staff Name for Attendance"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            ComboBox {
                id: attShift
                model: ["Morning (9-5)", "Evening (5-11)", "Night (11-7)"]
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            ComboBox {
                id: attStatus
                model: ["Present", "Absent", "Late"]
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            Button {
                text: "Mark Attendance"
                Layout.leftMargin: 20
                onClicked: {
                    if(attName.text !== "") {
                        attModel.append({"aname": attName.text, "ashift": attShift.currentText, "astatus": attStatus.currentText})
                        attName.text = ""
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.preferredHeight: attModel.count * 42 + 10 
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                interactive: false
                model: ListModel { id: attModel }
                delegate: Rectangle {
                    width: parent.width
                    height: 40
                    color: "#E3F2FD"
                    border.color: "#DDDDDD"
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        Text { text: aname; Layout.fillWidth: true }
                        Text { text: ashift + " - " + astatus; font.bold: true }
                    }
                }
            }

            // ---- 8. STORE SETTINGS ----
            Text {
                text: "8. Store Settings"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            TextField {
                id: storeName
                placeholderText: "Store Name"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            TextField {
                id: storePhone
                placeholderText: "Phone - e.g. 0300-1234567"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            TextField {
                id: storeAddress
                placeholderText: "Address - e.g. Main Bazaar, Kahuta"
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
            }
            Text {
                text: "Saved: " + savedStore
                font.pixelSize: 14
                Layout.leftMargin: 20
            }
            Button {
                text: "Save Settings"
                Layout.leftMargin: 20
                onClicked: {
                    if(storeName.text !== "") {
                        savedStore = storeName.text + " | " + storePhone.text + " | " + storeAddress.text
                        storeName.text = ""
                        storePhone.text = ""
                        storeAddress.text = ""
                    }
                }
            }

            // ---- 9. BACKUP & SYNC ----
            Text {
                text: "9. Backup & Sync"
                font.pixelSize: 18
                font.bold: true
                Layout.leftMargin: 20
            }

            Text {
                text: "Status: " + backupStatus
                font.pixelSize: 14
                Layout.leftMargin: 20
            }

            Button {
                text: "Backup Now (JSON)"
                Layout.leftMargin: 20
                onClicked: {
                    var d = new Date()
                    backupStatus = "Backup Saved - Expenses: Rs. " + totalAmount + " | Date: " + d.toLocaleString()
                }
            }
            Button {
                text: "Export JSON"
                Layout.leftMargin: 20
                onClicked: {
                    backupStatus = "JSON Exported - Data Ready to Share"
                }
            }
            Button {
                text: "Sync Data"
                Layout.leftMargin: 20
                onClicked: {
                    backupStatus = "Synced Successfully!"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 110
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                Layout.bottomMargin: 20
                color: "#DCEEFF"
                radius: 10

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 12

                    Text { text: "Monthly Report"; font.pixelSize: 20; font.bold: true }
                    Text { text: "Total Expense: Rs " + totalAmount; font.pixelSize: 16 }
                    Text { text: "Per Member Share: Rs " + (totalMembers > 0 ? totalAmount / totalMembers : 0); font.pixelSize: 16 }
                }
            }
        }
    }
}