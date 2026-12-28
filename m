Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60105606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 04:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IjUbrc5P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C71B10E374;
	Mon, 28 Dec 2026 04:58:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B279C10E374
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 04:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798433879; x=1829969879;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=mI7X2R6/2iA6n6sci+JltLFPtBDiSNUaeByomxvRjCE=;
 b=IjUbrc5P2AgrWa9yrwMBYsJpxcvA8r1M0p/w4Fa8kaZi0ofjqqOz4TK5
 hHxBG2ZqZ+DZwT5d+QyaW820NtbrMKN0xX1n3cAn322y3lRsmMQExza51
 Kp7xpNNcJ2sbDkw0Oz1k+lTM5SPkgpNcfhuOc9iyUsCCLrxa303rsST0V
 +GeZwrlar5tSw9hQAd0rRnHzhOdUd4dfcB49CnH8MWbUcEFeC+dtigdpL
 /cTHUfhrQPSg/qhX6KCz98iZffsVswnwpL7VijtVJstfuHjhVQRXsxe9R
 4sOY1pEllsM1HvwpRIqAUSOcooI63TsjkLviOALnjwHrgLIIzKwT2KUSU g==;
X-CSE-ConnectionGUID: adMak0vCRZisS5JTgcxdkA==
X-CSE-MsgGUID: y5STFg9KR+eICQyTdOhFjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="6976548"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="6976548"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 27 Dec 2026 20:57:49 -0800
X-CSE-ConnectionGUID: aHE9+h6iTkanTlTW47J6jg==
X-CSE-MsgGUID: y2g6+A/UQaOY23ed7syFFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20232856"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by orviesa002.jf.intel.com with ESMTP; 27 Dec 2026 20:57:48 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xi2np-00000000ELO-0x9G;
 Mon, 28 Dec 2026 04:57:45 +0000
Date: Mon, 28 Dec 2026 12:57:43 +0800
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Hellstr=C3=B6m"?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next-fixes] BUILD SUCCESS
 f0ad060d268cc7d3df10baea4a0ea6d2241e7a15
Message-ID: <20261228125743.DrS8NM5f-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next-fixes
branch HEAD: f0ad060d268cc7d3df10baea4a0ea6d2241e7a15  drm/xe/guc_pc: Clamp the minimum frequency to RP0

elapsed time: 8303m

