import QtQuick
import qs.services
import qs.statusicons

Rectangle {
    id: statusiconsrectangle

    property var statuspopup: null

    property alias networkhovered: networkicon.hovered

    property alias hovered: statusiconsmousearea.containsMouse

    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    anchors.leftMargin: 200

    radius: height / 2

    implicitHeight: moduleheight
    implicitWidth: (statusiconsrow.children.length * 44) + 8

    color: Colors.layer1

    MouseArea {
        id: statusiconsmousearea

        anchors.fill: parent

        hoverEnabled: true

        onContainsMouseChanged: {
            if (containsMouse) {
                statuspopup.whilstcloseing()
            }
        }
    }

    Row {
        id: statusiconsrow

        spacing: 2
        anchors.fill: parent
        anchors.leftMargin: 4

        Networkicon {
            id: networkicon

            statuspopup: statusiconsrectangle.statuspopup
        }
    }
}
