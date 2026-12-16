import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    color: "#F5F5F5"
    property int totalAmount: 0
    property int totalMembers: 4

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            text: "Management & Reports - Member 3"
            font.pixelSize: 26
            font.bold: true
        }

        Text {
            text: "Daily Expense Sheet"
            font.pixelSize: 18
        }

        TextField {
            id: expenseName
            placeholderText: "Expense name - e.g. Electricity Bill"
            Layout.fillWidth: true
        }
        TextField {
            id: expenseAmount
            placeholderText: "Amount - e.g. 5000"
            Layout.fillWidth: true
        }
        Button {
            text: "Add Expense"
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

        // ---- PROMOTIONS - Member 3 ----
        Text {
            text: "Promotions"
            font.pixelSize: 18
            font.bold: true
        }

        TextField {
            id: promoName
            placeholderText: "Promotion name - e.g. Eid Sale"
            Layout.fillWidth: true
        }
        TextField {
            id: promoDiscount
            placeholderText: "Discount % - e.g. 10"
            Layout.fillWidth: true
        }
        Button {
            text: "Add Promotion"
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

        Rectangle {
            Layout.fillWidth: true
            height: 110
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
