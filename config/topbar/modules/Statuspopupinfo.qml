import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Controls
import QtQuick.Shapes
import qs.services

Item {

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    Text {
        anchors.verticalCenter: parent.top
        anchors.horizontalCenter: parent.left

        anchors.horizontalCenterOffset: 286
        anchors.verticalCenterOffset: 40

        text: {
            if (Pipewire.defaultAudioSink?.properties["device.form-factor"] === "headphone" || Pipewire.defaultAudioSink?.properties["device.form-factor"] === "headset")
                return "headphones";
            else if (Pipewire.defaultAudioSink.properties["device.form-factor"] === "speaker")
                return "speaker";
            else
                return "media_output";
        }

        font.family: "Material Symbols Rounded"
        font.pixelSize: 50
        font.variableAxes: {
            "FILL": 1
        }
        renderType: Text.CurveRendering

        color: Colors.text
    }

    Text {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.left

        anchors.horizontalCenterOffset: 286
        anchors.topMargin: 80

        text: Pipewire.defaultAudioSink?.nickname.length > 10 ? Pipewire.defaultAudioSink?.nickname.substring(0, 8) + "..." : Pipewire.defaultAudioSink?.nickname

        font.weight: 800
        font.family: "Sono"
        font.pointSize: 13

        color: Colors.text
    }

    Dial {
        id: volumesliderdial

        anchors.verticalCenter: parent.top
        anchors.horizontalCenter: parent.left

        anchors.horizontalCenterOffset: 286
        anchors.verticalCenterOffset: 42

        width: 80
        height: 80

        startAngle: -160
        endAngle: 160

        snapMode: Dial.SnapOnRelease
        stepSize: 0.1

        from: 0
        to: 1

        value: Pipewire.defaultAudioSink.audio.volume ?? 0

        onMoved: Pipewire.defaultAudioSink.audio.volume = value;

        background: Shape {
            id: volumeslidershape

            anchors.fill: parent

            preferredRendererType: Shape.CurveRenderer

            ShapePath {
                id: volumeslidershapepath

                fillColor: "transparent"
                strokeColor: Colors.layer1
                capStyle: ShapePath.RoundCap
                strokeWidth: 10

                PathAngleArc {
                    centerX: volumeslidershape.width / 2
                    centerY: volumeslidershape.width / 2
                    radiusX: Math.min(volumeslidershape.width, volumeslidershape.height) / 2 - volumeslidershapepath.strokeWidth
                    radiusY: Math.min(volumeslidershape.width, volumeslidershape.height) / 2 - volumeslidershapepath.strokeWidth
                    startAngle: volumesliderdial.startAngle - 90 // Offset by -90 so 0 deg is at the top (12 o'clock)
                    sweepAngle: volumesliderdial.endAngle - volumesliderdial.startAngle
                }
            }

            ShapePath {
                fillColor: "transparent"
                strokeColor: Colors.accent
                strokeWidth: volumeslidershapepath.strokeWidth
                capStyle: ShapePath.RoundCap

                PathAngleArc {
                    centerX: volumeslidershape.width / 2
                    centerY: volumeslidershape.height / 2
                    radiusX: Math.min(volumeslidershape.width, volumeslidershape.height) / 2 - volumeslidershapepath.strokeWidth
                    radiusY: Math.min(volumeslidershape.width, volumeslidershape.height) / 2 - volumeslidershapepath.strokeWidth
                    startAngle: volumesliderdial.startAngle - 90
                    sweepAngle: (volumesliderdial.endAngle - volumesliderdial.startAngle) * volumesliderdial.position
                }
            }
        }

        handle: Rectangle {
            id: volumesliderhandle

            width: 10
            height: 10
            radius: width / 2
            color: Colors.layer2

            x: volumesliderdial.width / 2 + (Math.min(volumesliderdial.width, volumesliderdial.height) / 2 - volumeslidershapepath.strokeWidth) * Math.cos((volumesliderdial.angle - 90) * (Math.PI / 180)) - width / 2
            y: volumesliderdial.height / 2 + (Math.min(volumesliderdial.width, volumesliderdial.height) / 2 - volumeslidershapepath.strokeWidth) * Math.sin((volumesliderdial.angle - 90) * (Math.PI / 180)) - height / 2
        }
    }
}
