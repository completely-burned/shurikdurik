# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1 git-r3

EGIT_REPO_URI="https://github.com/alliedmodders/ambuild.git"

DESCRIPTION="AlliedModders C++ build system"
HOMEPAGE="https://wiki.alliedmods.net/AMBuild"
LICENSE="MIT"
SLOT="0"
KEYWORDS=""
PROPERTIES="live"
IUSE=""

RDEPEND=""
BDEPEND=""
