import QtQuick
import Quickshell.Widgets
import qs.modules
import qs.services
import qs.popups

Rectangle {
    implicitWidth: 220
    implicitHeight: 220

    anchors.top: parent.top
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.topMargin: 10

    radius: 16

    color: Colors.layer1

    ClippingRectangle {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 5

        implicitWidth: 210
        implicitHeight: 210

        radius: 16

        Image {
            anchors.centerIn: parent

            height: 210

            fillMode: Image.PreserveAspectFit

            source: Mpris.activePlayer?.trackArtUrl ?? ""
        }
    }
}
