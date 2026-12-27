Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B67B606A31A
	for <intel-xe@archiver.kernel.org>; Sun, 27 Dec 2026 02:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FAEtZoYc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC04C10E988;
	Sun, 27 Dec 2026 02:18:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B1B610E988
 for <intel-xe@lists.freedesktop.org>; Sun, 27 Dec 2026 02:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798337916; x=1829873916;
 h=date:from:to:cc:subject:message-id;
 bh=/+UwgS/kBVJSTevKWLfOdxdxFD1QLkhNEfM3GC+z4UM=;
 b=FAEtZoYcNWsgWSbbVBFw5ULWLrqiynnFdS2EF3M6ARZdwrf2FIU2FRiK
 bsyQ88lD8OyDQI7exA6W0ZIT0TUrOqLOBpX7W6/dSy4OqPtCr4ziQ5hx/
 mTkPlzIH39egIb98F1w9dJRkiepT4li4igwazF/mICndDrpZNnzI+xLO7
 qyFMhbbXNsy6rJ32B+CfGKhvScD3AuWSoEB+7vCuRuZIwMq8rvKAyqMLA
 pDyKwE4Y4wclb0fUs5SPmw0BX7SApderYOaJOhKeUBvKjbEsHV7MaTX6H
 cMsQCmgHbidkc+JFoGe9xcFkk7h15wCy+Q6XvBXj0hn3rcBilsqFU1w+b Q==;
X-CSE-ConnectionGUID: F0mvjE4XRoKchl4lSMfqoA==
X-CSE-MsgGUID: tT1CAjfHQSaE7xMKirupew==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7263539"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7263539"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Dec 2026 18:18:34 -0800
X-CSE-ConnectionGUID: bRkm+ayTQLyoFSVZ6IezxA==
X-CSE-MsgGUID: ajI4lvqtQJ2felOE7gSQuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; d="scan'208";a="16789065"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by fmviesa003.fm.intel.com with ESMTP; 26 Dec 2026 18:18:32 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xhdqA-00000000Coj-1hRB;
 Sun, 27 Dec 2026 02:18:30 +0000
Date: Sun, 27 Dec 2026 10:17:47 +0800
From: kernel test robot <lkp@intel.com>
To: Shuicheng Lin <shuicheng.lin@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD SUCCESS WITH WARNING
 18907c2ba1448a2c6862e91d77be86843d2f4f5a
Message-ID: <20261227101747.fowYgvIC-lkp@intel.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
branch HEAD: 18907c2ba1448a2c6862e91d77be86843d2f4f5a  drm/xe: Let the CPU bind queue hold every TLB invalidation

Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261203103339.QKWQS3oC-lkp@intel.com

    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 15372286728091293 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 18446744073709551 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 4611686018427387 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]

Warning ids grouped by kconfigs:

recent_errors
|-- loongarch-allyesconfig
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- loongarch-randconfig-2003-20261225
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- powerpc64-randconfig-2000-20261225
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- s390-randconfig-r2308-20261225
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- um-randconfig-r2110-20261225
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- x86_64-randconfig-2009-20261225
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- x86_64-randconfig-2010-20261225
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- x86_64-randconfig-2011-20261225
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
`-- x86_64-randconfig-2104-20261225
    `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false

elapsed time: 2907m

