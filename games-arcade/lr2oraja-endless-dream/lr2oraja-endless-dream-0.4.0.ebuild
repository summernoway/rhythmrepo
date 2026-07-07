# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop

DESCRIPTION="A cross platform BMS player. Fork of Beatoraja, compiled with LR2 timing Windows with some extra bells and whistles."
HOMEPAGE="https://github.com/seraxis/lr2oraja-endlessdream"
SRC_URI="
https://mocha-repository.info/download/beatoraja0.8.8-modernchic.zip
https://github.com/seraxis/lr2oraja-endlessdream/releases/download/v${PV}/lr2oraja-0.8.8-endlessdream-linux-${PV}.jar -> lr2oraja-endlessdream.jar
"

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

S="${WORKDIR}"

src_unpack() {
	unpack beatoraja0.8.8-modernchic.zip

	cp "${DISTDIR}"/lr2oraja-endlessdream.jar "${WORKDIR}/beatoraja0.8.8-modernchic/lr2oraja-endlessdream.jar"
}

src_install() {
	dodir /usr/bin
	local instdir="/opt/${PN}"
	insinto "${instdir}"
	doins -r beatoraja0.8.8-modernchic/.

	cat > "${T}/lr2oraja-endless-dream" << EOF
#!/bin/bash

# Set and cd into GAME_DIR
GAME_DIR="/opt/lr2oraja-endless-dream"
cd \$GAME_DIR

# Make (if doesn't exist) and set USER_DIR
USER_DIR="\$HOME/.local/share/lr2oraja-endless-dream"
if [[ ! -d "\$USER_DIR" ]]; then
	mkdir -p "\$USER_DIR"
	cp -r /opt/lr2oraja-endless-dream/. "\$USER_DIR"
fi

cd "\$USER_DIR" || exit 1

# Set _JAVA_OPTIONS variable
export _JAVA_OPTIONS='-Dsun.java2d.opengl=true -Dawt.useSystemAAFontSettings=on -Dswing.aatext=true -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel -Dfile.encoding="UTF-8"'

# Path to JavaFX SDK
JAVAFX_PATH="/usr/lib64/openjfx-11/lib"

# Run the game
java --module-path "\$JAVAFX_PATH" --add-modules javafx.controls,javafx.fxml -Xms1g -Xmx4g -cp \$USER_DIR/lr2oraja-endlessdream.jar:ir/* bms.player.beatoraja.MainLoader
EOF

	dobin "${T}"/lr2oraja-endless-dream
	make_desktop_entry "lr2oraja-endless-dream" "LR2oraja Endless Dream" \
	"applications-games" "Game;ArcadeGame;" \
	"Comment=A cross platform BMS player. Fork of Beatoraja, compiled with LR2 timing Windows with some extra bells and whistles."
}
