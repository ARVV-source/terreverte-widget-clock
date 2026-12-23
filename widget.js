// SPDX-License-Identifier: GPL-3.0-or-later
// Adds the widget to the main desktop. If it is already there, it does not move it.
var d = desktops()[0];
if (d.widgets("terreverte.widget.clock").length > 0) {
    print("already there");
} else {
    d.addWidget("terreverte.widget.clock", 54, 90, 396, 180); // x, y, width, height
    print("added");
}
