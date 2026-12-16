import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    color: "#F5F5F5"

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
                    expenseModel.append({"name": expenseName.text, "amount": expenseAmount.text})
                    expenseName.text = ""
                    expenseAmount.text = ""
                }
            }
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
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
    }
}
