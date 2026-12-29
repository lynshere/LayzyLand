import QtQuick
import Quickshell.Services.Pipewire
import qs.services

Rectangle {
    id: outputicon

    anchors.verticalCenter: parent.verticalCenter
    height: 22
    width: 44

    radius: height / 2

    color: Colors.layer2

    property alias hovered: outputiconmousearea.containsMouse

    //Ai disclaimer, I didnt know this is how that worked
    PwObjectTracker {
        objects: Pipewire.defaultAudioSink
    }
    //disclaimer end

    MouseArea {
        id: outputiconmousearea

        anchors.fill: parent

        acceptedButtons: Qt.NoButton
        hoverEnabled: true

        onHoveredChanged: if (hovered) statusicons.lasthoverd = "outputicon"
    }

    Text {
        anchors.centerIn: parent

        text: {
            if (Pipewire.defaultAudioSink == null)
                return "wifi_off";
            if (!Pipewire.defaultAudioSink.ready)
                return "monitor";
            if (Pipewire.defaultAudioSink.properties["device.form-factor"] === "headphone" || Pipewire.defaultAudioSink.properties["device.form-factor"] === "headset")
                return "headphones";
            else if (Pipewire.defaultAudioSink.properties["device.form-factor"] === "speaker")
                return "speaker";
            else
                return "monitor";
        }

        font.family: "Material Symbols Rounded"
        font.pixelSize: 25
        font.variableAxes: { "FILL": 1 }
        renderType: Text.CurveRendering
        color: Colors.text
    }
}
