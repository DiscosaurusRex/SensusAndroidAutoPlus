import QtQuick 2.0

Item {
    visible: plane.helpTopic !== ""
    function explain(topic) {
        switch (topic) {
        case "Theme": return plane.tr("Auto follows the car’s lights. Light and Dark keep one theme all day.")
        case "Size": return plane.tr("Large makes buttons and text bigger. Choose DPI to fine-tune their size.")
        case "Resolution": return plane.tr("Higher resolutions sharpen the center screen. Try 720p if the picture stutters.")
        case "FPS": return plane.tr("60 makes motion smoother. Try 30 if the display lags.")
        case "Wi-Fi": return plane.tr("Enable wireless connections, or leave this off to use a USB data cable.")
        case "Full screen": return plane.tr("Turn this on to open Android Auto in full screen at startup.")
        case "Microphone": return plane.tr("Let the phone hear voice requests through the car’s microphone, such as a request for directions home.")
        case "Map": return plane.tr("Show navigation between the gauges. Select Map in the car’s driver display settings. The smaller display shows turns only.")
        case "Music": return plane.tr("Show the song below the map. Turn the map off to show just the song and cover.")
        case "Background": return plane.tr("Choose a plain background or a blurred copy of the album cover behind the song.")
        case "Map zoom": return plane.tr("Lower the zoom to see more road. Raise it for larger street names.")
        case "Transparency": return plane.tr("Raise this to see more map through the turn card. Lower it for better contrast.")
        case "Turn by turn": return plane.tr("“Ours” uses the Android Auto+ turn card with adjustable transparency. “App’s” uses the layout from your navigation app.")
        case "Head-up display": return plane.tr("Show the next turn on the windshield if the car has a compatible head-up display.")
        case "Frames ahead (cable)": return plane.tr("Try 2 for quicker taps or 6 for smoother motion. Reconnect the USB cable to apply.")
        case "Voice volume": return plane.tr("Adjust directions and assistant replies mixed with music. Reduce this if speech sounds distorted.")
        case "Car audio": return plane.tr("“Stops” lets phone playback interrupt the radio. “Stays on” keeps the radio playing until you start playback. “Car’s own” lets the phone request audio, then keeps the source you select.")
        case "Voice channel": return plane.tr("“With music” mixes speech into phone audio. “Car’s own” uses a separate guidance channel on supported cars. Turn the volume knob during a Maps prompt to adjust speech.")
        case "Mic channel": return plane.tr("“Shared” opens the microphone directly. “Car’s own” requests the car’s noise cancellation. Try “Shared” if calls go silent.")
        case "Call warning": return plane.tr("Warn when the USB phone is missing from the car’s Bluetooth call connections. Turning the warning off only hides the message.")
        case "Position": return plane.tr("Choose the phone’s GPS or send the car’s position to Android Auto. Reconnect after changing this.")
        case "Roundabouts": return plane.tr("Android Auto+ can draw the exit arrow or use the roundabout image supplied by your navigation app.")
        case "Map motion": return plane.tr("Try “Smooth” if the driver display map moves in jumps. Reconnect to apply the change.")
        case "Live map": return plane.tr("“Standard” leaves room for the gauges. “Full” uses the entire map area. “Custom” lets you set the map resolution.")
        case "Map resolution": return plane.tr("Enter the driver display map width and height in pixels, for example 640 by 480. This does not resize the center screen.")
        case "Hotspot address": return plane.tr("Enter the phone hotspot’s IP address for a wireless connection. A USB connection does not need this address.")
        }
        return ""
    }

    Rectangle { anchors.fill: parent; color: "black"; opacity: 0.72 }
    MouseArea { anchors.fill: parent; onClicked: plane.helpTopic = "" }
    Rectangle {
        objectName: "helpCard"
        anchors.centerIn: parent
        width: parent.width - 80; height: contents.height + 64
        radius: 32; color: plane.card
        MouseArea { anchors.fill: parent }
        Column {
            id: contents
            x: 32; y: 32; width: parent.width - 64; spacing: 24
            Text { objectName: "helpTitle"; text: plane.tr(plane.helpTopic); width: parent.width; wrapMode: Text.Wrap; color: plane.primary; font.pixelSize: 34 }
            Rectangle { width: parent.width; height: 1; color: plane.line }
            Text { objectName: "helpBody"; text: explain(plane.helpTopic); width: parent.width; wrapMode: Text.Wrap; color: plane.ink; font.pixelSize: 26 }
            Press { objectName: "helpClose"; width: parent.width; height: 70; strong: true; label: "OK"; onHit: plane.helpTopic = "" }
        }
    }
}
