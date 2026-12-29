Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC00606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 17:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4fsKGD3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5256910F75D;
	Tue, 29 Dec 2026 17:06:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BAC410F75D
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 17:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798563967; x=1830099967;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=zYS7LL00lXO3tyRe7q6M63qRZVNAfzrTJjvGZYLqmXM=;
 b=f4fsKGD32D2cHQ1KhnGR7XoxdNV0dQ0Ah3LIaAxZl8UDOAl1zk+u5fje
 YkIUUBNta176Fs+MMIHjqUA3axy0i7K/E81q0N4+lslaLTg9MIIpm3KT8
 NL2SCRX3k0qZllc11P1sidwOlvcJUDGZzBV0B75sq9uCAJBbCVlX1nHD1
 SZ7tGMxOySdfhiSOF5ueGqV6rfO/EyFEN73qC1qCRqNo/9oJjcga57ZGj
 reUh175XGQAf1Rj/Dyj2BFEr8lYGh6WGBaL/RLp7E0rUD3PbrNQxOCCGh
 QxBWotAKgMzV0AUIycr5htNvFfT8rVeioAFZDj1mOER9E50luHszg+JDn A==;
X-CSE-ConnectionGUID: s/V/yAhpRLWL36KaruK++Q==
X-CSE-MsgGUID: zLGtmvBrQjCGkcSyzRakwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7093844"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7093844"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 09:06:06 -0800
X-CSE-ConnectionGUID: +6D+15lhRAul2jctzGJ2XQ==
X-CSE-MsgGUID: St1sw3/fRliK9tTN5GPP7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20181839"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by orviesa005.jf.intel.com with ESMTP; 29 Dec 2026 09:06:05 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xiaeA-00000000Hk0-3EVV;
 Tue, 29 Dec 2026 17:06:02 +0000
Date: Wed, 30 Dec 2026 01:05:25 +0800
From: kernel test robot <lkp@intel.com>
To: "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD REGRESSION
 956b03b2ecdd6305e204079df5d78236c049da40
