import QtQuick 2.0

Item {
    id: help
    function explain(topic) {
        switch (topic) {
        case "Voice channel":
            return [["With music", "Mixes directions with Android Auto music. Use Voice volume if directions sound too quiet."],
                    ["Car's own", "On supported Volvos, turn the knob during a Maps prompt to adjust directions. After the prompt, the knob adjusts music again."]]
        case "Voice volume":
            return [["100%","Plays directions and assistant replies at the level sent by your phone."],
                    ["175%","Boosts quiet voices. Lower this if speech sounds distorted. For separate knob control, try Car's own under Voice channel."]]
        case "Frames ahead (cable)":
            return [["Fewer frames","Try 2 if a tap takes too long to appear on screen."],
                    ["More frames","Try 6 if the map stutters. Changes take effect the next time you connect by cable."]]
        case "Turn by turn":
            return [["Ours","AA+ draws a compact turn card above the driver display map. You can adjust its transparency."],
                    ["App's","Your navigation app draws its own directions. Google Maps, for example, chooses the arrow and street layout."]]
        case "Roundabouts":
            return [["Drawn here","AA+ draws the roundabout and marks your exit, such as the third exit."],
                    ["App's picture","Uses the roundabout image from your navigation app when available."]]
        case "Live map":
            return [["Standard","Leaves room for the gauges on the factory driver display."],
                    ["Full","Uses the full map area. The gauges may cover some labels."],
                    ["Custom","Enter a map resolution for a different instrument cluster layout."]]
        case "Map resolution":
            return [["Width and height","Enter pixels for the driver display map. For example, 640 by 480 is the standard picture."],
                    ["After saving","Reconnect the phone to request the new size. The center screen keeps its own resolution."]]
        case "Theme":
            return [["Auto","Follows the car's day and night setting."],
                    ["Light or Dark","Keeps the selected appearance. Choose Dark to use night colors during the day."]]
        case "Size":
            return [["Small, Normal or Large","Small fits more on screen. Large makes buttons and labels easier to read."],
                    ["DPI","Fine-tune the size. Try a slightly higher number if Normal feels too small."]]
        case "Resolution":
            var modes = [["480p, 720p or 1080p","Try 720p first. Use 480p if video stutters, or 1080p for finer detail if your phone and car support it."]]
            if (!plane.oldUnit) modes.push(["Portrait","Requests a tall picture from the phone. Try it for a different map layout."])
            return modes
        case "FPS":
            return [["30 frames per second","Uses less processing power. Try this if the map skips or freezes."],
                    ["60 frames per second","Can make scrolling smoother on compatible phones and head units."]]
        case "Maps on the driver display":
            return [["On","Shows navigation between the gauges. For the live map, select Map in the car's driver display settings. The smaller display shows turns only."],
                    ["Off","Leaves navigation on the center screen and stops sending the map to the gauges."]]
        case "Transparency":
            return [["0%","The AA+ turn card has a solid background for easier reading."],
                    ["Higher values","Show more of the road behind the card. Try 50% with Turn by turn set to Ours."]]
        case "Music":
            return [["Off","Use the whole driver display map."],
                    ["Compact","Show a smaller cover with the song and artist. This leaves more room for the map."],
                    ["Large","Show the original larger cover with both lines of text. Reconnect after choosing a size."]]
        case "Wi-Fi":
            return [["On","Allows wireless Android Auto. For example, connect the car to your phone's hotspot."],
                    ["Off","Connect the phone using a USB data cable."]]
        case "Full screen":
            return [["On","AA+ asks to fill the center screen when it opens."],
                    ["Off","AA+ starts in the view Sensus chooses. You can still expand it manually."]]
        case "Microphone":
            return [["On","Lets Android Auto use the car's microphone for voice requests, such as asking for directions home."],
                    ["Off","The phone receives silence from AA+."]]
        }
        return []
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
            Text { text: plane.helpTopic; width: parent.width; wrapMode: Text.WordWrap; color: plane.ink; font.pixelSize: 34 }
            Rectangle { width: parent.width; height: 1; color: plane.line }
            Repeater {
                model: help.explain(plane.helpTopic)
                Column {
                    width: contents.width; spacing: 6
                    Text { width: parent.width; text: modelData[0]; color: plane.primary; font.pixelSize: 26; font.bold: true; wrapMode: Text.WordWrap }
                    Text { width: parent.width; text: modelData[1]; color: plane.ink; font.pixelSize: 25; wrapMode: Text.WordWrap }
                }
            }
            Press { width: parent.width; height: 70; strong: true; label: "Got it"; onHit: plane.helpTopic = "" }
        }
    }
}
