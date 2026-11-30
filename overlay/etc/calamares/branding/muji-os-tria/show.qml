import QtQuick 2.0
import calamares.slideshow 1.0
Presentation {
  Slide {
    Rectangle { anchors.fill: parent; color: "#f8fbff" }
    Image { anchors.centerIn: parent; width: parent.width*0.72; height: parent.height*0.5; source: "wallpaper.png"; fillMode: Image.PreserveAspectFit }
    Text { anchors.bottom: parent.bottom; anchors.bottomMargin: 22; anchors.horizontalCenter: parent.horizontalCenter; text: "Muji OS Tria · by MJN Systems"; color: "#102b68"; font.pixelSize: 22 }
  }
  Slide {
    Rectangle { anchors.fill: parent; color: "#f8fbff" }
    Text { anchors.centerIn: parent; width: parent.width*0.75; text: "A clean desktop built around clarity, everyday tools and a calm workspace."; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter; color: "#102b68"; font.pixelSize: 25 }
  }
}
