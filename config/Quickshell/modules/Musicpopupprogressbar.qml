import Quickshell
import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Canvas {
    id: musicpopupseekbar

    anchors.bottom: parent.bottom
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottomMargin: 90

    width: 250
    height: 50

    property real progress: Mpris.activePlayer?.position / Mpris.activePlayer?.length
    property real phase: 0
    property real playingheightmod: Mpris.musicPlaying ? 1 : 0
    property real backgroundheight: Mpris.musicPlaying ? 20 : 10

    onProgressChanged: requestPaint()
    onPhaseChanged: requestPaint()

    NumberAnimation on phase {
        from: 0
        to: Math.PI * 2
        duration: 2000
        loops: Animation.Infinite
    }

    onPaint: {
        getContext("2d").clearRect(0, 0, width, height);

        //unplayed
        getContext("2d").beginPath();
        getContext("2d").moveTo(20, height / 2);
        getContext("2d").lineTo(width - 20, height / 2);
        getContext("2d").lineWidth = backgroundheight;
        getContext("2d").lineCap = "round";
        getContext("2d").strokeStyle = Colors.layer2;
        getContext("2d").stroke();

        //played
        getContext("2d").beginPath();

        for (let x = 20; x <= 20 + (width - 40) * progress; x++) {
            let y = height / 2 + (Math.sin(x * 0.2 + phase) * 5) * playingheightmod;

            if (x === 20)
                getContext("2d").moveTo(x, y);
            else
                getContext("2d").lineTo(x, y);
        }

        getContext("2d").lineWidth = 8;
        getContext("2d").lineCap = "round";
        getContext("2d").strokeStyle = Colors.accent;
        getContext("2d").stroke();
    }

    //anims

    Behavior on playingheightmod {
        SpringAnimation {
            spring: 2
            damping: 0.17
        }
    }

    Behavior on backgroundheight {
        SpringAnimation {
            spring: 2
            damping: 0.17
        }
    }

    FrameAnimation {
        running: Mpris.musicPlaying

        onTriggered: Mpris.activePlayer.positionChanged()
    }
}
