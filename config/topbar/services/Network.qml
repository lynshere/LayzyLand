pragma Singleton

import Quickshell
import Quickshell.Networking
import QtQuick

Singleton {
    property var wifiDevice: Networking.devices.values.find(device => device.type === DeviceType.Wifi)

    property var nearbynetworks: Networking.devices

    property var wifi: wifiDevice?.networks.values.find(network => network.connected) ?? null

    Component.onCompleted: {
        console.log("Devices:", Networking.devices.values)
        console.log("WiFi device:", wifiDevice)
        console.log("WiFi:", wifi)
    }
}
