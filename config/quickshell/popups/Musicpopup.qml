import Quickshell
import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Item {

    width: 0
    height: 0

    property alias musicpopupopendelay: musicpopupopendelay
    property alias musicpopupclosedelay: musicpopupclosedelay
    property alias musicpopoutopen: musicpopup.musicpopoutopen
    property alias musicpopupscale: musicpopupscale
    property bool mouseinsidepopup: musicpopuphoverhandler.hovered

    required property var musicplayer
    required property var topbar_shape
    required property var mousearea
    required property var topbar

    Connections {
        target: Mpris

        function onMusicPlayingChanged() {
            musicpopupopendelay.stop();
            musicpopupclosedelay.stop();

            if (Mpris.musicPlaying) {
                if (musicpopupscale.yScale > 0.00001) {
                    musicpopup.musicpopoutopen = true;
                } else {
                    musicpopupopendelay.start();
                }
            } else if (!Mpris.musicPlaying && !mousearea.containsMouse && !musicpopuphoverhandler.hovered) {
                musicpopup.musicpopoutopen = false;
            }
        }
    }

    Timer {
        id: musicpopupopendelay

        interval: 400
        repeat: false

        onTriggered: {
            if (Mpris.musicPlaying && mousearea.containsMouse && !musicpopup.musicpopoutopen) {
                musicpopup.musicpopoutopen = true;
            }
        }
    }

    Timer {
        id: musicpopupclosedelay

        interval: 300
        repeat: false

        onTriggered: {
            if (!mousearea.containsMouse && !musicpopup.mouseinsidepopup) {
                musicpopup.musicpopoutopen = false;
            }
        }
    }

    PopupWindow {
        id: musicpopup

        anchor.window: topbar
        anchor {
            edges: Edges.Bottom
            gravity: Edges.Bottom

            rect {
                x: musicplayer.musicrectangle.x + topbar_shape.x + musicplayer.musicrectangle.implicitWidth / 2
                y: topbar_shape.y + topbar_shape.height - 3
            }
        }

        property bool musicpopoutopen
        property bool musicpopoutfullyclosed: musicpopupscale.yScale < 0.5

        visible: musicpopoutopen || musicpopupscale.yScale > 0

        implicitWidth: 316
        implicitHeight: 416

        color: "transparent"

        Rectangle {
            id: musicpopupcontent

            anchors.fill: parent
            anchors {
                leftMargin: 8
                rightMargin: 8
                bottomMargin: 8
            }

            bottomLeftRadius: 16
            bottomRightRadius: 16

            color: Colors.base

            transform: Scale {
                id: musicpopupscale
                origin.x: musicpopupcontent.width / 2
                origin.y: 0
                xScale: 1
                yScale: musicpopup.musicpopoutopen ? 1 : 0

                Behavior on yScale {
                    SpringAnimation {
                        spring: 5
                        damping: 0.4
                    }
                }
            }

            Rectangle {
                implicitWidth: 270
                implicitHeight: 160

                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottomMargin: 9

                radius: 15

                color: Colors.layer1
            }

            Rectangle {
                implicitWidth: 220
                implicitHeight: 220

                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.topMargin: 10

                radius: 15

                color: Colors.layer1
            }

            Musicpopupmediabuttons {}

            Musicpopupextrabuttons {}

            Musicpopuptrackname {}

            Musicpopupartistname {}

            Musicpopuptrackart {}

            Musicpopupprogressbar {}
        }

        HoverHandler {
            id: musicpopuphoverhandler

            onHoveredChanged: {
                if (hovered && musicpopup.musicpopoutfullyclosed == false) {
                    musicpopupclosedelay.stop();
                    musicpopup.musicpopoutopen = true;
                } else {
                    musicpopupclosedelay.start();
                }
            }
        }
    }
}
