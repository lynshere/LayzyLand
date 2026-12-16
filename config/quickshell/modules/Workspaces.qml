import QtQuick
import Quickshell.Hyprland
import qs.services

Item {
    id: workspaceitem

    anchors.centerIn: parent
    anchors.horizontalCenterOffset: -50

    Rectangle {
        id: workspacerect

        //I want to rework this part

        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter

        implicitHeight: moduleheight
        implicitWidth: Math.min(workspacerepeater.count * 33 + Math.max(0, workspacerepeater.count - 1) * 5 + 33, 375)
        //the math above was made by AI, I semi understand it, this is just a disclosure, this project is still human made

        radius: implicitHeight / 2

        color: Colors.layer1

        Behavior on implicitWidth {
            NumberAnimation {
                duration: 250
                easing.type: Easing.OutElastic
            }
        }

        Row {
            id: workspacerow

            anchors.left: parent.left
            anchors.leftMargin: 10
            anchors.verticalCenter: parent.verticalCenter

            spacing: 5

            Repeater {
                id: workspacerepeater

                model: Hyprland.workspaces

                Rectangle {
                    required property var modelData

                    implicitWidth: modelData.focused ? 44 : 33
                    implicitHeight: 22
                    radius: implicitHeight / 2

                    scale: workspacemousearea.containsMouse ? 0.95 : 1

                    color: modelData.focused ? Colors.accent : Colors.layer2

                    Behavior on implicitWidth {
                        NumberAnimation {
                            duration: 250
                            easing.type: Easing.OutQuint
                        }
                    }

                    Behavior on scale {
                        SpringAnimation {
                            spring: 3
                            damping: 0.4
                        }
                    }

                    Text {
                        anchors.centerIn: parent

                        text: modelData.name

                        color: modelData.focused | workspacemousearea.containsMouse ? Colors.layer1 : Colors.text

                        Behavior on scale {
                            SpringAnimation {
                                spring: 3
                                damping: 0.4
                            }
                        }

                        font {
                            weight: 800
                            family: "Sono"
                            pointSize: modelData.focused ? 15 : 12

                            Behavior on pointSize {
                                NumberAnimation {
                                    duration: 50
                                    easing.type: Easing.InExpo
                                }
                            }
                        }
                    }

                    MouseArea {
                        id: workspacemousearea

                        anchors.fill: parent

                        onClicked: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${modelData.id} })`)
                    }
                }
            }
        }
    }
}
