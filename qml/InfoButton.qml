import QtQuick 2.0

MouseArea {
    id: info
    property string topic: ""
    objectName: "info-" + topic
    width: 54; height: parent.height; z: 1
    onClicked: plane.helpTopic = topic
    Rectangle {
        anchors.centerIn: parent
        width: 30; height: 30; radius: 15
        border.width: 2; border.color: plane.primary
        color: info.pressed ? plane.primary : "transparent"
        Text { anchors.centerIn: parent; text: "i"; font.pixelSize: 21; font.bold: true; color: info.pressed ? plane.overPrimary : plane.primary }
    }
}
