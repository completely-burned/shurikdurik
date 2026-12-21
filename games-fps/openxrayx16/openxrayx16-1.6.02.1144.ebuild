# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake git-r3

DESCRIPTION="Open-source X-Ray engine used in S.T.A.L.K.E.R. games"
HOMEPAGE="https://github.com/OpenXRay"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86 ~arm ~arm64"
IUSE=""

RESTRICT="mirror strip"

EGIT_REPO_URI="https://github.com/OpenXRay/xray-16.git"
EGIT_BRANCH="dev"
EGIT_SUBMODULES=( '*' )
EGIT_COMMIT="1144-december-2021-rc1"

RDEPEND="
		media-libs/glew
		media-libs/freeimage
		net-libs/liblockfile
		media-libs/openal
		dev-cpp/tbb
		dev-libs/crypto++
		media-libs/libtheora
		media-libs/libogg
		media-libs/libvorbis
		media-libs/libsdl2
		dev-libs/lzo
		media-libs/libjpeg-turbo
		sys-libs/readline
		dev-libs/libpcre2
		dev-libs/libpcre
		app-arch/lzop
		media-libs/libglvnd
"
DEPEND="${RDEPEND}"
BDEPEND="
		dev-vcs/git
		dev-build/cmake
"

S=${WORKDIR}/${PN}-${PV}

CMAKE_BUILD_TYPE=Release
