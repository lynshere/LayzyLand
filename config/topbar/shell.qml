import Quickshell
import QtQuick
import QtQuick.Window
import qs.modules
import qs.services
import qs.popups
import qs.test

PanelWindow {

    id: topbar

    property int moduleheight: 28

    anchors {
        top: true
        left: true
        right: true
    }

    margins.top: 20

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

            musicpopup: musicpopup
        }

        Statusicons {
            id: statusicons

            statuspopup: statuspopup
        }
    }

    Musicpopup {
        id: musicpopup

        musicplayer: musicplayer
        topbar_shape: topbar_shape
        topbar: topbar
    }

    Statuspopup {
        id: statuspopup

        statusicons: statusicons
        topbar_shape: topbar_shape
        topbar: topbar
    }
}
