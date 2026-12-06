import Quickshell
import QtQuick
import QtQuick.Window
import Quickshell.Widgets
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
            } else if (!Mpris.musicPlaying && !mousearea.containsMouse && !musicpopup.mouseinsidepopup.hoverd) {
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
                y: topbar_shape.y + topbar_shape.height - 1
            }
        }

        property bool musicpopoutopen
        property bool musicpopoutfullyclosed: musicpopupscale.yScale < 0.05

        visible: musicpopoutopen || musicpopupscale.yScale > 0.000000000001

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

            Musicpopupmediabuttons {}

            Musicpopupextrabuttons {}

            Musicpopuptrackname {}

            Musicpopupartistname {}

            ClippingRectangle {
                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.topMargin: 10

                width: 210
                height: 210

                radius: 16

                Image {
                    anchors.centerIn: parent

                    height: 210

                    fillMode: Image.PreserveAspectFit

                    source: Mpris.activePlayer.trackArtUrl
                }
            }

            Canvas {
                id: musicpopupseekbar

                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottomMargin: 90

                width: 250
                height: 50

                property real progress: Mpris.activePlayer.position / Mpris.activePlayer.length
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
