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
    implicitWidth: 200

    color: Colors.layer1

    Row {
        id: statusiconsrow

        spacing: 20
        anchors.fill: parent
        anchors.leftMargin: 10

        Networkicon {}
    }
}
