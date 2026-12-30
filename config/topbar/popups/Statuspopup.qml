import Quickshell
import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups

Item {
    required property var statusicons
    required property var topbar_shape
    required property var topbar

    width: 0
    height: 0

    function whilstcloseing() {
        if (!statuspopup.statuspopupfullycolsed) {
            statuspopup.statuspopupopen = true;
        }
    }

    Timer {
        id: statuspopupopendelay

        interval: 300
        repeat: false

        running: statusicons.hovered && statuspopup.statuspopupfullycolsed == true

        onTriggered: {
            statuspopup.statuspopupopen = true;
            statuspopupwindow.isvisible = true;
        }
    }

    Timer {
        id: statuspopupclosedelay

        interval: 300
        repeat: false

        running: !statusicons.hovered && !statuspopupmousearea.hovered

        onTriggered: statuspopup.statuspopupopen = false
    }

    Timer {
        id: statuspopupvisibletimer

        interval: 10
        repeat: false

        running: statuspopup.statuspopupfullycolsed

        onTriggered: statuspopupwindow.isvisible = false
    }

    PopupWindow {
        id: statuspopupwindow

        property bool isvisible

        anchor.window: topbar
        anchor {
            edges: Edges.Bottom
            gravity: Edges.Bottom

            rect {
                x: statusicons.x + topbar_shape.x + statusicons.implicitWidth / 2
                y: topbar_shape.y + topbar_shape.height - 3
            }
        }

        implicitWidth: 366
        implicitHeight: 136

        color: "transparent"

        visible: isvisible

        MouseArea {
            id: statuspopupwindowmousearea

            anchors.fill: parent

            hoverEnabled: true

            onContainsMouseChanged: {
                if (containsMouse) {
                    whilstcloseing();
                }
            }
        }

        Rectangle {
            id: statuspopup

            anchors.horizontalCenter: parent.horizontalCenter

            property bool statuspopupopen
            property bool statuspopupfullycolsed: height < 0.1

            width: 350
            height: statuspopupopen ? 120 : 0

            bottomLeftRadius: 20
            bottomRightRadius: 20

            color: Colors.base

            Behavior on height {
                SpringAnimation {
                    spring: 4
                    damping: 0.35
                }
            }

            HoverHandler {
                id: statuspopupmousearea
            }

            clip: true

            Rectangle {
                anchors.left: parent.left
                anchors.top: parent.top

                anchors.leftMargin: 10
                anchors.topMargin: 10

                width: 213
                height: 100

                color: Colors.layer1

                radius: 15

                Statuspopupcolumn {}
            }

            Rectangle {
                anchors.right: parent.right
                anchors.top: parent.top

                anchors.rightMargin: 10
                anchors.topMargin: 10

                width: 100
                height: 100

                color: Colors.layer1

                radius: 15

                Statuspopupinfo {}
            }
        }
    }
}
