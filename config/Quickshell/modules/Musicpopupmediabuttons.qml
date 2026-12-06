import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Row {
    id: musicpopupmediabuttons

    anchors.bottom: parent.bottom
    anchors.bottomMargin: 45
    anchors.horizontalCenter: parent.horizontalCenter

    spacing: 8

    Rectangle {
        id: musicpopuppreviusbutton

        radius: implicitHeight / 2

        implicitWidth: 60
        implicitHeight: 50

        scale: previusbuttonmousearea.containsMouse ? 0.95 : 1

        color: Colors.layer2

        Behavior on scale {
            SpringAnimation {
                spring: 3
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

        radius: Mpris.musicPlaying ? 15 : implicitHeight / 2

        implicitWidth: Mpris.musicPlaying ? 90 : 50
        implicitHeight: 50

        scale: playbuttonmousearea.containsMouse ? 0.95 : 1

        color: Colors.layer2

        Behavior on radius {
            SpringAnimation {
                spring: 3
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
                damping: 0.4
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

        radius: implicitHeight / 2

        implicitWidth: 60
        implicitHeight: 50

        scale: nextbuttonmousearea.containsMouse ? 0.95 : 1

        color: Colors.layer2

        Behavior on scale {
            SpringAnimation {
                spring: 3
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
