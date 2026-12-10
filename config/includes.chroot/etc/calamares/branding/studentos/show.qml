/* Student OS installation slideshow (Calamares slideshow API 2) */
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
               text: "Welcome to Student OS 1.0"; color: "white"; font.pixelSize: 30; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 340; width: 620
               text: qsTr("Light, fast and made for learning. The rest of the installation is automatic and takes a few minutes.")
               color: "#CFE8DF"; font.pixelSize: 16; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }

    // ---- Slide 2: games ----
    Slide {
        Rectangle { anchors.fill: parent; color: "#06352A" }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 60
               text: qsTr("Bored? Play a game!"); color: "white"; font.pixelSize: 30; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 130; width: 620
               text: qsTr("Use the small \"Mini-Games\" window on the right side of your screen:\n\n2048  -  Minesweeper  -  Solitaire  -  Block puzzle\n\nThey work offline and do not slow the installation down.")
               color: "#CFE8DF"; font.pixelSize: 18; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }

    // ---- Slide 3: Bangla typing ----
    Slide {
        Rectangle { anchors.fill: parent; color: "#04261C" }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 60
               text: qsTr("Type Bangla your way"); color: "white"; font.pixelSize: 30; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 130; width: 620
               text: qsTr("Avro Phonetic, Unijoy and classic Bijoy (ANSI, with SutonnyMJ) are ready to use.\n\nSwitch typing language with  Ctrl + Space  or  Super + Space.")
               color: "#CFE8DF"; font.pixelSize: 18; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }

    // ---- Slide 4: study mode ----
    Slide {
        Rectangle { anchors.fill: parent; color: "#06352A" }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 60
               text: qsTr("Need to focus?"); color: "white"; font.pixelSize: 30; font.bold: true }
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 130; width: 620
               text: qsTr("Open \"Study Mode\" from the desktop or the menu. It blocks Facebook, Instagram, TikTok, X and Reddit until you switch it off.")
               color: "#CFE8DF"; font.pixelSize: 18; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
    }
}