configs tested: 119
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261222    gcc-10.5.0
alpha        randconfig-2001-20261222    gcc-8.5.0
alpha        randconfig-2200-20261222    gcc-12.5.0 smatch
alpha       randconfig-r2306-20261224    gcc-10.5.0 sparse
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2200-20261222    gcc-16.2.0 smatch
arc         randconfig-r2311-20261222    gcc-10.5.0 sparse
arm                       allnoconfig    clang-21
arm                         defconfig    clang-20
arm          randconfig-2200-20261222    gcc-10.5.0 smatch
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2200-20261222    gcc-8.5.0  smatch
arm64       randconfig-r2302-20261222    gcc-15.3.0 sparse
arm64       randconfig-r2304-20261222    clang-18   sparse
arm64       randconfig-r2306-20261222    clang-17   sparse
arm64       randconfig-r2309-20261224    gcc-15.3.0 sparse
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2200-20261222    gcc-12.5.0 smatch
hexagon                   allnoconfig    clang-19
hexagon                     defconfig    clang-22
hexagon      randconfig-2002-20261222    clang-22
hexagon      randconfig-2003-20261222    clang-24
hexagon      randconfig-2200-20261222    clang-17   smatch
hexagon     randconfig-r2308-20261222    clang-17   sparse
i386                      allnoconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-2006-20261222    clang-23
i386         randconfig-2007-20261222    clang-23
i386         randconfig-2008-20261222    gcc-14
i386         randconfig-2009-20261222    clang-23
i386         randconfig-2010-20261222    gcc-14
i386         randconfig-2011-20261222    clang-23
i386         randconfig-2012-20261222    clang-23
i386         randconfig-2200-20261222    clang-23   smatch
loongarch                 allnoconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2002-20261222    clang-20
loongarch    randconfig-2003-20261222    gcc-16.2.0
loongarch    randconfig-2200-20261222    gcc-16.2.0 smatch
loongarch   randconfig-r2109-20261222    clang-24   cocci
loongarch   randconfig-r2306-20261222    gcc-13.5.0 sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261222    gcc-11.5.0
m68k         randconfig-2001-20261222    gcc-8.5.0
m68k         randconfig-2200-20261222    gcc-13.5.0 smatch
m68k        randconfig-r2303-20261222    gcc-8.5.0  sparse
m68k        randconfig-r2310-20261222    gcc-8.5.0  sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze  randconfig-r2301-20261222    gcc-14.4.0 sparse
mips                      allnoconfig    gcc-16.2.0
mips        randconfig-r2300-20261222    clang-17   sparse
mips        randconfig-r2308-20261224    clang-24   sparse
nios2                    allmodconfig    gcc-11.5.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2002-20261222    gcc-10.5.0
nios2        randconfig-2003-20261222    gcc-8.5.0
nios2        randconfig-2200-20261222    gcc-11.5.0 smatch
nios2       randconfig-r2106-20261222    gcc-8.5.0  cocci
openrisc                 allmodconfig    gcc-16.2.0
openrisc    randconfig-r2307-20261222    gcc-13.5.0 sparse
openrisc    randconfig-r2311-20261224    gcc-12.5.0 sparse
parisc       randconfig-2002-20261222    gcc-8.5.0
parisc       randconfig-2003-20261222    gcc-8.5.0
parisc      randconfig-r2309-20261222    gcc-11.5.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261222    gcc-11.5.0
powerpc      randconfig-2001-20261222    gcc-9.5.0
powerpc      randconfig-2002-20261222    gcc-11.5.0
powerpc      randconfig-2003-20261222    gcc-13.5.0
powerpc      randconfig-2004-20261222    gcc-8.5.0
powerpc     randconfig-r2107-20261222    clang-24   cocci
powerpc64    randconfig-2000-20261222    gcc-8.5.0
powerpc64    randconfig-2001-20261222    gcc-8.5.0
powerpc64    randconfig-2002-20261222    gcc-10.5.0
powerpc64    randconfig-2003-20261222    gcc-8.5.0
powerpc64    randconfig-2004-20261222    gcc-10.5.0
powerpc64    randconfig-2200-20261222    clang-24   smatch
powerpc64   randconfig-r2108-20261222    clang-24   cocci
powerpc64   randconfig-r2310-20261224    clang-19   sparse
riscv        randconfig-2006-20261222    clang-22
riscv        randconfig-2007-20261222    gcc-13.5.0
riscv       randconfig-r2109-20261222    gcc-11.5.0 cocci
riscv       randconfig-r2307-20261224    gcc-11.5.0 sparse
s390         randconfig-2006-20261222    gcc-11.5.0
s390         randconfig-2007-20261222    clang-17
s390         randconfig-2200-20261222    clang-24   smatch
s390        randconfig-r2110-20261222    gcc-12.5.0 cocci
s390        randconfig-r2111-20261222    gcc-10.5.0 cocci
sh           randconfig-2000-20261222    gcc-10.5.0
sh           randconfig-2001-20261222    gcc-16.2.0
sh           randconfig-2002-20261222    gcc-14.4.0
sh           randconfig-2003-20261222    gcc-16.2.0
sh           randconfig-2004-20261222    gcc-16.2.0
sh           randconfig-2005-20261222    gcc-16.2.0
sh           randconfig-2006-20261222    gcc-10.5.0
sh           randconfig-2007-20261222    gcc-12.5.0
sh          randconfig-r2110-20261222    gcc-9.5.0  cocci
sh          randconfig-r2307-20261222    gcc-10.5.0 sparse
sparc       randconfig-r2107-20261222    gcc-12.5.0 cocci
sparc       randconfig-r2308-20261222    gcc-16.2.0 sparse
sparc64                  allmodconfig    clang-24
sparc64      randconfig-2200-20261222    clang-20   smatch
sparc64     randconfig-r2305-20261222    gcc-11.5.0 sparse
um           randconfig-2200-20261222    gcc-14     smatch
um          randconfig-r2111-20261222    clang-24   cocci
um          randconfig-r2301-20261222    gcc-12     sparse
um          randconfig-r2304-20261222    clang-17   sparse
x86_64      randconfig-r2108-20261222    gcc-14     cocci
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2200-20261222    gcc-14.4.0 smatch
xtensa      randconfig-r2106-20261222    gcc-8.5.0  cocci
xtensa      randconfig-r2311-20261222    gcc-14.4.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
