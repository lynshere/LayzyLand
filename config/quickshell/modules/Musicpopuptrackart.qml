import QtQuick
import Quickshell.Widgets
import qs.modules
import qs.services
import qs.popups

ClippingRectangle {
    anchors.top: parent.top
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.topMargin: 15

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
