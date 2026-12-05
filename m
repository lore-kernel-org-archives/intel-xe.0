Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE80606A31F
	for <intel-xe@archiver.kernel.org>; Sat,  5 Dec 2026 20:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GSH+Y5Q5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 141C810ED9D;
	Sat,  5 Dec 2026 20:48:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E215310ED9D
 for <intel-xe@lists.freedesktop.org>; Sat,  5 Dec 2026 20:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796503725; x=1828039725;
 h=date:from:to:cc:subject:message-id;
 bh=C+TjQ+3+faxzv8D/9NZSe4pIXLA+SPBzMWnOOfA4/Ow=;
 b=GSH+Y5Q5I4rz5+o45hzm5oNfImpS2uOuowOOZLeHmtL7TA7VYxbjQ6Sp
 s5uVUFVGulOt8H9dyZl414SsbsZYDdT1jfs6jN74au8mTBmA+K8fbR2Pi
 3hzwdmeQpLfr7CLs1nI1+a1FtesjfMPLM3xCHX9x1TegeJVbtNUSVpGXF
 F+qSdtg3jybopH396QpLGfiy7b2Yfs8mUm+awR8sRIrfFjfjegszeMEDA
 WmWnPInfMRx4gPZxrU4b8/FQ7lwcraE175dl22g0iR4EdHZFobMLf//ID
 CJFENSPk3JdsiFFHZ0QvorWNMUbonipGeVkPbc081CRWxyV1OT2+2Qdwa A==;
X-CSE-ConnectionGUID: tLySSP66SZiXsXIQZWF0WQ==
X-CSE-MsgGUID: Mbmv5adEQBWhcw7Ds9xEfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5465795"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5465795"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 05 Dec 2026 12:48:44 -0800
X-CSE-ConnectionGUID: b1euop/aSm+wW5WlpbKmOA==
X-CSE-MsgGUID: mpQSMB1AQXuTbwVRQ+vWmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14245278"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 12:48:42 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZwgR-00000001myj-3wHV;
 Sat, 05 Dec 2026 20:48:39 +0000
Date: Sun, 06 Dec 2026 04:48:38 +0800
From: kernel test robot <lkp@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD SUCCESS
 56925d330c59897ce5b2e17d1b958f6dcedd4e23
Message-ID: <20261206044838.4tVedp39-lkp@intel.com>
User-Agent: s-nail v14.9.25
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
branch HEAD: 56925d330c59897ce5b2e17d1b958f6dcedd4e23  drm/xe/cri: Drop force_probe requirement

elapsed time: 809m

configs tested: 189
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261205    gcc-8.5.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261205    gcc-12.5.0
arc                   randconfig-2004-20261205    gcc-10.5.0
arc                   randconfig-2005-20261205    gcc-12.5.0
arc                   randconfig-2200-20261205    gcc-12.5.0 smatch
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-2000-20261205    gcc-12.5.0
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    gcc-8.5.0
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261205    gcc-8.5.0  cocci
arm64                             alldefconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261205    clang-24
arm64                 randconfig-2001-20261205    gcc-8.5.0
arm64                 randconfig-2002-20261205    clang-24
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                 randconfig-r2101-20261205    gcc-16.2.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-2200-20261205    clang-20   smatch
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261205    gcc-13
i386        buildonly-randconfig-1001-20261205    gcc-13
i386        buildonly-randconfig-1002-20261205    gcc-13
i386        buildonly-randconfig-1003-20261205    gcc-13
i386        buildonly-randconfig-1004-20261205    gcc-13
i386        buildonly-randconfig-1005-20261205    gcc-13
i386                                 defconfig    gcc-16.2.0
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                         m5407c3_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                             q40_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261205    clang-24
mips                  randconfig-2001-20261205    clang-20
mips                  randconfig-2002-20261205    gcc-12.5.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2307-20261205    gcc-9.5.0  sparse
mips                 randconfig-r2308-20261205    clang-24   sparse
mips                 randconfig-r2310-20261205    gcc-16.2.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261205    gcc-11.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-14.4.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-2000-20261205    gcc-15.3.0
powerpc               randconfig-2001-20261205    gcc-8.5.0
powerpc               randconfig-2002-20261205    clang-20
powerpc                         warp_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    clang-24
powerpc64             randconfig-2002-20261205    gcc-13.5.0
powerpc64            randconfig-r2306-20261205    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2103-20261205    gcc-15.3.0 cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1001-20261205    gcc-15.3.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-16.2.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-12.5.0
sh                    randconfig-2004-20261205    gcc-16.2.0
sh                    randconfig-2005-20261205    gcc-16.2.0
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261206    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261206    clang-17
um                   randconfig-r2105-20261205    gcc-14     cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2104-20261205    gcc-13.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
