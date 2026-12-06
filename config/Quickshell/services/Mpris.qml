pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Services.Mpris

Singleton {
    property bool musicPlaying: Mpris.players.values.some(player => player.isPlaying)
    property var activePlayer: Mpris.players.values.find(player => player.isPlaying) ?? Mpris.players.values[0] ?? null
}
