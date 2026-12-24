import QtQuick
import QtQuick.Controls
import QtQuick.Window

Rectangle {
    anchors.fill: parent
    color: "#F5F5F5"

    Column {
        anchors.centerIn: parent
        spacing: 12
        width: 320

        Text {
            text: "Login"
            font.pixelSize: 32
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }

        TextField {
            id: userField
            placeholderText: "Username"
            width: parent.width
        }

        TextField {
            id: passField
            placeholderText: "Password"
            echoMode: TextInput.Password
            width: parent.width
        }

        Button {
            text: "Login"
            width: parent.width
            onClicked: {
                Window.window.currentScreen = "dashboard"
            }
        }

        Text {
            text: "Username / Password kuch bhi likho, login ho jayega"
            font.pixelSize: 12
            color: "grey"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}