import Quickshell
import Quickshell.Services.Pipewire
import QtQuick
import qs.services

Flickable {
    anchors.left: parent.left
    anchors.top: parent.top

    anchors.leftMargin: 10
    anchors.topMargin: 5

    height: 95
    width: 213

    clip: true

    contentHeight: coloumn.height + 5

    boundsBehavior: Flickable.StopAtBounds

    ScriptModel {
        id: outputSinks
        values: Pipewire.nodes.values.filter(node => node.audio !== null && node.isSink && !node.isStream)
    }

    PwObjectTracker {
        objects: outputSinks.values
    }

    Column {
        id: coloumn

        spacing: 3

        Repeater {
            model: Pipewire.nodes.values.filter(node => node.isSink && !node.isStream && node.nickname)

            Rectangle {
                required property var modelData

                height: 20
                width: 193

                color: Colors.layer2

                radius: height / 2

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 4

                    text: modelData.nickname.length > 14 ? modelData.nickname.substring(0, 14) + "..." : modelData.nickname

                    color: modelData.name == Pipewire.defaultAudioSink.name ? Colors.accent : Colors.text

                    font.weight: 800
                    font.family: "Sono"
                    font.pointSize: 10
                }

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: 5

                    text: {
                        if (modelData.properties["device.form-factor"] === "headphone" || modelData.properties["device.form-factor"] === "headset")
                            return "headphones";
                        else if (modelData.properties["device.form-factor"] === "speaker")
                            return "speaker";
                        else
                            return "media_output";
                    }

                    font.family: "Material Symbols Rounded"
                    font.pixelSize: 21
                    font.variableAxes: { "FILL": 1 }
                    renderType: Text.CurveRendering

                    color: modelData.name == Pipewire.defaultAudioSink.name ? Colors.accent : Colors.text
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Pipewire.preferredDefaultAudioSink = modelData
                }
            }
        }
    }
}
