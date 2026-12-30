import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Widgets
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

                scale: statuscolumnmousearea.containsMouse ? 0.96 : 1

                Behavior on scale {
                    SpringAnimation {
                        spring: 3
                        damping: 0.4
                    }
                }

                clip: true

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 4

                    text: modelData.nickname.length > 14 ? modelData.nickname.substring(0, 14) + "..." : modelData.nickname

                    color: Colors.text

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
                    font.variableAxes: {
                        "FILL": 1
                    }
                    renderType: Text.CurveRendering

                    color: Colors.text
                }

                ClippingRectangle {
                    anchors.fill: parent

                    radius: parent.radius

                    color: "transparent"

                    Rectangle {
                        height: parent.height
                        width: modelData.name == Pipewire.defaultAudioSink?.name ? parent.width : 0

                        color: Colors.accent

                        radius: 7

                        Behavior on width {
                            SpringAnimation {
                                spring: 2
                                damping: 0.4
                            }
                        }

                        clip: true

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 4

                            text: modelData.nickname.length > 17 ? modelData.nickname.substring(0, 14) + "..." : modelData.nickname

                            color: Colors.text_dark

                            font.weight: 800
                            font.family: "Sono"
                            font.pointSize: 10
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 167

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
                            font.variableAxes: {
                                "FILL": 1
                            }
                            renderType: Text.CurveRendering

                            color: Colors.text_dark
                        }
                    }
                }


                MouseArea {
                    id: statuscolumnmousearea

                    anchors.fill: parent
                    onClicked: Pipewire.preferredDefaultAudioSink = modelData
                }
            }
        }
    }
}
