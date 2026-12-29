import Quickshell.Services.Pipewire
import QtQuick
import qs.services

Item { //im tired as hell
    Text {
        anchors.verticalCenter: parent.top
        anchors.horizontalCenter: parent.left

        anchors.horizontalCenterOffset: 286
        anchors.verticalCenterOffset: 40

        text: {
            if (Pipewire.defaultAudioSink.properties["device.form-factor"] === "headphone" || Pipewire.defaultAudioSink.properties["device.form-factor"] === "headset")
                return "headphones";
            else if (Pipewire.defaultAudioSink.properties["device.form-factor"] === "speaker")
                return "speaker";
            else
                return "media_output";
        }

        font.family: "Material Symbols Rounded"
        font.pixelSize: 50
        font.variableAxes: {
            "FILL": 1
        }
        renderType: Text.CurveRendering

        color: Colors.text
    }
}
