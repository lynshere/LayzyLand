import Quickshell.Services.Pipewire
import QtQuick

Item {
    Column {
        Repeater {
            model: Pipewire.nodes.values.filter(node => node.isSink)

            Text {
                required property var modelData

                text: modelData.name

                color: "white"

                MouseArea {
                    anchors.fill: parent
                    onClicked: Pipewire.preferredDefaultAudioSink = modelData
                }
            }
        }
    }
}
