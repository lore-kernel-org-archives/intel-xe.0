Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A5A606A31A
	for <intel-xe@archiver.kernel.org>; Sun, 20 Dec 2026 17:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AK1hW5cK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56E4510EC39;
	Sun, 20 Dec 2026 17:56:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8125D10EC39
 for <intel-xe@lists.freedesktop.org>; Sun, 20 Dec 2026 17:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797789391; x=1829325391;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=MTbOIcMb1bh20aMFw/GsZIRK46rn50nF82p1R7fq/u4=;
 b=AK1hW5cK8v25fZTgBQat1HFerzZGLqRzcwDwBGxS8AbwQ36uYICsk9hD
 SD1lDkL0oFjac51qKh0KHt/YbD3sVO3gM0TTu3+p+PZxYDpQBU50SOK81
 EyyJqpfu/huyX441CacB9GvRfaPuUIgn0BihVu3GignSQe+Ulk2cBpDl1
 1A/OC0Gz7Ix/iSZDXmZZGTAbiQgbols9OyzuGxLvR6NCsGRFQVNF67unO
 wwceHin7Cd6m5AHXJEiBmnQeZtYuB9t7IGr5XH47xary8IPn5fVNHAjco
 CdDz/Ua8C1wa0S4if55NVbphSNm3GwAz66HcbaBhuMQUweKfN/BHSqnmg g==;
X-CSE-ConnectionGUID: 29ctLCqUStO/hFcBM1P+Eg==
X-CSE-MsgGUID: FwTnlMnxT1G2ZN+FgtRvlw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="206235"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="206235"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 09:56:31 -0800
X-CSE-ConnectionGUID: jtBcKiXsT/+mJmTf7QeTcA==
X-CSE-MsgGUID: nNzyf8dqSJCaszSnnArI8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; d="scan'208";a="18802008"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by fmviesa007.fm.intel.com with ESMTP; 20 Dec 2026 09:56:29 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xfL90-000000000lb-334g;
 Sun, 20 Dec 2026 17:56:26 +0000
Date: Mon, 21 Dec 2026 01:55:46 +0800
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Hellstr=C3=B6m"?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next-fixes] BUILD SUCCESS
 364c28ac3339f03c87cea4f22a672d9f45cb8a4e
Message-ID: <20261221015546.9rBe7EnW-lkp@intel.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next-fixes
branch HEAD: 364c28ac3339f03c87cea4f22a672d9f45cb8a4e  drm/xe/ras: Skip page offline processing if page offline policy is disabled

elapsed time: 4368m

