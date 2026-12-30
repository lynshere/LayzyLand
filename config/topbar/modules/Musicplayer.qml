import QtQuick
import Quickshell.Widgets
import qs.services

Rectangle {
    id: musicrectangle

    required property var musicpopup

    property alias musicrectangle: musicrectangle

    property bool hoverd: musicplayermousearea.containsMouse

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.horizontalCenterOffset: 400
    anchors.verticalCenter: parent.verticalCenter

    implicitWidth: Mpris.musicPlaying ? 128 : Mpris.activePlayer ? 94 : 0
    implicitHeight: moduleheight

    radius: implicitHeight / 2

    color: Colors.layer1

    Behavior on implicitWidth {
        SpringAnimation {
            spring: 3
            damping: 0.4
        }
    }

    ClippingRectangle {
        anchors.fill: parent

        implicitWidth: Mpris.musicPlaying ? 128 : Mpris.activePlayer ? 94 : 0
        implicitHeight: moduleheight

        radius: implicitHeight / 2

        color: "transparent"

        MouseArea {
            id: musicplayermousearea

            anchors {
                fill: parent
                leftMargin: -30
                rightMargin: -30
                topMargin: -5
                bottomMargin: -5
            }

            hoverEnabled: true

            onContainsMouseChanged: {
                if (containsMouse) {
                    musicpopup.whilstcloseing();
                }
            }
        }

        Row {
            id: mediabuttons

            anchors.centerIn: parent

            spacing: Mpris.musicPlaying ? 5 : -1

            scale: previousbuttonmousearea.containsMouse && !Mpris.musicPlaying || playbuttonmousearea.containsMouse && !Mpris.musicPlaying || nextbuttonmousearea.containsMouse && !Mpris.musicPlaying ? 0.96 : 1

            Behavior on scale {
                SpringAnimation {
                    spring: 3
                    damping: 0.4
                }
            }

            Behavior on spacing {
                SpringAnimation {
                    spring: 3
                    damping: 0.4
                }
            }

            Rectangle {
                topLeftRadius: implicitHeight / 2
                bottomLeftRadius: implicitHeight / 2
                topRightRadius: Mpris.musicPlaying ? 5 : 0
                bottomRightRadius: Mpris.musicPlaying ? 5 : 0

                implicitWidth: Mpris.musicPlaying ? 33 : 22
                implicitHeight: 22

                scale: previousbuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.96 : 1

                color: Colors.layer2

                Behavior on scale {
                    SpringAnimation {
                        spring: 3
                        damping: 0.4
                    }
                }

                Behavior on implicitWidth {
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
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: Mpris.musicPlaying ? 4 : -2

                    text: "skip_previous"

                    font.family: "Material Symbols Rounded"
                    font.pixelSize: 25
                    font.variableAxes: {
                        "FILL": 1
                    }
                    renderType: Text.CurveRendering

                    color: previousbuttonmousearea.containsMouse ? Colors.text_dark : Colors.text

                    Behavior on anchors.rightMargin {
                        SpringAnimation {
                            spring: 3
                            damping: 0.4
                        }
                    }
                }

                MouseArea {
                    id: previousbuttonmousearea

                    anchors.fill: parent

                    onClicked: Mpris.activePlayer?.previous()
                }
            }

            Rectangle {
                implicitWidth: 44
                implicitHeight: 22

                radius: Mpris.musicPlaying ? 5 : 0

                color: Colors.layer2

                scale: playbuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.96 : 1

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
                topRightRadius: implicitHeight / 2
                bottomRightRadius: implicitHeight / 2
                topLeftRadius: Mpris.musicPlaying ? 5 : 0
                bottomLeftRadius: Mpris.musicPlaying ? 5 : 0

                implicitWidth: Mpris.musicPlaying ? 33 : 22
                implicitHeight: 22

                scale: nextbuttonmousearea.containsMouse && Mpris.musicPlaying ? 0.96 : 1

                color: Colors.layer2

                Behavior on scale {
                    SpringAnimation {
                        spring: 3
                        damping: 0.4
                    }
                }

                Behavior on implicitWidth {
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
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: Mpris.musicPlaying ? 4 : -2

                    text: "skip_next"

                    font.family: "Material Symbols Rounded"
                    font.pixelSize: 25
                    font.variableAxes: {
                        "FILL": 1
                    }
                    renderType: Text.CurveRendering

                    color: nextbuttonmousearea.containsMouse ? Colors.text_dark : Colors.text

                    Behavior on anchors.leftMargin {
                        SpringAnimation {
                            spring: 3
                            damping: 0.4
                        }
                    }
                }

                MouseArea {
                    id: nextbuttonmousearea

                    anchors.fill: parent

                    onClicked: Mpris.activePlayer?.next()
                }
            }
        }
    }
}
