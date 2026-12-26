import Quickshell
import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Item {
    required property var musicplayer
    required property var topbar_shape
    required property var topbar

    width: 0
    height: 0

    function whilstcloseing() {
        if (!musicpopup.musicpopupfullycolsed) {
            musicpopup.musicpopupopen = true
        }
    }

    Timer {
        id: musicpopupopendelay

        interval: 300
        repeat: false

        running: Mpris.musicPlaying && musicplayer.hoverd && musicpopup.musicpopupfullycolsed == true

        onTriggered: {
            musicpopup.musicpopupopen = true
            musicpopupwindow.isvisible = true
        }
    }

    Timer {
        id: musicpopupclosedelay

        interval: 300
        repeat: false

        running: !musicplayer.hoverd && !musicpopupmousearea.containsMouse

        onTriggered: musicpopup.musicpopupopen = false
    }

    Timer {
        id: musicpopupvisibletimer

        interval: 10
        repeat: false

        running: musicpopup.musicpopupfullycolsed

        onTriggered: musicpopupwindow.isvisible = false
    }

    PopupWindow{
        id: musicpopupwindow

        property bool isvisible

        anchor.window: topbar
        anchor {
            edges: Edges.Bottom
            gravity: Edges.Bottom

            rect {
                x: musicplayer.musicrectangle.x + topbar_shape.x + musicplayer.musicrectangle.implicitWidth / 2
                y: topbar_shape.y + topbar_shape.height - 3
            }
        }

        implicitWidth: 316
        implicitHeight: 416

        color: "transparent"

        visible: isvisible

        MouseArea {
            id: musicpopupwindowmousearea

            anchors.fill: parent

            hoverEnabled: true

            onContainsMouseChanged: {
                if (containsMouse) {
                    whilstcloseing()
                }
            }
        }

        Rectangle {
            id: musicpopup

            anchors.horizontalCenter: parent.horizontalCenter

            property bool musicpopupopen
            property bool musicpopupfullycolsed: height < 0.1

            width: 300
            height: musicpopupopen ? 400 : 0

            bottomLeftRadius: 20
            bottomRightRadius: 20

            color: Colors.base

            Behavior on height {
                SpringAnimation {
                    spring: 4
                    damping: 0.35
                }
            }

            MouseArea{
                id: musicpopupmousearea

                anchors{
                    fill: parent
                    leftMargin: -8
                    rightMargin: -8
                    bottomMargin: -8
                }

                hoverEnabled: true
            }

            clip: true

            Rectangle {
                implicitWidth: 270
                implicitHeight: 150

                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.topMargin: 241

                radius: 15

                color: Colors.layer1

                Musicpopuptrackname {}

                Musicpopupartistname {}

                Musicpopupprogressbar {}

                Musicpopupmediabuttons {}

                Musicpopupextrabuttons {}
            }

            Musicpopuptrackart {}
        }
    }
}
