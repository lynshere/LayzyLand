import Quickshell
import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups
import qs.tests

PanelWindow {
    id: topbar

    property int moduleheight: 28

    anchors {
        top: true
        left: true
        right: true
    }

    margins {
        top: 20
    }

    implicitHeight: 34
    color: "transparent"

    Rectangle {
        id: topbar_shape

        implicitWidth: screen.width - 40
        implicitHeight: topbar.implicitHeight
        radius: implicitHeight / 2

        anchors.centerIn: parent

        color: Colors.base

        Clock {}

        Workspaces {}

        Musicplayer {
            id: musicplayer
        }

        Statusicons {}

        Musicpopupmousearea {
            id: musicpopupmousearea

            musicpopup: musicpopup
            musicplayer: musicplayer
        }

        //network
    }

    //popups

    //music popup

    Musicpopup{
        id: musicpopup

        musicplayer: musicplayer
        topbar_shape: topbar_shape
        topbar: topbar
        mousearea: musicpopupmousearea
    }

    //network

    Timer {
        id: networkpopupopendelay

        interval: 400
        repeat: false

        onTriggered: {
            if (networkpopupmous.containsMouse && !networkpopup.networkpopoutopen) {
                networkpopup.networkpopoutopen = true;
            }
        }
    }

    Timer {
        id: networkpopupclosedelay

        interval: 300
        repeat: false

        onTriggered: {
            if (!networkpopupmous.containsMouse) {
                networkpopup.networkpopoutopen = false;
            }
        }
    }

    PopupWindow {
        id: networkpopup

        anchor.window: topbar
        anchor {
            edges: Edges.Bottom
            gravity: Edges.Bottom

            rect {
                x: networkicon.x + topbar_shape.x + networkicon.width / 2
                y: topbar_shape.y + topbar_shape.height - 1
            }
        }

        property bool networkpopoutopen
        property bool networkpopoutfullyclosed: networkpopupscale.yScale < 0.05

        visible: networkpopoutopen || networkpopupscale.yScale > 0.000000000001

        implicitWidth: 316
        implicitHeight: 416

        color: "transparent"

        Rectangle {
            id: networkpopupcontent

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
                id: networkpopupscale
                origin.x: networkpopupcontent.width / 2
                origin.y: 0
                xScale: 1
                yScale: networkpopup.networkpopoutopen ? 1 : 0

                Behavior on yScale {
                    SpringAnimation {
                        spring: 5
                        damping: 0.4
                    }
                }
            }

            HoverHandler {
                onHoveredChanged: {
                    if (hovered && networkpopup.networkpopoutfullyclosed == false) {
                        networkpopupclosedelay.stop();
                        networkpopup.networkpopoutopen = true;
                    } else {
                        networkpopupclosedelay.start();
                    }
                }
            }
        }
    }
}
