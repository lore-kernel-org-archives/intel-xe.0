Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35D4606A322
	for <intel-xe@archiver.kernel.org>; Sat,  5 Dec 2026 03:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0c7QeFt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9357710E00D;
	Sat,  5 Dec 2026 03:14:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6DA510E1F6
 for <intel-xe@lists.freedesktop.org>; Sat,  5 Dec 2026 03:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796440473; x=1827976473;
 h=date:from:to:cc:subject:message-id;
 bh=08LfQ7HK6DYSlI1pqSqFQr1qe++q+7HkMA+ZpbIDWbY=;
 b=N0c7QeFt5REODLAEChlhFFbgrx5jKq6z9BY6UdV7mmciUhkHTvaJePCf
 FFnURarf3NExPlUaiBWy9KH0dSJVJ2PTu0PRBrviHWzikn90XuRKm/RU1
 qE0g0NtuCrRLMWftP+1LzoxvvQns0UGG66JlCNhnT2w0/SWG6wt7MgvBc
 87zh7JJ0VhQoMZXcRJ94IfLFou3Lr2wlLC0i+lWc2XC0Qo9IdO+V6qoym
 +vHBBm7lSIfOBWDslcIkmvkS+wjD8VffhaUITjo7b62oGEvGNtHCOQVw2
 OcU2RAbpOMcqk5Ptp1YNSZ3Vaf2jb4YNeH+j8oUqDkxOYOUcCQFQXcAAW g==;
X-CSE-ConnectionGUID: vvwzGOxFTcqY4YirRGKRyg==
X-CSE-MsgGUID: HvK85QT5SQKAqbjPuL0Sug==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="180476"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="180476"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 19:14:32 -0800
X-CSE-ConnectionGUID: Wy7Zigc4T5+TNzhdOfy0dg==
X-CSE-MsgGUID: +US+qFliSp6j+wvR/f0dCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14215625"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 19:14:31 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZgEG-00000001lZ3-2sCe;
 Sat, 05 Dec 2026 03:14:28 +0000
Date: Sat, 05 Dec 2026 11:13:55 +0800
From: kernel test robot <lkp@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD REGRESSION
 d7746fe25405987f3ff9e28c17474edd8ce662b6
Message-ID: <20261205111355.Vqi2O5fM-lkp@intel.com>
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
branch HEAD: d7746fe25405987f3ff9e28c17474edd8ce662b6  drm/xe/nvlp: Drop force_probe requirement

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261203103339.QKWQS3oC-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261204092810.25U3Dy0o-lkp@intel.com

    drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int') is always false [-Werror,-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 18446744073709551 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]

Error/Warning ids grouped by kconfigs:

recent_errors
|-- loongarch-allyesconfig
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- s390-randconfig-2000-20261204
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
`-- x86_64-randconfig-2001-20261204
    `-- drivers-gpu-drm-xe-xe_configfs.c:error:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false-Werror-Wtautological-constant-out-of-range-compare

elapsed time: 1471m

configs tested: 235
configs skipped: 4

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261204    gcc-8.5.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261204    gcc-9.5.0
arc                   randconfig-2004-20261204    gcc-8.5.0
arc                   randconfig-2005-20261204    gcc-9.5.0
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                            omap1_defconfig    clang-24
arm                           pxa168_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-2000-20261204    gcc-13.5.0
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-8.5.0
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261204    clang-24
arm64                 randconfig-2001-20261204    clang-24
arm64                 randconfig-2002-20261204    clang-20
arm64                randconfig-r2101-20261204    clang-21   cocci
arm64                randconfig-r2309-20261204    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261204    gcc-11.5.0
hexagon               randconfig-1001-20261204    gcc-11.5.0
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2300-20261204    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261204    clang-22
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261204    gcc-13
i386                  randconfig-2100-20261204    clang-22   cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261204    clang-22   cocci
i386                  randconfig-2105-20261204    gcc-12     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261204    clang-22   sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261204    gcc-11.5.0
loongarch             randconfig-1001-20261204    gcc-11.5.0
loongarch             randconfig-2200-20261204    clang-18   smatch
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2100-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2304-20261204    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261204    gcc-15.3.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            gcw0_defconfig    clang-24
mips                  randconfig-2000-20261204    clang-20
mips                  randconfig-2001-20261204    gcc-11.5.0
mips                  randconfig-2002-20261204    gcc-13.5.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2103-20261204    clang-17   cocci
mips                 randconfig-r2104-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2307-20261204    gcc-16.2.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261204    gcc-11.5.0
nios2                 randconfig-1001-20261204    gcc-11.5.0
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261204    gcc-13.5.0
openrisc              randconfig-2002-20261204    gcc-16.2.0
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      kmeter1_defconfig    clang-24
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64            randconfig-r2306-20261204    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261204    gcc-16.2.0
riscv                 randconfig-1001-20261204    gcc-16.2.0
riscv                 randconfig-2000-20261204    clang-24
riscv                 randconfig-2001-20261204    gcc-8.5.0
riscv                 randconfig-2002-20261204    clang-24
riscv                 randconfig-2003-20261204    gcc-8.5.0
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-24
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261204    clang-21   cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-24
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261204    gcc-16.2.0
s390                  randconfig-1001-20261204    gcc-16.2.0
s390                  randconfig-2000-20261204    clang-24
s390                  randconfig-2001-20261204    gcc-16.2.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261204    gcc-10.5.0
s390                  randconfig-2005-20261204    clang-24
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261204    gcc-16.2.0
sh                    randconfig-1001-20261204    gcc-16.2.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261204    gcc-16.2.0
sh                    randconfig-2002-20261204    gcc-16.2.0
sh                    randconfig-2003-20261204    gcc-13.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261204    gcc-9.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2310-20261204    gcc-16.2.0 sparse
sh                           rsk7201_defconfig    clang-24
sh                            sh2007_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2302-20261204    gcc-13     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261204    clang-22
x86_64                randconfig-2001-20261204    clang-22
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261204    clang-22
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261204    clang-22   cocci
x86_64                randconfig-2103-20261204    clang-22   cocci
x86_64                randconfig-2104-20261204    clang-22   cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2308-20261204    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2105-20261204    gcc-14.4.0 cocci
xtensa               randconfig-r2305-20261204    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
