import QtQuick
import Quickshell
import qs.services

Rectangle {
    id: clockrect

    anchors.verticalCenter: parent.verticalCenter
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.horizontalCenterOffset: -110

    implicitHeight: moduleheight
    implicitWidth: clock.implicitWidth + 8
    radius: implicitHeight / 2

    color: Colors.layer1

    Text {
        id: clock

        anchors.centerIn: parent

        SystemClock {
            id: sysclock
            precision: SystemClock.Minutes
        }

        text: Qt.formatDateTime(sysclock.date, "hh:mm")

        color: Colors.accent

        font {
            weight: 800
            family: "Sono"
            pointSize: 15
        }
    }
}
