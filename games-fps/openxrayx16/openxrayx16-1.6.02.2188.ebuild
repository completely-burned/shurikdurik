# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake git-r3 flag-o-matic

DESCRIPTION="Open-source X-Ray engine used in S.T.A.L.K.E.R. games"
HOMEPAGE="https://github.com/OpenXRay"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86 ~arm ~arm64"
IUSE="lto"

RESTRICT="mirror strip"

EGIT_REPO_URI="https://github.com/OpenXRay/xray-16.git"
EGIT_BRANCH="dev"
EGIT_SUBMODULES=( '*' )
EGIT_COMMIT="2188-november-2023-rc1"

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
		dev-libs/mimalloc
		media-libs/libglvnd
"
DEPEND="${RDEPEND}"
BDEPEND="
		dev-vcs/git
		dev-build/cmake
		dev-build/ninja
"

S=${WORKDIR}/${PN}-${PV}

CMAKE_BUILD_TYPE=Release
#CMAKE_BUILD_TYPE=ReleaseMasterGold

src_prepare() {
	# Заглушки xrNetServer тянут свои заголовки (а через них xrMemory.h)
	# раньше stdafx.h, где определяется XRCORE_API
	for f in "${S}"/src/xrNetServer/empty/*.cpp; do
		sed -i '1i #include "stdafx.h"' "${f}" || die
	done

	cmake_src_prepare
}

src_configure() {
	# use флаг
	filter-lto

	# cmake.eclass затирает CMAKE_*_FLAGS*
	append-cflags -DNDEBUG
	append-cxxflags -DNDEBUG

	# Заглушки xrNetServer тянут xr_types.h без Platform.hpp - даём платформу явно
	append-cxxflags -DXR_PLATFORM_LINUX -DXR_PLATFORM_POSIX

	local mycmakeargs=(
		# Движок линкует через ld.gold, которого в binutils >= 2.44 нет
		-DXRAY_LINKER=lld

		# Без unity сборки не тестируются в апстриме
		-DCMAKE_UNITY_BUILD=ON

		-DUSE_LTO=$(usex lto ON OFF)
		#-DMASTER_GOLD=$(usex master-gold ON OFF)
		#-DUSE_ADDRESS_SANITIZER=$(usex asan ON OFF)
	)
	cmake_src_configure
}
