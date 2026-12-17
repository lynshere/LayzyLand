import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Row {
    id: musicpopupmediabuttons

    anchors.bottom: parent.bottom
    anchors.bottomMargin: Mpris.activePlayer?.loopSupported && Mpris.activePlayer?.shuffleSupported ? 45 : 33
    anchors.horizontalCenter: parent.horizontalCenter

    spacing: Mpris.musicPlaying ? 8 : -1

    scale: previusbuttonmousearea.containsMouse && !Mpris.musicPlaying || playbuttonmousearea.containsMouse && !Mpris.musicPlaying ||nextbuttonmousearea.containsMouse && !Mpris.musicPlaying ? 0.95 : 1

    Behavior on scale {
        SpringAnimation {
            spring: 3
            damping: 0.4
        }
    }

    Rectangle {
        id: musicpopuppreviusbutton

        topLeftRadius: implicitHeight / 2
        bottomLeftRadius: implicitHeight / 2
        topRightRadius: Mpris.musicPlaying ? 15 : 0
        bottomRightRadius: Mpris.musicPlaying ? 15 : 0

        implicitWidth: 60
        implicitHeight: 50

        scale: previusbuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.95 : 1

        color: Colors.layer2

        Behavior on scale {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on topRightRadius {
            SpringAnimation {
                spring: 2
                damping: 0.4
            }
        }

        Behavior on bottomRightRadius {
            SpringAnimation {
                spring: 2
                damping: 0.4
            }
        }

        Text {
            anchors.centerIn: parent

            text: "skip_previous"

            font.family: "Material Symbols Rounded"
            font.pixelSize: 25
            font.variableAxes: {
                "FILL": 1
            }
            renderType: Text.CurveRendering

            color: previusbuttonmousearea.containsMouse ? Colors.text_dark : Colors.text
        }

        MouseArea {
            id: previusbuttonmousearea

            anchors.fill: parent

            onClicked: Mpris.activePlayer.previous()
        }
    }

    Rectangle {
        id: musicpopupplaybutton

        radius: Mpris.musicPlaying ? 15 : 0

        implicitWidth: Mpris.musicPlaying ? 90 : 50
        implicitHeight: 50

        scale: playbuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.95 : 1

        color: Colors.layer2

        Behavior on radius {
            SpringAnimation {
                spring: 2
                damping: 0.4
            }
        }

        Behavior on scale {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on implicitWidth {
            SpringAnimation {
                spring: 15
                damping: 1
            }
        }

        Text {
            anchors.centerIn: parent

            text: Mpris.musicPlaying ? "pause" : "play_arrow"

            font.family: "Material Symbols Rounded"
            font.pixelSize: 25
            font.variableAxes: {
                "FILL": 1
            }
            renderType: Text.CurveRendering

            color: playbuttonmousearea.containsMouse ? Colors.text_dark : Colors.text
        }

        MouseArea {
            id: playbuttonmousearea

            anchors.fill: parent

            onClicked: Mpris.activePlayer.togglePlaying()
        }
    }

    Rectangle {
        id: musicpopupnextbutton

        topRightRadius: implicitHeight / 2
        bottomRightRadius: implicitHeight / 2
        topLeftRadius: Mpris.musicPlaying ? 15 : 0
        bottomLeftRadius: Mpris.musicPlaying ? 15 : 0

        implicitWidth: 60
        implicitHeight: 50

        scale: nextbuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.95 : 1

        color: Colors.layer2

        Behavior on scale {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on topLeftRadius {
            SpringAnimation {
                spring: 2
                damping: 0.4
            }
        }

        Behavior on bottomLeftRadius {
            SpringAnimation {
                spring: 2
                damping: 0.4
            }
        }

        Text {
            anchors.centerIn: parent

            text: "skip_next"

            font.family: "Material Symbols Rounded"
            font.pixelSize: 25
            font.variableAxes: {
                "FILL": 1
            }
            renderType: Text.CurveRendering

            color: nextbuttonmousearea.containsMouse ? Colors.text_dark : Colors.text
        }

        MouseArea {
            id: nextbuttonmousearea

            anchors.fill: parent

            onClicked: Mpris.activePlayer.next()
        }
    }
}
