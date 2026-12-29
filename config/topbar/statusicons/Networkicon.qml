import QtQuick
import Quickshell.Networking
import qs.services

Rectangle {
    id: networkicon

    anchors.verticalCenter: parent.verticalCenter

    height: 22
    width: 44

    radius: height / 2

    color: Colors.layer2

    property var wifiDevice: Networking.devices.values.find(device => device.type === DeviceType.Wifi)

    property var wifi: wifiDevice?.networks.values.find(network => network.connected) ?? null

    property alias hovered: networkiconmousearea.containsMouse

    MouseArea {
        id: networkiconmousearea

        anchors.fill: parent

        acceptedButtons: Qt.NoButton
        hoverEnabled: true

        onHoveredChanged: if (hovered) statusicons.lasthoverd = "networkicon"
    }

    Text {
        anchors.centerIn: parent

        text: "wifi"

        font.family: "Material Symbols Rounded"
        font.pixelSize: 25
        font.variableAxes: {
            "FILL": 1
        }

        renderType: Text.CurveRendering
        color: Colors.text_dark
    }

    Text {
        anchors.centerIn: parent

        function wifiicon() {
            if (!networkicon.wifi)
                return "wifi_off";
            if (networkicon.wifi.signalStrength >= 0.75)
                return "wifi";
            else if (networkicon.wifi.signalStrength >= 0.5)
                return "wifi_2_bar";
            else if (networkicon.wifi.signalStrength >= 0.25)
                return "wifi_1_bar";
            else
                return "wifi_off";
        }

        text: wifiicon()

        font.family: "Material Symbols Rounded"
        font.pixelSize: 25
        font.variableAxes: {
            "FILL": 1
        }

        renderType: Text.CurveRendering
        color: Colors.text
    }
}
