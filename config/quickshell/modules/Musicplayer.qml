import QtQuick
import qs.services

Rectangle {
    //probably rework aswell

    id: musicrectangle
    property alias musicrectangle: musicrectangle

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.horizontalCenterOffset: 400
    anchors.verticalCenter: parent.verticalCenter

    implicitWidth: mediabuttons.implicitWidth + 20
    implicitHeight: moduleheight
    radius: implicitHeight / 2

    color: Colors.layer1

    Behavior on implicitWidth {
        SpringAnimation {
            spring: 15
            damping: 0.4
        }
    }

    Row {
        id: mediabuttons

        anchors.centerIn: parent

        spacing: 5

        Rectangle {
            visible: Mpris.musicPlaying

            implicitWidth: 33
            implicitHeight: 22
            radius: implicitHeight / 2

            color: previousbuttonmousearea.containsMouse ? Colors.accent : Colors.layer2

            Text {
                anchors.centerIn: parent

                text: "skip_previous"

                font.family: "Material Symbols Rounded"
                font.pixelSize: 25
                font.variableAxes: {
                    "FILL": 1
                }
                renderType: Text.CurveRendering

                color: previousbuttonmousearea.containsMouse ? Colors.text_dark : Colors.text
            }

            MouseArea {
                id: previousbuttonmousearea

                anchors.fill: parent

                onClicked: Mpris.activePlayer.previous()
            }
        }

        Rectangle {
            implicitWidth: 44
            implicitHeight: 22
            radius: implicitHeight / 2

            color: playbuttonmousearea.containsMouse ? Colors.accent : Colors.layer2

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
            visible: Mpris.musicPlaying

            implicitWidth: 33
            implicitHeight: 22
            radius: implicitHeight / 2

            color: nextbuttonmousearea.containsMouse ? Colors.accent : Colors.layer2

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
}