configs tested: 169
configs skipped: 1

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha       randconfig-r2105-20261218    gcc-12.5.0 cocci
alpha       randconfig-r2106-20261218    gcc-8.5.0  cocci
alpha       randconfig-r2302-20261218    gcc-8.5.0  sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-10.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2002-20261218    gcc-10.5.0
arc          randconfig-2003-20261218    gcc-12.5.0
arc          randconfig-2004-20261218    gcc-10.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2006-20261218    gcc-8.5.0
arc          randconfig-2007-20261218    gcc-8.5.0
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2109-20261218    gcc-15.3.0 cocci
arc         randconfig-r2305-20261218    gcc-9.5.0  sparse
arm                         defconfig    clang-20
arm                  ixp4xx_defconfig    gcc-16.2.0
arm          randconfig-2000-20261218    clang-17
arm          randconfig-2001-20261218    gcc-8.5.0
arm          randconfig-2002-20261218    clang-19
arm          randconfig-2003-20261218    gcc-14.4.0
arm          randconfig-2004-20261218    clang-23
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261218    clang-24
arm         randconfig-r2108-20261218    clang-24   cocci
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-24
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261218    gcc-13.5.0
arm64        randconfig-2003-20261218    gcc-8.5.0
arm64        randconfig-2004-20261218    gcc-13.5.0
arm64        randconfig-2005-20261218    gcc-8.5.0
arm64        randconfig-2006-20261218    gcc-13.5.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64       randconfig-r2101-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2103-20261218    gcc-11.5.0 cocci
arm64       randconfig-r2104-20261218    gcc-9.5.0  cocci
csky                        defconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261218    gcc-12.5.0
csky         randconfig-2002-20261218    gcc-14.4.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2303-20261218    gcc-16.2.0 sparse
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261218    clang-24
hexagon      randconfig-2001-20261218    clang-20
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261218    clang-17
hexagon     randconfig-r2100-20261218    clang-24   cocci
hexagon     randconfig-r2102-20261218    clang-17   cocci
i386                        defconfig    clang-23
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261218    gcc-14
i386         randconfig-2002-20261218    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261218    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261218    clang-23
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261218    clang-23
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2200-20261218    gcc-14     smatch
i386        randconfig-r2109-20261218    gcc-14     cocci
i386        randconfig-r2111-20261218    clang-23   cocci
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-16.2.0
loongarch    randconfig-2001-20261218    gcc-16.2.0
loongarch    randconfig-2002-20261218    clang-20
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch   randconfig-r2100-20261218    clang-24   cocci
loongarch   randconfig-r2101-20261218    clang-24   cocci
m68k                        defconfig    gcc-16.2.0
m68k               m5208evb_defconfig    gcc-16.2.0
m68k                  multi_defconfig    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k        randconfig-r2106-20261218    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261218    gcc-11.5.0 cocci
m68k                   virt_defconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2200-20261218    gcc-16.2.0 smatch
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
mips         randconfig-2200-20261218    clang-21   smatch
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261218    gcc-10.5.0
nios2        randconfig-2001-20261218    gcc-11.5.0
nios2        randconfig-2002-20261218    gcc-10.5.0
nios2        randconfig-2003-20261218    gcc-11.5.0
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2105-20261218    gcc-9.5.0  cocci
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc    randconfig-r2107-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2110-20261218    gcc-10.5.0 cocci
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261218    gcc-14.4.0
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc      randconfig-r2103-20261218    gcc-8.5.0  cocci
parisc64                    defconfig    gcc-16.2.0
powerpc              chrp32_defconfig    clang-24
powerpc         linkstation_defconfig    clang-17
powerpc              mgcoge_defconfig    clang-24
powerpc       mpc834x_itxgp_defconfig    clang-24
powerpc      randconfig-2000-20261218    gcc-15.3.0
powerpc      randconfig-2001-20261218    clang-24
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc     randconfig-r2110-20261218    clang-21   cocci
powerpc             sequoia_defconfig    clang-24
powerpc64    randconfig-2000-20261218    clang-17
powerpc64    randconfig-2001-20261218    gcc-15.3.0
powerpc64    randconfig-2002-20261218    gcc-8.5.0
riscv        randconfig-2000-20261218    clang-24
riscv        randconfig-2001-20261218    clang-20
riscv        randconfig-2002-20261218    gcc-11.5.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261218    gcc-11.5.0
riscv        randconfig-2005-20261218    clang-24
riscv        randconfig-2200-20261218    clang-17   smatch
riscv       randconfig-r2300-20261218    clang-18   sparse
s390         randconfig-2200-20261218    clang-17   smatch
sh                          defconfig    gcc-16.2.0
sh                edosk7760_defconfig    gcc-16.2.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261218    gcc-12.5.0
sh           randconfig-2002-20261218    gcc-14.4.0
sh           randconfig-2003-20261218    gcc-12.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261218    gcc-16.2.0
sh          randconfig-r2104-20261218    gcc-10.5.0 cocci
sh          randconfig-r2108-20261218    gcc-14.4.0 cocci
sh                  rsk7201_defconfig    gcc-16.2.0
sh                  rsk7203_defconfig    gcc-16.2.0
sh                   se7722_defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    gcc-14.4.0
sparc        randconfig-2001-20261218    gcc-16.2.0
sparc        randconfig-2002-20261218    gcc-16.2.0
sparc        randconfig-2003-20261218    gcc-8.5.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261218    gcc-13.5.0
sparc64      randconfig-2002-20261218    gcc-15.3.0
sparc64      randconfig-2003-20261218    clang-24
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2107-20261218    gcc-9.5.0  cocci
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-24
um           randconfig-2001-20261218    clang-24
um           randconfig-2002-20261218    gcc-13
um           randconfig-2003-20261218    clang-17
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64      randconfig-r2304-20261218    gcc-14     sparse
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261218    gcc-12.5.0
xtensa       randconfig-2001-20261218    gcc-8.5.0
xtensa       randconfig-2002-20261218    gcc-12.5.0
xtensa       randconfig-2003-20261218    gcc-10.5.0
xtensa      randconfig-r2102-20261218    gcc-8.5.0  cocci
xtensa      randconfig-r2301-20261218    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
