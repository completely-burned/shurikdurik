# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg-utils

DESCRIPTION="Tixati P2P Client"
HOMEPAGE="https://www.tixati.com"

PKGREL=1

SRC_URI="
	amd64? ( https://download.tixati.com/${P}-${PKGREL}.x86_64.manualinstall.tar.gz )
	x86?   ( https://download.tixati.com/${P}-${PKGREL}.i686.manualinstall.tar.gz )
"

LICENSE=""
SLOT="0"
KEYWORDS="~amd64 ~x86"
RESTRICT="mirror bindist"
IUSE=""

QA_PREBUILT="opt/${PN}/${PN}"

src_unpack() {
	default
	mv "${WORKDIR}"/${P}-${PKGREL}.*.manualinstall \
	   "${WORKDIR}/${P}-${PKGREL}.manualinstall" || die
}

src_install() {
	dodoc *.txt
	doicon ${PN}.png
	domenu ${PN}.desktop

	into /opt/${PN}
	dobin ${PN}
}

pkg_postinst() {
	xdg_desktop_database_update
	xdg_mimeinfo_database_update
	xdg_icon_cache_update
}

pkg_postrm() {
	xdg_desktop_database_update
	xdg_mimeinfo_database_update
	xdg_icon_cache_update
}
