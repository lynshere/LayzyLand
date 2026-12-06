import QtQuick
import QtQuick.Window
import Quickshell.Widgets
import qs.modules
import qs.services
import qs.popups

Item {
    id: musicpopupmediabuttons

    anchors.bottom: parent.bottom
    anchors.bottomMargin: 15
    anchors.horizontalCenter: parent.horizontalCenter

    implicitWidth: 200

    Rectangle {
        id: musicpopuprepeatbutton

        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.rightMargin: 110

        radius: implicitHeight / 2

        implicitWidth: Mpris.activePlayer?.loopState ?? 0 > 0 ? 100 : 25
        implicitHeight: 25

        scale: loopbuttonmousearea.containsMouse ? 0.95 : 1

        color: Colors.layer2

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

        ClippingRectangle {
            anchors.fill: parent

            color: "transparent"

            Row {

                anchors.centerIn: parent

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

                    color: Colors.text

                    visible: Mpris.activePlayer?.loopState ?? 0 ? 1 : 0
                }

                Text {

                    text: "repeat"

                    font.family: "Material Symbols Rounded"
                    font.pixelSize: 25
                    font.variableAxes: {
                        "FILL": 1
                    }
                    renderType: Text.CurveRendering

                    color: Mpris.activePlayer?.loopState ?? 0 ? Colors.accent : Colors.text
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
        anchors.leftMargin: 110

        radius: implicitHeight / 2

        implicitWidth: Mpris.activePlayer?.shuffle ?? 0 ? 100 : 25
        implicitHeight: 25

        scale: shufflebuttonmousearea.containsMouse ? 0.95 : 1

        color: Colors.layer2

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

                    color: Colors.text

                    visible: Mpris.activePlayer?.shuffle ?? 0 ? 1 : 0
                }

                Text {

                    text: "Shuffle"

                    font.family: "Material Symbols Rounded"
                    font.pixelSize: 25
                    font.variableAxes: {
                        "FILL": 1
                    }
                    renderType: Text.CurveRendering

                    color: Mpris.activePlayer?.shuffle ?? 0 ? Colors.accent : Colors.text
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
