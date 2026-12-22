// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// Big time and date, with no box. Updates once per minute.
// The font size follows the widget size.
// Day and month names follow the system locale.
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.clock as PlasmaClock
import org.kde.plasma.components as PC
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root

    readonly property var systemLocale: Qt.locale()

    Plasmoid.backgroundHints: PlasmaCore.Types.ShadowBackground // no box, shadow on the text
    preferredRepresentation: fullRepresentation

    PlasmaClock.Clock { id: clock; trackSeconds: false }

    fullRepresentation: Item {
        Layout.minimumWidth: Kirigami.Units.gridUnit * 10
        Layout.minimumHeight: Kirigami.Units.gridUnit * 5
        Layout.preferredWidth: Kirigami.Units.gridUnit * 20
        Layout.preferredHeight: Kirigami.Units.gridUnit * 9

        Column {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width

            PC.Label {
                width: parent.width
                height: Math.round(font.pixelSize * 1.05)
                text: root.systemLocale.toString(clock.dateTime, "HH:mm")
                font.pixelSize: Math.max(12, Math.round(Math.min(root.height * 0.62, root.width * 0.34)))
                font.weight: Font.Light
                font.features: { "tnum": 1 }
                verticalAlignment: Text.AlignVCenter
            }
            PC.Label {
                width: parent.width
                text: root.systemLocale.toString(clock.dateTime, i18nc("date format, Qt QDateTime syntax", "dddd, MMMM d"))
                font.pixelSize: Math.max(10, Math.round(root.height * 0.13))
                opacity: 0.85
                elide: Text.ElideRight
                leftPadding: Kirigami.Units.smallSpacing
            }
        }
    }
}
