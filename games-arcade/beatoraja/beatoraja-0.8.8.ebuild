# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop

DESCRIPTION="A cross platform BMS player."
HOMEPAGE="https://github.com/exch-bms2/beatoraja"
SRC_URI="https://mocha-repository.info/download/beatoraja0.8.8-modernchic.zip"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
|| (
	dev-java/openjdk
	dev-java/openjdk-bin
	)
dev-java/openjfx
x11-apps/xrandr
"
RDEPEND="${DEPEND}"
BDEPEND=""
IDEPEND="
app-arch/7zip
"

IUSE=""

S="${WORKDIR}/beatoraja${PV}-modernchic"

src_unpack() {
	unpack beatoraja${PV}-modernchic.zip
}

src_install() {
	dodir /usr/bin
	local instdir="/opt/${PN}"
	insinto "${instdir}"
	doins -r *

	cat > "${T}/beatoraja" << EOF
#!/bin/bash

# Set and cd into GAME_DIR 
GAME_DIR="/opt/beatoraja"
cd \$GAME_DIR

# Make (if doesn't exist) and set USER_DIR
USER_DIR="\$HOME/.local/share/beatoraja"
if [[ ! -d "\$USER_DIR" ]]; then
	mkdir -p "\$USER_DIR"
	cp -r /opt/beatoraja/. "\$USER_DIR"
fi

cd "\$USER_DIR" || exit 1

# Set _JAVA_OPTIONS variable
export _JAVA_OPTIONS='-Dsun.java2d.opengl=true -Dawt.useSystemAAFontSettings=on -Dswing.aatext=true -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel -Dfile.encoding="UTF-8"'

# Path to JavaFX SDK
JAVAFX_PATH="/usr/lib64/openjfx-11/lib"

# Run the game
java --module-path "\$JAVAFX_PATH" --add-modules javafx.controls,javafx.fxml -Xms1g -Xmx4g -cp \$USER_DIR/beatoraja.jar:ir/* bms.player.beatoraja.MainLoader
EOF
	
	dobin "${T}"/beatoraja
	make_desktop_entry "beatoraja" "beatoraja" "applications-games" "Game;ArcadeGame;" "Comment= A cross platform BMS player."
}
