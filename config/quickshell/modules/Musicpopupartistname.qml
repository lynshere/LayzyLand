import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Text {
    id: musicpopupartistname

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.top: parent.top
    anchors.topMargin: 265

    text: Mpris.activePlayer?.trackArtist ?? 0

    color: Colors.text

    font {
        family: "sono"
        pointSize: 10
        weight: 800
    }
}
