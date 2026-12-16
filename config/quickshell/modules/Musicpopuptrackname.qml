import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Text {
    id: musicpopuptrackname

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.top: parent.top
    anchors.topMargin: 240

    text: Mpris.activePlayer?.trackTitle.length > 20 ? Mpris.activePlayer?.trackTitle.substring(0, 14) + "-" : Mpris.activePlayer?.trackTitle ?? 0

    color: Colors.text

    font {
        family: "sono"
        pointSize: 18
        weight: 800
    }
}
