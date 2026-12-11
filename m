Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92389606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jLUsWGwL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FBC710E0D2;
	Fri, 11 Dec 2026 00:22:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2914010E151
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796948527; x=1828484527;
 h=date:from:to:cc:subject:message-id;
 bh=PUbiqD/DtbcfRyGITxiQqRgAyveOvK1xmX2haIfGPv4=;
 b=jLUsWGwLnOt3cgLImKSqjPVQcDa8LwM+KJENjHWYveeEF8S85iLfJ95O
 vY7Jzk+UNxE9xp5XJk2y/ZtQnVMC3R+cpnnMJs3Dvhy15NRNDZVa4+F/T
 r7QGytQ2qkr32LjIZgbDcaBohuhM+eGLkGR+9JrlrVdHNYgwJAT68aehS
 sKotMIp+ZmVdxEkJjkR1GE8WvacFWpPOx+ZGeV2WjonntP+KZsOKaZXdW
 EhRUgbtHHuIAVbEp9sm6zmnTb880H+em6CFr0uG+qmV9Q23hMhczcs4O8
 RYoqtHpv3ED+xv3Bo7Kc70DVrX5Cr1b2SKIPb9w5/nwzfl6cdGRRSHQv6 w==;
X-CSE-ConnectionGUID: /F2o1zeITfKIYvDGOJNolw==
X-CSE-MsgGUID: pyXNGh8sQYKMzpcmw/91WQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5871777"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5871777"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:22:06 -0800
X-CSE-ConnectionGUID: RreDru+zTGeDLlYoLZyF0A==
X-CSE-MsgGUID: 0TqlkBtRR3+VTiuz7KftXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16132596"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by fmviesa006.fm.intel.com with ESMTP; 10 Dec 2026 16:22:05 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xboOg-000000007pH-3yuZ;
 Fri, 11 Dec 2026 00:22:02 +0000
Date: Fri, 11 Dec 2026 08:21:49 +0800
From: kernel test robot <lkp@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD SUCCESS
 3230f05cb74f70cb90037001171fbebcf0515db5
Message-ID: <20261211082149.3OmU8SXf-lkp@intel.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
branch HEAD: 3230f05cb74f70cb90037001171fbebcf0515db5  Revert "drm/xe/Kconfig.debug: select DEBUG_FS for KUnit runs"

elapsed time: 2018m