Message-ID: <20261230010525.vvZsuww5-lkp@intel.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
branch HEAD: 956b03b2ecdd6305e204079df5d78236c049da40  drm/xe/kunit: Test VRAM pool allocation

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261203103339.QKWQS3oC-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261204092810.25U3Dy0o-lkp@intel.com

    drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of constant 15372286728091293 with expression of type 'u32' (aka 'unsigned int') is always false [-Werror,-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of constant 4611686018427387 with expression of type 'u32' (aka 'unsigned int') is always false [-Werror,-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 15372286728091293 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 18446744073709551 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 4611686018427387 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 96076792050570581 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]

Error/Warning ids grouped by kconfigs:

recent_errors
|-- mips-randconfig-2001-20261229
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- powerpc64-randconfig-2200-20261229
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- s390-randconfig-2003-20261228
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- s390-randconfig-2200-20261228
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
|-- x86_64-randconfig-2007-20261228
|   `-- drivers-gpu-drm-xe-xe_configfs.c:error:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false-Werror-Wtautological-constant-out-of-range-compare
|-- x86_64-randconfig-2010-20261228
|   `-- drivers-gpu-drm-xe-xe_configfs.c:error:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false-Werror-Wtautological-constant-out-of-range-compare
|-- x86_64-randconfig-2104-20261228
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
`-- x86_64-randconfig-2200-20261228
    `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false

elapsed time: 1461m

configs tested: 229
configs skipped: 1

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261228    gcc-12.5.0
alpha        randconfig-2001-20261228    gcc-10.5.0
alpha        randconfig-2200-20261228    gcc-8.5.0  smatch
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261228    gcc-8.5.0
arc          randconfig-2001-20261228    gcc-14.4.0
arc          randconfig-2002-20261228    gcc-12.5.0
arc          randconfig-2003-20261228    gcc-14.4.0
arc          randconfig-2004-20261228    gcc-16.2.0
arc          randconfig-2005-20261228    gcc-8.5.0
arc          randconfig-2006-20261229    gcc-8.5.0
arc          randconfig-2007-20261229    gcc-8.5.0
arc          randconfig-2200-20261228    gcc-8.5.0  smatch
arc         randconfig-r2109-20261228    gcc-13.5.0 cocci
arc         randconfig-r2300-20261228    gcc-8.5.0  sparse
arc         randconfig-r2304-20261228    gcc-9.5.0  sparse
arc         randconfig-r2308-20261228    gcc-13.5.0 sparse
arm                         defconfig    clang-20
arm                multi_v5_defconfig    gcc-16.2.0
arm          randconfig-2000-20261229    gcc-11.5.0
arm          randconfig-2001-20261229    gcc-10.5.0
arm          randconfig-2002-20261229    clang-24
arm          randconfig-2003-20261229    clang-24
arm          randconfig-2004-20261229    clang-17
arm          randconfig-2005-20261229    gcc-13.5.0
arm          randconfig-2006-20261229    gcc-8.5.0
arm          randconfig-2200-20261229    gcc-8.5.0  smatch
arm         randconfig-r2102-20261229    gcc-14.4.0 cocci
arm         randconfig-r2108-20261228    clang-24   cocci
arm         randconfig-r2303-20261228    gcc-11.5.0 sparse
arm                 socfpga_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261229    clang-21
arm64        randconfig-2001-20261229    clang-19
arm64        randconfig-2002-20261229    clang-17
arm64        randconfig-2003-20261229    gcc-16.2.0
arm64        randconfig-2004-20261229    gcc-8.5.0
arm64        randconfig-2005-20261229    clang-24
arm64        randconfig-2006-20261229    clang-24
arm64        randconfig-2200-20261229    clang-23   smatch
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261228    gcc-12.5.0
csky         randconfig-2001-20261228    gcc-10.5.0
csky         randconfig-2002-20261229    gcc-9.5.0
csky         randconfig-2003-20261229    gcc-15.3.0
csky         randconfig-2200-20261228    gcc-16.2.0 smatch
csky         randconfig-2200-20261229    gcc-15.3.0 smatch
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261228    clang-24
hexagon      randconfig-2001-20261228    clang-24
hexagon      randconfig-2002-20261228    clang-24
hexagon      randconfig-2002-20261229    gcc-11.5.0
hexagon      randconfig-2003-20261228    clang-22
hexagon      randconfig-2003-20261229    gcc-11.5.0
hexagon      randconfig-2200-20261228    clang-17   smatch
hexagon     randconfig-r2111-20261228    clang-23   cocci
i386                        defconfig    clang-23
i386         randconfig-2000-20261228    gcc-14
i386         randconfig-2001-20261228    clang-23
i386         randconfig-2002-20261228    gcc-14
i386         randconfig-2003-20261228    gcc-14
i386         randconfig-2004-20261228    gcc-12
i386         randconfig-2005-20261228    clang-23
i386         randconfig-2006-20261228    gcc-14
i386         randconfig-2007-20261228    gcc-14
i386         randconfig-2008-20261228    clang-23
i386         randconfig-2009-20261228    clang-23
i386         randconfig-2010-20261228    clang-23
i386         randconfig-2011-20261228    clang-23
i386         randconfig-2012-20261228    clang-23
i386         randconfig-2100-20261228    gcc-14     cocci
i386         randconfig-2101-20261228    clang-23   cocci
i386         randconfig-2102-20261228    gcc-13     cocci
i386         randconfig-2103-20261228    clang-23   cocci
i386         randconfig-2104-20261228    clang-23   cocci
i386         randconfig-2105-20261228    clang-23   cocci
i386         randconfig-2200-20261228    gcc-14     smatch
i386         randconfig-2300-20261229    gcc-14     sparse
i386         randconfig-2301-20261229    clang-23   sparse
i386         randconfig-2302-20261229    gcc-12     sparse
i386        randconfig-r2310-20261228    gcc-13     sparse
loongarch    randconfig-2000-20261228    clang-18
loongarch    randconfig-2001-20261228    clang-24
loongarch    randconfig-2002-20261228    gcc-15.3.0
loongarch    randconfig-2002-20261229    gcc-11.5.0
loongarch    randconfig-2003-20261228    clang-24
loongarch    randconfig-2003-20261229    gcc-11.5.0
loongarch    randconfig-2200-20261228    gcc-13.5.0 smatch
loongarch    randconfig-2200-20261229    clang-19   smatch
m68k         randconfig-2000-20261228    gcc-13.5.0
m68k         randconfig-2001-20261228    gcc-11.5.0
m68k         randconfig-2200-20261229    gcc-14.4.0 smatch
microblaze   randconfig-2000-20261228    gcc-8.5.0
microblaze   randconfig-2001-20261228    gcc-14.4.0
microblaze   randconfig-2200-20261229    gcc-15.3.0 smatch
mips              malta_kvm_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    clang-22
mips         randconfig-2000-20261229    clang-24
mips         randconfig-2001-20261229    clang-24
mips         randconfig-2002-20261229    gcc-15.3.0
mips         randconfig-2200-20261228    clang-19   smatch
mips                 rt305x_defconfig    clang-24
nios2        randconfig-2000-20261228    gcc-8.5.0
nios2        randconfig-2001-20261228    gcc-10.5.0
nios2        randconfig-2002-20261228    gcc-11.5.0
nios2        randconfig-2002-20261229    gcc-11.5.0
nios2        randconfig-2003-20261228    gcc-8.5.0
nios2        randconfig-2003-20261229    gcc-11.5.0
nios2        randconfig-2200-20261228    gcc-10.5.0 smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261229    gcc-13.5.0
openrisc     randconfig-2001-20261229    gcc-11.5.0
openrisc     randconfig-2002-20261229    gcc-13.5.0
openrisc     randconfig-2200-20261228    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261228    gcc-11.5.0 cocci
openrisc    randconfig-r2302-20261228    gcc-9.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261228    gcc-14.4.0
parisc       randconfig-2001-20261228    gcc-8.5.0
parisc       randconfig-2002-20261228    gcc-10.5.0
parisc       randconfig-2003-20261228    gcc-8.5.0
parisc       randconfig-2200-20261229    gcc-9.5.0  smatch
parisc      randconfig-r2105-20261229    gcc-14.4.0 cocci
powerpc      randconfig-2000-20261228    clang-20
powerpc      randconfig-2001-20261228    gcc-11.5.0
powerpc      randconfig-2002-20261228    clang-24
powerpc      randconfig-2003-20261228    gcc-11.5.0
powerpc      randconfig-2004-20261228    clang-20
powerpc      randconfig-2200-20261229    clang-24   smatch
powerpc     randconfig-r2309-20261228    clang-24   sparse
powerpc64    randconfig-2000-20261228    gcc-8.5.0
powerpc64    randconfig-2001-20261228    gcc-10.5.0
powerpc64    randconfig-2002-20261228    clang-24
powerpc64    randconfig-2003-20261228    gcc-10.5.0
powerpc64    randconfig-2004-20261228    gcc-8.5.0
powerpc64    randconfig-2200-20261229    clang-24   smatch
riscv                    alldefconfig    gcc-16.2.0
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261228    gcc-13.5.0
riscv        randconfig-2001-20261228    gcc-15.3.0
riscv        randconfig-2002-20261228    clang-24
riscv        randconfig-2003-20261228    gcc-15.3.0
riscv        randconfig-2004-20261228    clang-24
riscv        randconfig-2005-20261228    gcc-11.5.0
riscv        randconfig-2006-20261228    clang-24
riscv        randconfig-2007-20261228    gcc-11.5.0
riscv        randconfig-2200-20261228    clang-17   smatch
riscv       randconfig-r2107-20261228    gcc-9.5.0  cocci
s390                        defconfig    clang-23
s390         randconfig-2000-20261228    clang-20
s390         randconfig-2001-20261228    gcc-11.5.0
s390         randconfig-2002-20261228    gcc-9.5.0
s390         randconfig-2003-20261228    clang-24
s390         randconfig-2004-20261228    clang-20
s390         randconfig-2005-20261228    gcc-15.3.0
s390         randconfig-2006-20261228    gcc-8.5.0
s390         randconfig-2007-20261228    gcc-15.3.0
s390         randconfig-2200-20261228    clang-24   smatch
s390        randconfig-r2101-20261229    gcc-8.5.0  cocci
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261228    gcc-16.2.0
sh           randconfig-2001-20261228    gcc-16.2.0
sh           randconfig-2002-20261228    gcc-16.2.0
sh           randconfig-2003-20261228    gcc-16.2.0
sh           randconfig-2004-20261228    gcc-16.2.0
sh           randconfig-2005-20261228    gcc-16.2.0
sh           randconfig-2006-20261228    gcc-12.5.0
sh           randconfig-2007-20261228    gcc-10.5.0
sh           randconfig-2200-20261229    gcc-11.5.0 smatch
sh          randconfig-r2103-20261229    gcc-15.3.0 cocci
sh                   se7722_defconfig    gcc-16.2.0
sh                sh7757lcr_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261228    gcc-8.5.0
sparc        randconfig-2001-20261228    gcc-8.5.0
sparc        randconfig-2002-20261228    gcc-8.5.0
sparc        randconfig-2003-20261228    gcc-8.5.0
sparc        randconfig-2200-20261228    gcc-16.2.0 smatch
sparc       randconfig-r2100-20261229    gcc-8.5.0  cocci
sparc       randconfig-r2301-20261228    gcc-12.5.0 sparse
sparc       randconfig-r2305-20261228    gcc-16.2.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261228    clang-20
sparc64      randconfig-2001-20261228    gcc-8.5.0
sparc64      randconfig-2002-20261228    clang-20
sparc64      randconfig-2003-20261228    clang-24
sparc64      randconfig-2200-20261228    clang-24   smatch
sparc64     randconfig-r2104-20261229    clang-24   cocci
sparc64     randconfig-r2311-20261228    gcc-14.4.0 sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261228    clang-24
um           randconfig-2001-20261228    gcc-14
um           randconfig-2002-20261228    gcc-14
um           randconfig-2003-20261228    gcc-14
um           randconfig-2200-20261228    gcc-14     smatch
um          randconfig-r2110-20261228    gcc-14     cocci
um          randconfig-r2306-20261228    clang-18   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261228    clang-23
x86_64       randconfig-2001-20261228    clang-23
x86_64       randconfig-2002-20261228    clang-23
x86_64       randconfig-2003-20261228    gcc-14
x86_64       randconfig-2004-20261228    gcc-14
x86_64       randconfig-2005-20261228    gcc-12
x86_64       randconfig-2006-20261228    clang-23
x86_64       randconfig-2007-20261228    clang-23
x86_64       randconfig-2008-20261228    gcc-14
x86_64       randconfig-2009-20261228    clang-23
x86_64       randconfig-2010-20261228    clang-23
x86_64       randconfig-2011-20261228    gcc-14
x86_64       randconfig-2100-20261228    gcc-13     cocci
x86_64       randconfig-2101-20261228    clang-23   cocci
x86_64       randconfig-2102-20261228    clang-23   cocci
x86_64       randconfig-2103-20261228    clang-23   cocci
x86_64       randconfig-2104-20261228    clang-23   cocci
x86_64       randconfig-2105-20261228    gcc-14     cocci
x86_64       randconfig-2200-20261228    clang-23   smatch
x86_64       randconfig-2300-20261229    clang-23   sparse
x86_64       randconfig-2301-20261229    clang-23   sparse
x86_64       randconfig-2302-20261229    gcc-14     sparse
x86_64      randconfig-r2307-20261228    clang-23   sparse
xtensa       randconfig-2000-20261228    gcc-10.5.0
xtensa       randconfig-2001-20261228    gcc-16.2.0
xtensa       randconfig-2002-20261228    gcc-8.5.0
xtensa       randconfig-2003-20261228    gcc-12.5.0
xtensa       randconfig-2200-20261229    gcc-13.5.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
