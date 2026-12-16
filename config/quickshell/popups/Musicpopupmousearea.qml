import QtQuick
import qs.services

MouseArea {
    id: musicpopupmousearea

    required property var musicpopup
    required property var musicplayer

    anchors.fill: musicplayer
    anchors.leftMargin: -85
    anchors.rightMargin: -85

    hoverEnabled: true
    acceptedButtons: Qt.NoButton

    onEntered: {
        musicpopup.musicpopupclosedelay.stop();

        if (!Mpris.musicPlaying)
            return;

        if (musicpopup.musicpopupscale.yScale > 0.00001) {
            musicpopup.musicpopoutopen = true;
            musicpopup.musicpopupopendelay.stop();
        } else {
            musicpopup.musicpopupopendelay.start();
        }
    }

    onExited: {
        musicpopup.musicpopupopendelay.stop();

        if (musicpopup.musicpopoutopen)
            musicpopup.musicpopupclosedelay.start();
    }
}