configs tested: 266
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261210    gcc-12.5.0
alpha        randconfig-2001-20261210    gcc-12.5.0
alpha        randconfig-2200-20261210    gcc-16.2.0 smatch
alpha       randconfig-r2105-20261210    gcc-16.2.0 cocci
arc                      allmodconfig    gcc-16.2.0
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                      allyesconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261210    gcc-16.2.0
arc          randconfig-2001-20261210    gcc-16.2.0
arc          randconfig-2002-20261210    gcc-16.2.0
arc          randconfig-2003-20261210    gcc-16.2.0
arc          randconfig-2004-20261210    gcc-16.2.0
arc          randconfig-2005-20261210    gcc-16.2.0
arc          randconfig-2006-20261210    gcc-16.2.0
arc          randconfig-2007-20261210    gcc-16.2.0
arc          randconfig-2200-20261210    gcc-12.5.0 smatch
arm                       allnoconfig    gcc-16.2.0
arm                 axm55xx_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm          randconfig-2000-20261210    clang-24
arm          randconfig-2001-20261210    clang-24
arm          randconfig-2002-20261210    clang-24
arm          randconfig-2003-20261210    gcc-16.2.0
arm          randconfig-2004-20261210    gcc-16.2.0
arm          randconfig-2005-20261210    gcc-16.2.0
arm          randconfig-2006-20261210    gcc-16.2.0
arm          randconfig-2200-20261210    gcc-14.4.0 smatch
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261210    clang-24
arm64        randconfig-2001-20261210    clang-24
arm64        randconfig-2002-20261210    clang-24
arm64        randconfig-2003-20261210    gcc-16.2.0
arm64        randconfig-2004-20261210    gcc-16.2.0
arm64        randconfig-2005-20261210    gcc-16.2.0
arm64        randconfig-2006-20261210    gcc-16.2.0
arm64        randconfig-2200-20261210    gcc-8.5.0  smatch
arm64       randconfig-r2111-20261210    clang-24   cocci
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261210    gcc-16.2.0
csky         randconfig-2001-20261210    gcc-16.2.0
csky         randconfig-2002-20261210    gcc-16.2.0
csky         randconfig-2003-20261210    gcc-16.2.0
csky         randconfig-2200-20261210    gcc-16.2.0 smatch
csky        randconfig-r2104-20261210    gcc-16.2.0 cocci
hexagon                  allmodconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261210    gcc-16.2.0
hexagon      randconfig-2001-20261210    gcc-16.2.0
hexagon      randconfig-2002-20261210    clang-24
hexagon      randconfig-2003-20261210    clang-24
hexagon      randconfig-2200-20261210    clang-17   smatch
hexagon     randconfig-r2109-20261210    clang-24   cocci
hexagon     randconfig-r2110-20261210    clang-24   cocci
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261210    gcc-14
i386         randconfig-2001-20261210    gcc-14
i386         randconfig-2002-20261210    gcc-14
i386         randconfig-2003-20261210    gcc-14
i386         randconfig-2004-20261210    gcc-14
i386         randconfig-2005-20261210    gcc-14
i386         randconfig-2006-20261210    gcc-14
i386         randconfig-2007-20261210    gcc-14
i386         randconfig-2008-20261210    gcc-14
i386         randconfig-2009-20261210    gcc-14
i386         randconfig-2010-20261210    gcc-14
i386         randconfig-2011-20261210    gcc-14
i386         randconfig-2012-20261210    gcc-14
i386         randconfig-2100-20261210    gcc-14     cocci
i386         randconfig-2101-20261210    gcc-14     cocci
i386         randconfig-2102-20261210    gcc-14     cocci
i386         randconfig-2103-20261210    gcc-14     cocci
i386         randconfig-2104-20261210    gcc-14     cocci
i386         randconfig-2105-20261210    gcc-14     cocci
i386         randconfig-2200-20261210    gcc-12     smatch
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261210    gcc-8.5.0
loongarch    randconfig-2001-20261210    gcc-8.5.0
loongarch    randconfig-2002-20261210    clang-24
loongarch    randconfig-2003-20261210    clang-24
loongarch    randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch   randconfig-r2100-20261210    gcc-16.2.0 cocci
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k         randconfig-2000-20261210    gcc-12.5.0
m68k         randconfig-2001-20261210    gcc-12.5.0
m68k         randconfig-2200-20261210    gcc-13.5.0 smatch
microblaze               alldefconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261210    gcc-12.5.0
microblaze   randconfig-2001-20261210    gcc-12.5.0
microblaze   randconfig-2200-20261210    gcc-8.5.0  smatch
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                  ath25_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips         randconfig-2000-20261210    gcc-8.5.0
mips         randconfig-2001-20261210    gcc-8.5.0
mips         randconfig-2002-20261210    gcc-8.5.0
mips         randconfig-2200-20261210    gcc-8.5.0  smatch
nios2                 3c120_defconfig    gcc-16.2.0
nios2                    allmodconfig    clang-20
nios2                     allnoconfig    clang-24
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261210    gcc-8.5.0
nios2        randconfig-2001-20261210    gcc-8.5.0
nios2        randconfig-2002-20261210    clang-24
nios2        randconfig-2003-20261210    clang-24
nios2        randconfig-2200-20261210    gcc-11.5.0 smatch
openrisc                 allmodconfig    clang-20
openrisc                  allnoconfig    clang-24
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261210    gcc-8.5.0
openrisc     randconfig-2001-20261210    gcc-8.5.0
openrisc     randconfig-2002-20261210    gcc-8.5.0
openrisc     randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261210    clang-24   cocci
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    clang-24
parisc                   allyesconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261210    gcc-8.5.0
parisc       randconfig-2001-20261210    gcc-8.5.0
parisc       randconfig-2002-20261210    gcc-15.3.0
parisc       randconfig-2003-20261210    gcc-15.3.0
parisc       randconfig-2200-20261210    gcc-8.5.0  smatch
parisc64                    defconfig    clang-24
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    clang-24
powerpc             asp8347_defconfig    gcc-16.2.0
powerpc                icon_defconfig    gcc-16.2.0
powerpc         linkstation_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261210    gcc-10.5.0
powerpc      randconfig-2001-20261210    gcc-10.5.0
powerpc      randconfig-2002-20261210    gcc-10.5.0
powerpc      randconfig-2003-20261210    gcc-15.3.0
powerpc      randconfig-2004-20261210    gcc-15.3.0
powerpc      randconfig-2200-20261210    clang-17   smatch
powerpc64    randconfig-2000-20261210    gcc-10.5.0
powerpc64    randconfig-2001-20261210    gcc-10.5.0
powerpc64    randconfig-2002-20261210    gcc-10.5.0
powerpc64    randconfig-2003-20261210    gcc-15.3.0
powerpc64    randconfig-2004-20261210    gcc-15.3.0
powerpc64    randconfig-2200-20261210    gcc-11.5.0 smatch
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261210    gcc-13.5.0
riscv        randconfig-2001-20261210    gcc-13.5.0
riscv        randconfig-2002-20261210    gcc-13.5.0
riscv        randconfig-2003-20261210    gcc-13.5.0
riscv        randconfig-2004-20261210    gcc-13.5.0
riscv        randconfig-2005-20261210    gcc-13.5.0
riscv        randconfig-2006-20261210    clang-24
riscv        randconfig-2007-20261210    clang-24
riscv        randconfig-2200-20261210    clang-24   smatch
s390                      allnoconfig    clang-24
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261210    gcc-11.5.0
s390         randconfig-2001-20261210    gcc-11.5.0
s390         randconfig-2002-20261210    gcc-11.5.0
s390         randconfig-2003-20261210    gcc-11.5.0
s390         randconfig-2004-20261210    gcc-11.5.0
s390         randconfig-2005-20261210    gcc-11.5.0
s390         randconfig-2006-20261210    clang-24
s390         randconfig-2007-20261210    clang-24
s390         randconfig-2200-20261210    clang-18   smatch
s390        randconfig-r2107-20261210    clang-24   cocci
s390        randconfig-r2108-20261210    clang-24   cocci
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    clang-24
sh                       allyesconfig    gcc-16.2.0
sh                          defconfig    gcc-14
sh           randconfig-2000-20261210    gcc-10.5.0
sh           randconfig-2001-20261210    gcc-10.5.0
sh           randconfig-2002-20261210    gcc-10.5.0
sh           randconfig-2003-20261210    gcc-10.5.0
sh           randconfig-2004-20261210    gcc-10.5.0
sh           randconfig-2005-20261210    gcc-10.5.0
sh           randconfig-2006-20261210    clang-24
sh           randconfig-2007-20261210    clang-24
sh           randconfig-2200-20261210    gcc-16.2.0 smatch
sh          randconfig-r2102-20261210    gcc-16.2.0 cocci
sparc                     allnoconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261210    gcc-11.5.0
sparc        randconfig-2001-20261210    gcc-11.5.0
sparc        randconfig-2002-20261210    clang-17
sparc        randconfig-2003-20261210    clang-17
sparc        randconfig-2200-20261210    gcc-12.5.0 smatch
sparc       randconfig-r2101-20261210    gcc-16.2.0 cocci
sparc64                  allmodconfig    clang-20
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261210    gcc-11.5.0
sparc64      randconfig-2001-20261210    gcc-11.5.0
sparc64      randconfig-2002-20261210    clang-17
sparc64      randconfig-2003-20261210    clang-17
sparc64      randconfig-2200-20261210    clang-24   smatch
um                        allnoconfig    clang-24
um                       allyesconfig    gcc-16.2.0
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261210    gcc-11.5.0
um           randconfig-2001-20261210    gcc-11.5.0
um           randconfig-2002-20261210    clang-17
um           randconfig-2003-20261210    clang-17
um           randconfig-2200-20261210    clang-24   smatch
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261210    gcc-14
x86_64       randconfig-2001-20261210    gcc-14
x86_64       randconfig-2002-20261210    gcc-14
x86_64       randconfig-2003-20261210    gcc-14
x86_64       randconfig-2004-20261210    gcc-14
x86_64       randconfig-2005-20261210    gcc-14
x86_64       randconfig-2006-20261210    clang-22
x86_64       randconfig-2007-20261210    clang-22
x86_64       randconfig-2008-20261210    clang-22
x86_64       randconfig-2009-20261210    clang-22
x86_64       randconfig-2010-20261210    clang-22
x86_64       randconfig-2011-20261210    clang-22
x86_64       randconfig-2100-20261210    clang-22   cocci
x86_64       randconfig-2101-20261210    clang-22   cocci
x86_64       randconfig-2102-20261210    clang-22   cocci
x86_64       randconfig-2103-20261210    clang-22   cocci
x86_64       randconfig-2104-20261210    clang-22   cocci
x86_64       randconfig-2105-20261210    clang-22   cocci
x86_64       randconfig-2200-20261210    gcc-14     smatch
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-23
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-23
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    clang-23
x86_64                   rhel-9.4-ltp    gcc-14
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-24
xtensa                   allyesconfig    clang-20
xtensa       randconfig-2000-20261210    gcc-16.2.0
xtensa       randconfig-2001-20261210    gcc-16.2.0
xtensa       randconfig-2002-20261210    clang-17
xtensa       randconfig-2003-20261210    clang-17
xtensa       randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261210    gcc-16.2.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
