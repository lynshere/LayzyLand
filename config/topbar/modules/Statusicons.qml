import QtQuick
import qs.services
import qs.statusicons

Rectangle {
    id: statusiconsrectangle

    property var statuspopup

    property string lasthoverd: ""

    property alias hovered: statusiconsmousearea.hovered

    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    anchors.leftMargin: 200

    radius: height / 2

    implicitHeight: moduleheight
    implicitWidth: (statusiconsrow.children.length * 45) + 10

    color: Colors.layer1

    HoverHandler {
        id: statusiconsmousearea

        onHoveredChanged: {
            if (hovered) {
                statuspopup.whilstcloseing()
            }
        }
    }

    Row {
        id: statusiconsrow

        spacing: 4
        anchors.fill: parent
        anchors.leftMargin: 4

        Networkicon {
            id: networkicon
        }

        Outputicon {
            id: outputicon
        }
    }

    //Timer {
    //    interval: 1000
    //    running: true
    //    repeat: true
    //    onTriggered: {
    //        console.log(lasthoverd)
    //    }
    //}
}
