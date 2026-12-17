import QtQuick
import qs.services
import qs.statusicons

Rectangle {
    id: statusiconsrectangle

    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    anchors.leftMargin: 200

    radius: height / 2

    implicitHeight: moduleheight
    implicitWidth: (statusiconsrow.children.length * 44) + 8

    color: Colors.layer1

    Row {
        id: statusiconsrow

        spacing: 2
        anchors.fill: parent
        anchors.leftMargin: 4

        Networkicon {}
    }
}
