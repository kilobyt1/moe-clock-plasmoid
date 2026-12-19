import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import "Themes.js" as Themes

PlasmoidItem {
    id: root

    readonly property string themeId: Plasmoid.configuration.theme || "moebooru"
    readonly property string themeExt: Themes.getExt(themeId)
    readonly property bool themeHasColon: Themes.hasColon(themeId)
    readonly property bool use24Hour: Plasmoid.configuration.use24Hour
    readonly property bool showSeconds: Plasmoid.configuration.showSeconds
    readonly property bool showColon: Plasmoid.configuration.showColon
    readonly property bool blinkColon: Plasmoid.configuration.blinkColon
    readonly property int spriteSpacing: Plasmoid.configuration.spriteSpacing
    readonly property int spriteHeight: Plasmoid.configuration.spriteHeight || 180
    readonly property bool pixelated: Plasmoid.configuration.pixelated
    readonly property bool showBackground: Plasmoid.configuration.showBackground

    readonly property int slotCount: Math.max(1, timeTokens.length)
    readonly property int estimatedUnitWidth: Math.round(spriteHeight * 0.52)
    readonly property int estimatedColonWidth: Math.round(spriteHeight * 0.28)
    readonly property int estimatedContentWidth: {
        var w = 0;
        for (var i = 0; i < timeTokens.length; i++) {
            w += (timeTokens[i] === ":") ? estimatedColonWidth : estimatedUnitWidth;
        }
        if (timeTokens.length > 1) {
            w += spriteSpacing * (timeTokens.length - 1);
        }
        return Math.max(240, w + 16);
    }

    implicitWidth: estimatedContentWidth
    implicitHeight: Math.max(120, spriteHeight + 16)
    Layout.minimumWidth: 160
    Layout.minimumHeight: 64
    Layout.preferredWidth: estimatedContentWidth
    Layout.preferredHeight: Math.max(120, spriteHeight + 16)

    property date currentTime: new Date()
    property bool colonVisible: true
    property var timeTokens: []

    Plasmoid.backgroundHints: showBackground
        ? PlasmaCore.Types.DefaultBackground
        : PlasmaCore.Types.NoBackground

    preferredRepresentation: fullRepresentation

    toolTipMainText: Qt.formatTime(currentTime, use24Hour ? "HH:mm:ss" : "hh:mm:ss AP")
    toolTipSubText: Qt.formatDate(currentTime, Qt.DefaultLocaleLongDate)

    function pad2(n) {
        return n < 10 ? "0" + n : "" + n;
    }

    function updateClock() {
        var now = new Date();
        currentTime = now;
        colonVisible = !blinkColon || (now.getSeconds() % 2 === 0);

        var h = now.getHours();
        if (!use24Hour) {
            h = h % 12;
            if (h === 0) {
                h = 12;
            }
        }
        var m = now.getMinutes();
        var s = now.getSeconds();

        var tokens = [
            pad2(h)[0],
            pad2(h)[1]
        ];

        if (showColon) {
            tokens.push(":");
        }

        tokens.push(pad2(m)[0], pad2(m)[1]);

        if (showSeconds) {
            if (showColon) {
                tokens.push(":");
            }
            tokens.push(pad2(s)[0], pad2(s)[1]);
        }

        timeTokens = tokens;
    }

    function spriteUrl(ch) {
        if (ch === ":") {
            return Qt.resolvedUrl("../assets/themes/" + themeId + "/colon." + themeExt);
        }
        return Qt.resolvedUrl("../assets/themes/" + themeId + "/" + ch + "." + themeExt);
    }

    onUse24HourChanged: updateClock()
    onShowSecondsChanged: updateClock()
    onShowColonChanged: updateClock()
    onBlinkColonChanged: updateClock()

    Component.onCompleted: updateClock()

    Timer {
        id: clockTimer
        interval: 250
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.updateClock()
    }

    fullRepresentation: Item {
        id: clockContainer

        implicitWidth: root.estimatedContentWidth
        implicitHeight: Math.max(120, root.spriteHeight + 16)
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.minimumWidth: 160
        Layout.minimumHeight: 64
        Layout.preferredWidth: root.estimatedContentWidth
        Layout.preferredHeight: Math.max(120, root.spriteHeight + 16)

        readonly property bool inPanel: Plasmoid.formFactor === PlasmaCore.Types.Horizontal || Plasmoid.formFactor === PlasmaCore.Types.Vertical
        readonly property int slotCount: Math.max(1, root.timeTokens.length)
        readonly property real availableHeight: inPanel
            ? Math.max(20, height - 4)
            : Math.max(32, Math.min(height - 8, root.spriteHeight))
        readonly property real availableWidth: Math.max(32, width - 8)
        readonly property real maxSlotWidth: Math.max(16, (availableWidth - root.spriteSpacing * (slotCount - 1)) / slotCount)

        Row {
            id: spriteRow
            anchors.centerIn: parent
            spacing: root.spriteSpacing

            Repeater {
                model: root.timeTokens

                delegate: Item {
                    id: slot
                    required property string modelData
                    readonly property bool isColon: modelData === ":"

                    height: clockContainer.availableHeight
                    width: isColon
                        ? (root.themeHasColon
                            ? Math.min(clockContainer.maxSlotWidth, colonImage.implicitWidth > 0 ? colonImage.implicitWidth * (height / Math.max(1, colonImage.implicitHeight)) : height * 0.45)
                            : Math.max(10, Math.min(clockContainer.maxSlotWidth, height * 0.28)))
                        : Math.min(clockContainer.maxSlotWidth, digitImage.implicitWidth > 0 ? digitImage.implicitWidth * (height / Math.max(1, digitImage.implicitHeight)) : height * 0.5)

                    AnimatedImage {
                        id: digitImage
                        anchors.fill: parent
                        visible: !slot.isColon
                        source: slot.isColon ? "" : root.spriteUrl(slot.modelData)
                        fillMode: Image.PreserveAspectFit
                        smooth: !root.pixelated
                        cache: true
                        playing: true
                    }

                    AnimatedImage {
                        id: colonImage
                        anchors.fill: parent
                        visible: slot.isColon && root.themeHasColon
                        source: (slot.isColon && root.themeHasColon) ? root.spriteUrl(":") : ""
                        fillMode: Image.PreserveAspectFit
                        smooth: !root.pixelated
                        opacity: root.colonVisible ? 1.0 : 0.25
                        cache: true
                        playing: true

                        Behavior on opacity {
                            NumberAnimation { duration: 120 }
                        }
                    }

                    Column {
                        anchors.centerIn: parent
                        visible: slot.isColon && !root.themeHasColon
                        spacing: Math.max(4, Math.round(slot.height * 0.14))
                        opacity: root.colonVisible ? 1.0 : 0.2
                        scale: 1.0

                        Behavior on opacity {
                            NumberAnimation { duration: 120 }
                        }

                        Repeater {
                            model: 2
                            Rectangle {
                                readonly property int dotSize: Math.max(5, Math.round(Math.min(slot.width * 0.6, slot.height * 0.11)))
                                width: dotSize
                                height: dotSize
                                radius: root.pixelated ? 0 : dotSize / 2
                                color: "#FFFFFF"
                                border.color: "#111111"
                                border.width: Math.max(1, Math.round(dotSize * 0.18))
                            }
                        }
                    }
                }
            }
        }
    }
}
