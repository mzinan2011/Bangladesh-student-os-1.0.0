/* Bangladesh Student OS installation slideshow (Calamares slideshow API 2) */
import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    Timer {
        interval: 12000
        repeat: true
        running: presentation.activatedInCalamares
        onTriggered: presentation.goToNextSlide()
    }

    // ---- Slide 1: welcome ----
    Slide {
        Rectangle { anchors.fill: parent; color: "#04261C" }
        Rectangle { width: 220; height: 220; radius: 110; color: "#F42A41"; opacity: 0.9
                    anchors.horizontalCenter: parent.horizontalCenter; y: 40 }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 290
               text: "Welcome to Bangladesh Student OS 1.0.0"; color: "white"; font.pixelSize: 28; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 340; width: 620
               text: qsTr("Light, fast and made for learning. The rest of the installation is automatic and takes a few minutes.")
               color: "#CFE8DF"; font.pixelSize: 16; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }

    // ---- Slide 2: Bangla typing ----
    Slide {
        Rectangle { anchors.fill: parent; color: "#06352A" }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 60
               text: qsTr("Type Bangla your way"); color: "white"; font.pixelSize: 30; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 130; width: 620
               text: qsTr("Avro Phonetic, Unijoy and classic Bijoy (ANSI, with SutonnyMJ) are ready to use.\n\nSwitch typing language with  Ctrl + Space  or  Super + Space.")
               color: "#CFE8DF"; font.pixelSize: 18; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }

    // ---- Slide 3: tools ----
    Slide {
        Rectangle { anchors.fill: parent; color: "#04261C" }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 60
               text: qsTr("Made for study and creating"); color: "white"; font.pixelSize: 30; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 130; width: 620
               text: qsTr("LibreOffice for documents, GIMP for photo editing, Thonny for learning Python, VLC for video, and Study Mode to block distractions. Everything starts in dark mode.")
               color: "#CFE8DF"; font.pixelSize: 18; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }

    // ---- Slide 4: credit ----
    Slide {
        Rectangle { anchors.fill: parent; color: "#06352A" }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 70
               text: qsTr("Made in Bangladesh"); color: "white"; font.pixelSize: 30; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 140; width: 620
               text: qsTr("Bangladesh Student OS 1.0.0\n\nMade by M.Z. Inan and Claude.\nBuilt on Debian and many free-software projects.")
               color: "#CFE8DF"; font.pixelSize: 18; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }
}
