import QtQuick 2.0

// a line in a card of settings: its name, and the values side by side, the one that is used filled
Item {
    id: me
    property string name: ""
    property int labelWidth: 204
    property variant values: []
    property variant texts: []
    property int now: 0
    property int at: 0
    signal picked(int value)
    function look() { for (var i = 0; i < values.length; i++) if (values[i] === now) at = i; }
    onNowChanged: look()
    onValuesChanged: look()
    height: 80
    InfoButton { topic: me.name }
    Text { x: 60; height: parent.height; verticalAlignment: Text.AlignVCenter; text: me.name; color: plane.ink; font.pixelSize: 27 }
    Rectangle {
        id: frame
        property real part: (width - 8) / Math.max(1, me.values.length)
        anchors { right: parent.right; rightMargin: 16; verticalCenter: parent.verticalCenter }
        width: parent.width - me.labelWidth - 16; height: Math.min(64, parent.height - 4); radius: height / 2; color: plane.back
        Rectangle { x: 4 + me.at * frame.part; y: 4; width: frame.part; height: frame.height - 8; radius: height / 2; color: plane.chosen; Behavior on x { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } } }
        Repeater {
            model: me.values.length
            Item {
                x: 4 + index * frame.part; y: 4; width: frame.part; height: frame.height - 8
                Rectangle { anchors.fill: parent; radius: 28; color: plane.overTonal; opacity: area.pressed ? 0.12 : 0 }
                Text { anchors.centerIn: parent; text: me.texts[index]; color: index === me.at ? plane.overChosen : plane.soft; font.pixelSize: 24 }
                MouseArea { id: area; anchors.centerIn: parent; width: parent.width; height: me.height; onClicked: me.picked(me.values[index]) }
            }
        }
    }
}