configs tested: 226
configs skipped: 2

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261225    gcc-8.5.0
alpha        randconfig-2001-20261225    gcc-11.5.0
alpha        randconfig-2200-20261225    gcc-11.5.0 smatch
alpha       randconfig-r2304-20261225    gcc-11.5.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261225    gcc-8.5.0
arc          randconfig-2001-20261225    gcc-11.5.0
arc          randconfig-2002-20261225    gcc-9.5.0
arc          randconfig-2003-20261225    gcc-15.3.0
arc          randconfig-2004-20261225    gcc-9.5.0
arc          randconfig-2005-20261225    gcc-8.5.0
arc          randconfig-2006-20261225    gcc-9.5.0
arc          randconfig-2007-20261225    gcc-11.5.0
arc          randconfig-2200-20261225    gcc-15.3.0 smatch
arm                         defconfig    clang-20
arm          randconfig-2000-20261225    gcc-11.5.0
arm          randconfig-2001-20261225    gcc-8.5.0
arm          randconfig-2002-20261225    gcc-11.5.0
arm          randconfig-2003-20261225    clang-24
arm          randconfig-2004-20261225    gcc-11.5.0
arm          randconfig-2005-20261225    gcc-13.5.0
arm          randconfig-2006-20261225    clang-17
arm          randconfig-2200-20261225    gcc-10.5.0 smatch
arm                shmobile_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261225    gcc-14.4.0
arm64        randconfig-2001-20261225    clang-24
arm64        randconfig-2002-20261225    gcc-14.4.0
arm64        randconfig-2003-20261225    clang-24
arm64        randconfig-2004-20261225    clang-24
arm64        randconfig-2005-20261225    gcc-8.5.0
arm64        randconfig-2006-20261225    gcc-14.4.0
arm64        randconfig-2200-20261225    clang-24   smatch
arm64       randconfig-r2102-20261225    clang-24   cocci
arm64       randconfig-r2311-20261225    gcc-13.5.0 sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261225    gcc-16.2.0
csky         randconfig-2001-20261225    gcc-11.5.0
csky         randconfig-2002-20261225    gcc-9.5.0
csky         randconfig-2003-20261225    gcc-15.3.0
csky         randconfig-2200-20261225    gcc-11.5.0 smatch
csky        randconfig-r2106-20261225    gcc-12.5.0 cocci
csky        randconfig-r2300-20261225    gcc-10.5.0 sparse
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261225    clang-17
hexagon      randconfig-2001-20261225    clang-24
hexagon      randconfig-2002-20261225    clang-24
hexagon      randconfig-2003-20261225    clang-21
hexagon      randconfig-2200-20261225    clang-21   smatch
hexagon     randconfig-r2100-20261225    clang-17   cocci
hexagon     randconfig-r2303-20261225    clang-23   sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261225    gcc-14
i386         randconfig-2001-20261225    clang-23
i386         randconfig-2002-20261225    clang-23
i386         randconfig-2003-20261225    gcc-14
i386         randconfig-2004-20261225    gcc-14
i386         randconfig-2005-20261225    gcc-14
i386         randconfig-2006-20261225    clang-23
i386         randconfig-2007-20261225    clang-23
i386         randconfig-2008-20261225    clang-23
i386         randconfig-2009-20261225    gcc-13
i386         randconfig-2010-20261225    gcc-14
i386         randconfig-2011-20261225    gcc-14
i386         randconfig-2012-20261225    gcc-14
i386         randconfig-2100-20261225    gcc-14     cocci
i386         randconfig-2101-20261225    clang-23   cocci
i386         randconfig-2102-20261225    gcc-14     cocci
i386         randconfig-2103-20261225    gcc-14     cocci
i386         randconfig-2104-20261225    gcc-14     cocci
i386         randconfig-2105-20261225    gcc-14     cocci
i386         randconfig-2200-20261225    gcc-13     smatch
i386         randconfig-2300-20261225    clang-23   sparse
i386         randconfig-2301-20261225    clang-23   sparse
i386         randconfig-2302-20261225    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261225    clang-24
loongarch    randconfig-2001-20261225    gcc-16.2.0
loongarch    randconfig-2002-20261225    gcc-16.2.0
loongarch    randconfig-2003-20261225    clang-24
loongarch    randconfig-2200-20261225    gcc-16.2.0 smatch
loongarch   randconfig-r2103-20261225    clang-24   cocci
loongarch   randconfig-r2301-20261225    gcc-16.2.0 sparse
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261225    gcc-12.5.0
m68k         randconfig-2001-20261225    gcc-10.5.0
m68k         randconfig-2200-20261225    gcc-8.5.0  smatch
m68k        randconfig-r2307-20261225    gcc-9.5.0  sparse
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261225    gcc-8.5.0
microblaze   randconfig-2001-20261225    gcc-15.3.0
microblaze   randconfig-2200-20261225    gcc-8.5.0  smatch
microblaze  randconfig-r2101-20261225    gcc-8.5.0  cocci
microblaze  randconfig-r2108-20261225    gcc-9.5.0  cocci
microblaze  randconfig-r2310-20261225    gcc-12.5.0 sparse
mips         randconfig-2000-20261225    gcc-8.5.0
mips         randconfig-2001-20261225    clang-20
mips         randconfig-2002-20261225    gcc-8.5.0
mips         randconfig-2200-20261225    gcc-13.5.0 smatch
mips        randconfig-r2105-20261225    clang-17   cocci
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261225    gcc-11.5.0
nios2        randconfig-2001-20261225    gcc-11.5.0
nios2        randconfig-2002-20261225    gcc-9.5.0
nios2        randconfig-2003-20261225    gcc-8.5.0
nios2        randconfig-2200-20261225    gcc-11.5.0 smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261225    gcc-9.5.0
openrisc     randconfig-2001-20261225    gcc-11.5.0
openrisc     randconfig-2002-20261225    gcc-16.2.0
openrisc     randconfig-2200-20261225    gcc-15.3.0 smatch
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261225    gcc-8.5.0
parisc       randconfig-2001-20261225    gcc-13.5.0
parisc       randconfig-2002-20261225    gcc-8.5.0
parisc       randconfig-2003-20261225    gcc-8.5.0
parisc       randconfig-2200-20261225    gcc-8.5.0  smatch
parisc      randconfig-r2302-20261225    gcc-8.5.0  sparse
parisc      randconfig-r2309-20261225    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc              bamboo_defconfig    clang-17
powerpc              mgcoge_defconfig    clang-24
powerpc      randconfig-2000-20261225    clang-17
powerpc      randconfig-2001-20261225    clang-24
powerpc      randconfig-2002-20261225    clang-19
powerpc      randconfig-2003-20261225    gcc-8.5.0
powerpc      randconfig-2004-20261225    clang-24
powerpc      randconfig-2200-20261225    gcc-8.5.0  smatch
powerpc            socrates_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261225    clang-24
powerpc64    randconfig-2001-20261225    gcc-8.5.0
powerpc64    randconfig-2002-20261225    clang-24
powerpc64    randconfig-2003-20261225    clang-17
powerpc64    randconfig-2004-20261225    gcc-10.5.0
powerpc64    randconfig-2200-20261225    gcc-16.2.0 smatch
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261225    clang-24
riscv        randconfig-2001-20261225    gcc-14.4.0
riscv        randconfig-2002-20261225    gcc-12.5.0
riscv        randconfig-2003-20261225    clang-17
riscv        randconfig-2004-20261225    gcc-12.5.0
riscv        randconfig-2005-20261225    clang-17
riscv        randconfig-2006-20261225    gcc-8.5.0
riscv        randconfig-2007-20261225    clang-24
riscv        randconfig-2200-20261225    clang-17   smatch
s390                        defconfig    clang-23
s390         randconfig-2000-20261225    clang-23
s390         randconfig-2001-20261225    clang-24
s390         randconfig-2002-20261225    gcc-12.5.0
s390         randconfig-2003-20261225    clang-24
s390         randconfig-2004-20261225    clang-23
s390         randconfig-2005-20261225    gcc-10.5.0
s390         randconfig-2006-20261225    clang-24
s390         randconfig-2007-20261225    gcc-8.5.0
s390         randconfig-2200-20261225    clang-21   smatch
s390        randconfig-r2308-20261225    clang-17   sparse
sh                          defconfig    gcc-16.2.0
sh                  kfr2r09_defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261225    gcc-13.5.0
sh           randconfig-2001-20261225    gcc-15.3.0
sh           randconfig-2002-20261225    gcc-13.5.0
sh           randconfig-2003-20261225    gcc-11.5.0
sh           randconfig-2004-20261225    gcc-9.5.0
sh           randconfig-2005-20261225    gcc-11.5.0
sh           randconfig-2006-20261225    gcc-16.2.0
sh           randconfig-2007-20261225    gcc-16.2.0
sh           randconfig-2200-20261225    gcc-16.2.0 smatch
sh                   se7721_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261225    gcc-16.2.0
sparc        randconfig-2001-20261225    gcc-15.3.0
sparc        randconfig-2002-20261225    gcc-13.5.0
sparc        randconfig-2003-20261225    gcc-8.5.0
sparc        randconfig-2200-20261225    gcc-15.3.0 smatch
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261225    gcc-16.2.0
sparc64      randconfig-2001-20261225    clang-21
sparc64      randconfig-2002-20261225    clang-20
sparc64      randconfig-2003-20261225    clang-20
sparc64      randconfig-2200-20261225    clang-24   smatch
sparc64     randconfig-r2104-20261225    clang-24   cocci
sparc64     randconfig-r2111-20261225    gcc-9.5.0  cocci
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261225    clang-24
um           randconfig-2001-20261225    gcc-14
um           randconfig-2002-20261225    gcc-14
um           randconfig-2003-20261225    gcc-14
um           randconfig-2200-20261225    clang-24   smatch
um          randconfig-r2110-20261225    clang-18   cocci
um          randconfig-r2305-20261225    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261225    gcc-14
x86_64       randconfig-2001-20261225    clang-23
x86_64       randconfig-2002-20261225    clang-23
x86_64       randconfig-2003-20261225    gcc-13
x86_64       randconfig-2004-20261225    clang-23
x86_64       randconfig-2005-20261225    clang-23
x86_64       randconfig-2006-20261225    gcc-14
x86_64       randconfig-2007-20261225    gcc-14
x86_64       randconfig-2008-20261225    gcc-13
x86_64       randconfig-2009-20261225    clang-23
x86_64       randconfig-2010-20261225    clang-23
x86_64       randconfig-2011-20261225    clang-23
x86_64       randconfig-2100-20261225    clang-23   cocci
x86_64       randconfig-2101-20261225    clang-23   cocci
x86_64       randconfig-2102-20261225    gcc-14     cocci
x86_64       randconfig-2103-20261225    clang-23   cocci
x86_64       randconfig-2104-20261225    clang-23   cocci
x86_64       randconfig-2105-20261225    clang-23   cocci
x86_64       randconfig-2200-20261225    clang-23   smatch
x86_64       randconfig-2300-20261225    clang-23   sparse
x86_64       randconfig-2301-20261225    gcc-14     sparse
x86_64       randconfig-2302-20261225    gcc-14     sparse
xtensa       randconfig-2000-20261225    gcc-15.3.0
xtensa       randconfig-2001-20261225    gcc-8.5.0
xtensa       randconfig-2002-20261225    gcc-8.5.0
xtensa       randconfig-2003-20261225    gcc-9.5.0
xtensa       randconfig-2200-20261225    gcc-8.5.0  smatch
xtensa      randconfig-r2107-20261225    gcc-8.5.0  cocci
xtensa      randconfig-r2109-20261225    gcc-12.5.0 cocci
xtensa      randconfig-r2306-20261225    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
