import QtQuick
import QtQuick.Window
import Quickshell.Widgets
import qs.modules
import qs.services
import qs.popups

Item {
    id: musicpopupmediabuttons

    anchors.bottom: parent.bottom
    anchors.bottomMargin: 13
    anchors.horizontalCenter: parent.horizontalCenter

    scale: loopbuttonmousearea.containsMouse && !Mpris.musicPlaying || shufflebuttonmousearea.containsMouse && !Mpris.musicPlaying ? 0.95 : 1

    implicitWidth: 200

    Behavior on scale {
        SpringAnimation {
            spring: 3
            damping: 0.4
        }
    }

    Rectangle {
        id: musicpopuprepeatbutton

        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.rightMargin: Mpris.musicPlaying ? 110 : 100

        topLeftRadius: implicitHeight / 2
        bottomLeftRadius: implicitHeight / 2
        topRightRadius: Mpris.musicPlaying ? 6 : 0
        bottomRightRadius: Mpris.musicPlaying ? 6 : 0

        implicitWidth: Mpris.activePlayer?.loopState > 0 ? 100 : 25
        implicitHeight: 25

        scale: loopbuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.95 : 1

        color: Colors.layer2

        visible: Mpris.activePlayer?.loopSupported ? 1 : 0

        Behavior on implicitWidth {
            SpringAnimation {
                spring: 15
                damping: 1
            }
        }


        Behavior on scale {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on topRightRadius {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on bottomRightRadius {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on anchors.rightMargin {
            SpringAnimation {
                spring: 15
                damping: 1
            }
        }

        ClippingRectangle {
            anchors.fill: parent

            color: "transparent"

            Row {

                anchors.centerIn: parent

                Text {

                    text: "repeat"

                    font.family: "Material Symbols Rounded"
                    font.pixelSize: Mpris.activePlayer?.loopState > 0 ? 25 : 23
                    font.variableAxes: {
                        "FILL": 1
                    }
                    renderType: Text.CurveRendering

                    color: Mpris.activePlayer?.loopState ?? 0 ? Colors.accent : loopbuttonmousearea.containsMouse? Colors.text_dark : Colors.text

                    Behavior on font.pixelSize {
                        SpringAnimation {
                            spring: 15
                            damping: 1
                        }
                    }
                }

                Text {

                    anchors.verticalCenter: parent.verticalCenter

                    text: {
                        if (Mpris.activePlayer?.loopState == 1)
                        "track"
                        else if (Mpris.activePlayer?.loopState == 2)
                        "album"
                        else
                        ""
                    }

                    font.family: "Sono"
                    font.pixelSize: 16
                    font.weight: 800

                    color: loopbuttonmousearea.containsMouse ? Colors.text_dark : Colors.text

                    visible: Mpris.activePlayer?.loopState > 0 ? 1 : 0
                }
            }
        }

        MouseArea {
            id: loopbuttonmousearea

            anchors.fill: parent

            onClicked: {
                Mpris.activePlayer.loopState =
                    (Mpris.activePlayer.loopState + 1) % 3
            }
        }
    }

    Rectangle {
        id: musicpopupshufflebutton

        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.leftMargin: Mpris.musicPlaying ? 110 : 100

        topLeftRadius: Mpris.musicPlaying ? 6 : 0
        bottomLeftRadius: Mpris.musicPlaying ? 6 : 0
        topRightRadius: implicitHeight / 2
        bottomRightRadius: implicitHeight / 2

        implicitWidth: Mpris.activePlayer?.shuffle ? 100 : 25
        implicitHeight: 25

        scale: shufflebuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.95 : 1

        color: Colors.layer2

        visible: Mpris.activePlayer?.shuffleSupported ? 1 : 0

        Behavior on implicitWidth {
            SpringAnimation {
                spring: 15
                damping: 1
            }
        }

        Behavior on scale {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on topLeftRadius {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on bottomLeftRadius {
            SpringAnimation {
                spring: 3
                damping: 0.4
            }
        }

        Behavior on anchors.leftMargin {
            SpringAnimation {
                spring: 15
                damping: 1
            }
        }

        ClippingRectangle {
            anchors.fill: parent

            color: "transparent"
            Row {

                anchors.centerIn: parent

                Text {

                    anchors.verticalCenter: parent.verticalCenter

                    text: "shuffle"

                    font.family: "Sono"
                    font.pixelSize: 16
                    font.weight: 800

                    color: shufflebuttonmousearea.containsMouse ? Colors.text_dark : Colors.text

                    visible: Mpris.activePlayer?.shuffle ? 1 : 0
                }

                Text {

                    text: "Shuffle"

                    font.family: "Material Symbols Rounded"
                    font.pixelSize: Mpris.activePlayer?.shuffle ?? 0 ? 25 : 23
                    font.variableAxes: {
                        "FILL": 1
                    }
                    renderType: Text.CurveRendering

                    color: Mpris.activePlayer?.shuffle ?? 0 ? Colors.accent : shufflebuttonmousearea.containsMouse? Colors.text_dark : Colors.text

                    Behavior on font.pixelSize {
                        SpringAnimation {
                            spring: 15
                            damping: 1
                        }
                    }
                }
            }
        }

        MouseArea {
            id: shufflebuttonmousearea

            anchors.fill: parent

            onClicked: Mpris.activePlayer.shuffle = !Mpris.activePlayer.shuffle
        }
    }
}
