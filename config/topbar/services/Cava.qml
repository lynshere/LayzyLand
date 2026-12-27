pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

//THIS BACKEND IS BASICALLY AI CODE THAT I REWROTE

Singleton {
    id: cava
    property list<int> values: []

    Process {
        command: [
            "sh", "-c",
            "printf '[general]\nbars=20\nframerate=60\n[output]\nmethod=raw\nraw_target=/dev/stdout\ndata_format=ascii\nascii_max_range=100\nbar_delimiter=59\n' | cava -p /dev/stdin"
        ]

        running: true

        stdout: SplitParser {
            onRead: data => {
                let parts = data.trim().split(";").filter(s => s.length > 0);
                cava.values = parts.map(v => parseInt(v, 10) || 0);
            }
        }
    }
}
