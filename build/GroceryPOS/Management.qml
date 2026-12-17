import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    color: "#F5F5F5"
    property int totalAmount: 0
    property int totalMembers: 4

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

            Text {
                text: "Daily Expense Sheet"
                font.pixelSize: 18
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

            // ---- PROMOTIONS ----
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

            // ---- REPORTS & DAY CLOSE ----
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

                        // ---- LOYALTY POINTS ----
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