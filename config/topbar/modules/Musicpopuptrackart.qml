import QtQuick
import Quickshell.Widgets
import qs.modules
import qs.services
import qs.popups

Rectangle {
    implicitWidth: 220
    implicitHeight: 220

    anchors.top: parent.top
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.topMargin: 10

    radius: 16

    color: Colors.layer1

    ClippingRectangle {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 5

        implicitWidth: 210
        implicitHeight: 210

        radius: 16

        Image {
            anchors.centerIn: parent

            height: 210

            fillMode: Image.PreserveAspectFit

            source: Mpris.activePlayer?.trackArtUrl ?? ""

            clip: true

            Row {
                spacing: 3
                height: 100

                anchors.horizontalCenter: parent.horizontalCenter
                anchors.horizontalCenterOffset: 1
                anchors.bottom: parent.bottom

                Repeater {
                    model: Cava.values

                    Rectangle {
                        required property int modelData

                        width: 7

                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: -4

                        height: Math.max(2, (modelData / 100) * parent.height / 0.5)

                        radius: height / 2

                        color: Colors.layer1

                        Behavior on height {
                            NumberAnimation { duration: 50 }
                        }
                    }
                }
            }
        }
    }
}
