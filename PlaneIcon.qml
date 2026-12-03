import QtQuick
import Qt5Compat.GraphicalEffects

// The Cessna is the stock glyph in icon.svg (512 viewBox). Drawn as an image
// and tinted, because a Shape scaled down from 512px measures as empty ink
// in the bar's icon slot and disappears.
Item {
  id: root
  property color foreground: "#d4b15a"
  property real size: 16
  implicitWidth: size
  implicitHeight: size
  width: size
  height: size

  Image {
    id: glyph
    anchors.fill: parent
    source: Qt.resolvedUrl("icon.svg")
    sourceSize: Qt.size(Math.max(1, Math.round(root.size * 2)), Math.max(1, Math.round(root.size * 2)))
    smooth: true
    visible: false
  }

  ColorOverlay {
    anchors.fill: parent
    source: glyph
    color: root.foreground
  }
}
