import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import "Themes.js" as Themes

KCM.SimpleKCM {
    id: configPage

    property string cfg_theme: "moebooru"
    property alias cfg_use24Hour: use24HourCheck.checked
    property alias cfg_showSeconds: showSecondsCheck.checked
    property alias cfg_showColon: showColonCheck.checked
    property alias cfg_blinkColon: blinkColonCheck.checked
    property alias cfg_spriteSpacing: spacingSpinBox.value
    property alias cfg_spriteHeight: heightSpinBox.value
    property alias cfg_pixelated: pixelatedCheck.checked
    property alias cfg_showBackground: showBackgroundCheck.checked

    readonly property var themeIds: Themes.getIds()
    readonly property string previewExt: Themes.getExt(cfg_theme)

    Kirigami.FormLayout {
        anchors.left: parent.left
        anchors.right: parent.right

        QQC2.ComboBox {
            id: themeCombo
            Kirigami.FormData.label: "Booru theme:"
            model: configPage.themeIds
            currentIndex: Math.max(0, configPage.themeIds.indexOf(configPage.cfg_theme))
            onActivated: function(index) {
                configPage.cfg_theme = configPage.themeIds[index];
            }
        }

        Rectangle {
            Kirigami.FormData.label: "Preview:"
            implicitWidth: Math.max(268, previewRow.implicitWidth + 32)
            implicitHeight: 112
            radius: 6
            color: "#1a1f29"
            border.color: Kirigami.Theme.highlightColor
            border.width: 1
            clip: true

            Row {
                id: previewRow
                anchors.centerIn: parent
                spacing: Math.max(2, spacingSpinBox.value)

                Repeater {
                    model: ["0", "4", ":", "2", "5"]

                    delegate: Item {
                        required property string modelData
                        readonly property bool isColon: modelData === ":"
                        height: 84
                        width: isColon ? 18 : 44

                        AnimatedImage {
                            anchors.fill: parent
                            visible: !isColon
                            source: isColon ? "" : Qt.resolvedUrl("../assets/themes/" + configPage.cfg_theme + "/" + modelData + "." + configPage.previewExt)
                            fillMode: Image.PreserveAspectFit
                            smooth: !pixelatedCheck.checked
                            playing: true
                        }

                        Column {
                            anchors.centerIn: parent
                            visible: isColon
                            spacing: 10

                            Repeater {
                                model: 2
                                Rectangle {
                                    width: 7
                                    height: 7
                                    radius: pixelatedCheck.checked ? 0 : 3.5
                                    color: "#FFFFFF"
                                    border.color: "#111111"
                                    border.width: 1
                                }
                            }
                        }
                    }
                }
            }
        }

        QQC2.CheckBox {
            id: use24HourCheck
            Kirigami.FormData.label: "Time format:"
            text: "Use 24-hour clock"
        }

        QQC2.CheckBox {
            id: showSecondsCheck
            text: "Show seconds"
        }

        QQC2.CheckBox {
            id: showColonCheck
            Kirigami.FormData.label: "Separator:"
            text: "Show colon (:)"
        }

        QQC2.CheckBox {
            id: blinkColonCheck
            enabled: showColonCheck.checked
            text: "Blink colon every second"
        }

        QQC2.SpinBox {
            id: heightSpinBox
            Kirigami.FormData.label: "Max sprite height (px):"
            from: 48
            to: 600
            stepSize: 8
        }

        QQC2.Label {
            text: "Scales down immediately; to grow past the widget box, long-press the widget to resize its frame."
            font: Kirigami.Theme.smallFont
            opacity: 0.72
            wrapMode: Text.WordWrap
            Layout.maximumWidth: 300
        }

        QQC2.SpinBox {
            id: spacingSpinBox
            Kirigami.FormData.label: "Sprite spacing (px):"
            from: 0
            to: 32
        }

        QQC2.CheckBox {
            id: pixelatedCheck
            Kirigami.FormData.label: "Appearance:"
            text: "Crisp pixel art (disable smoothing)"
        }

        QQC2.CheckBox {
            id: showBackgroundCheck
            text: "Show default Plasma widget background"
        }
    }
}
