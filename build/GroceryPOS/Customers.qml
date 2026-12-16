import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    color: "#F5F5F5"
    property int totalCredit: 0

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 12

        Text { text: "Customers & Credit "; font.pixelSize: 28; font.bold: true }
        Text { text: "Customer Name, Phone and Credit "; font.pixelSize: 16 }

        TextField { id: custName; placeholderText: "Customer Name"; Layout.fillWidth: true }
        TextField { id: custPhone; placeholderText: "Phone Number"; Layout.fillWidth: true }
        TextField { id: custCredit; placeholderText: "Credit Amount (Rs)"; Layout.fillWidth: true }

        Button {
            text: "Add Customer"
            Layout.fillWidth: true
            onClicked: {
                if (custName.text !== "" && custCredit.text !== "") {
                    totalCredit += parseInt(custCredit.text)
                    custModel.append({"name": custName.text, "phone": custPhone.text, "credit": custCredit.text})
                    custName.text = ""; custPhone.text = ""; custCredit.text = ""
                }
            }
        }

        Text { text: "Total Credit: Rs " + totalCredit; font.pixelSize: 18; font.bold: true }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            model: custModel
            delegate: Rectangle {
                width: parent.width; height: 50; color: "white"; radius: 8
                RowLayout {
                    anchors.fill: parent; anchors.margins: 8
                    Text { text: model.name; font.bold: true; Layout.fillWidth: true }
                    Text { text: model.phone }
                    Text { text: "Rs " + model.credit; color: "red"; font.bold: true }
                }
            }
        }

        ListModel { id: custModel }
    }
}