Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5BF606A31C
	for <intel-xe@archiver.kernel.org>; Sat, 28 Nov 2026 22:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bDOc3rJO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7813010E54A;
	Sat, 28 Nov 2026 22:00:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D14D10E54A
 for <intel-xe@lists.freedesktop.org>; Sat, 28 Nov 2026 22:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795903222; x=1827439222;
 h=date:from:to:cc:subject:message-id;
 bh=ww7BIwP8mnjaOt3Ie7/kxAZ8Gs1W1Q9tybtqG0dI+w0=;
 b=bDOc3rJOiw7t/szY95bsOWvk8M42B6zrTkQeBKvLSaXYBhhRi627+stp
 wk87qWsNBOsBY0i/vourdPnV3C/2Xw90F9U7MpeAzSr6FU3j3MrKMR3A4
 HeCGM/vhBFEEfvl3rLllCR5HOZCum0JYzHTDrmmuvkzJlpO63htkcrcpC
 SKjBMy5ohPtcJ/BEL7hSiBtq1+FgMSpt/pejqlB1xnL51APGrf0wyfr8R
 TKEN3fbGQsdONdzBZPulbiZcpTLpEuqJ7xmWxGY/DPzeoG4PI6cBvxXl4
 hW7OFyHrcllv0eiLpv9Mw6exUBMeyocdbtHUJt1uGdubqSGSqPq6fgE24 w==;
X-CSE-ConnectionGUID: tvi5Kd6/TamwP2TpuQn1NQ==
X-CSE-MsgGUID: jzoBVxDZTeOHPCJAVdJ6Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4767152"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4767152"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 14:00:21 -0800
X-CSE-ConnectionGUID: oABB+z/OQRSwdByo3Qj8sw==
X-CSE-MsgGUID: 6AqSiH1RSt+5Xeg1qf5iBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; d="scan'208";a="13222954"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa010.fm.intel.com with ESMTP; 28 Nov 2026 14:00:20 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xXQSv-00000001Y1t-1AqA;
 Sat, 28 Nov 2026 22:00:17 +0000
Date: Sun, 29 Nov 2026 05:59:45 +0800
From: kernel test robot <lkp@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD SUCCESS
 3f014c7702dd9d2f9b5e64b73f75af4aa2f64b01
Message-ID: <20261129055945.dtYMRz07-lkp@intel.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
branch HEAD: 3f014c7702dd9d2f9b5e64b73f75af4aa2f64b01  drm/xe/ras: Add SIGID logging for fabric errors

elapsed time: 2935m

configs tested: 115
configs skipped: 0

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2200-20261126    gcc-9.5.0  smatch
arc          randconfig-2000-20261127    gcc-14.4.0
arc          randconfig-2001-20261127    gcc-16.2.0
arc          randconfig-2002-20261127    gcc-14.4.0
arc          randconfig-2003-20261127    gcc-12.5.0
arc          randconfig-2004-20261127    gcc-14.4.0
arc          randconfig-2005-20261127    gcc-16.2.0
arc          randconfig-2200-20261126    gcc-8.5.0  smatch
arm          randconfig-2000-20261126    gcc-8.5.0
arm          randconfig-2001-20261126    gcc-11.5.0
arm          randconfig-2002-20261126    gcc-13.5.0
arm          randconfig-2200-20261126    gcc-8.5.0  smatch
arm         randconfig-r2101-20261126    gcc-14.4.0 cocci
arm64        randconfig-2000-20261126    clang-24
arm64        randconfig-2001-20261126    clang-20
arm64        randconfig-2002-20261126    clang-24
arm64       randconfig-r2100-20261126    clang-24   cocci
csky         randconfig-2200-20261126    gcc-13.5.0 smatch
hexagon      randconfig-2200-20261127    clang-24   smatch
i386         randconfig-2000-20261126    clang-22
i386         randconfig-2001-20261126    clang-22
i386         randconfig-2002-20261126    clang-22
i386         randconfig-2003-20261126    gcc-14
i386         randconfig-2004-20261126    clang-22
i386         randconfig-2005-20261126    clang-22
i386         randconfig-2200-20261126    gcc-14     smatch
loongarch    randconfig-2000-20261126    gcc-12.5.0
loongarch    randconfig-2000-20261127    clang-24
loongarch    randconfig-2001-20261127    gcc-15.3.0
loongarch    randconfig-2200-20261126    gcc-14.4.0 smatch
m68k         randconfig-2200-20261127    gcc-9.5.0  smatch
m68k        randconfig-r2102-20261126    gcc-11.5.0 cocci
microblaze   randconfig-2200-20261126    gcc-9.5.0  smatch
mips         randconfig-2000-20261126    gcc-8.5.0
mips         randconfig-2000-20261127    gcc-8.5.0
mips         randconfig-2001-20261126    gcc-15.3.0
mips         randconfig-2001-20261127    clang-24
mips         randconfig-2002-20261126    gcc-9.5.0
mips         randconfig-2002-20261127    gcc-16.2.0
mips         randconfig-2200-20261126    gcc-15.3.0 smatch
nios2        randconfig-2000-20261126    gcc-11.5.0
nios2        randconfig-2000-20261127    gcc-10.5.0
nios2        randconfig-2001-20261126    gcc-9.5.0
nios2        randconfig-2001-20261127    gcc-11.5.0
nios2        randconfig-2200-20261126    gcc-9.5.0  smatch
openrisc     randconfig-2000-20261126    gcc-16.2.0
openrisc     randconfig-2000-20261127    gcc-10.5.0
openrisc     randconfig-2001-20261126    gcc-13.5.0
openrisc     randconfig-2001-20261127    gcc-12.5.0
openrisc     randconfig-2002-20261126    gcc-16.2.0
openrisc     randconfig-2002-20261127    gcc-14.4.0
openrisc     randconfig-2200-20261126    gcc-9.5.0  smatch
openrisc    randconfig-r2105-20261126    gcc-10.5.0 cocci
parisc       randconfig-2000-20261126    gcc-8.5.0
parisc       randconfig-2000-20261127    gcc-16.2.0
parisc       randconfig-2001-20261126    gcc-8.5.0
parisc       randconfig-2001-20261127    gcc-8.5.0
parisc       randconfig-2200-20261126    gcc-15.3.0 smatch
powerpc      randconfig-2000-20261126    clang-24
powerpc      randconfig-2000-20261127    gcc-8.5.0
powerpc      randconfig-2001-20261126    clang-17
powerpc      randconfig-2001-20261127    gcc-9.5.0
powerpc      randconfig-2002-20261126    clang-24
powerpc      randconfig-2002-20261127    gcc-15.3.0
powerpc      randconfig-2200-20261126    clang-24   smatch
powerpc64    randconfig-2000-20261127    gcc-8.5.0
powerpc64    randconfig-2001-20261127    gcc-15.3.0
powerpc64    randconfig-2002-20261127    clang-24
powerpc64    randconfig-2200-20261127    gcc-15.3.0 smatch
riscv        randconfig-2000-20261127    clang-17
riscv        randconfig-2001-20261127    gcc-13.5.0
riscv        randconfig-2002-20261127    clang-24
riscv        randconfig-2003-20261127    gcc-8.5.0
riscv        randconfig-2004-20261126    gcc-10.5.0
riscv        randconfig-2004-20261127    clang-24
riscv        randconfig-2005-20261127    gcc-9.5.0
riscv        randconfig-2200-20261126    gcc-8.5.0  smatch
s390         randconfig-2000-20261126    clang-18
s390         randconfig-2001-20261126    gcc-8.5.0
s390         randconfig-2002-20261126    clang-24
s390         randconfig-2003-20261126    clang-18
s390         randconfig-2004-20261126    gcc-10.5.0
s390         randconfig-2005-20261126    clang-21
s390         randconfig-2200-20261126    gcc-16.2.0 smatch
sh           randconfig-2000-20261126    gcc-16.2.0
sh           randconfig-2001-20261126    gcc-13.5.0
sh           randconfig-2002-20261126    gcc-11.5.0
sh           randconfig-2003-20261126    gcc-9.5.0
sh           randconfig-2004-20261126    gcc-16.2.0
sh           randconfig-2005-20261126    gcc-16.2.0
sh           randconfig-2200-20261126    gcc-16.2.0 smatch
sparc        randconfig-2000-20261127    gcc-8.5.0
sparc        randconfig-2001-20261127    gcc-8.5.0
sparc        randconfig-2200-20261126    gcc-13.5.0 smatch
sparc64      randconfig-2000-20261127    clang-24
sparc64      randconfig-2001-20261127    gcc-13.5.0
sparc64      randconfig-2200-20261127    clang-20   smatch
um           randconfig-2000-20261127    gcc-13
um           randconfig-2001-20261127    clang-24
um           randconfig-2200-20261126    gcc-12     smatch
um          randconfig-r2104-20261126    gcc-14     cocci
x86_64       randconfig-2000-20261126    clang-22
x86_64       randconfig-2001-20261126    gcc-14
x86_64       randconfig-2002-20261126    clang-22
x86_64       randconfig-2004-20261126    clang-22
x86_64       randconfig-2005-20261126    clang-22
x86_64       randconfig-2100-20261127    clang-22   cocci
x86_64       randconfig-2101-20261127    gcc-14     cocci
x86_64       randconfig-2102-20261127    clang-22   cocci
x86_64       randconfig-2103-20261127    gcc-14     cocci
x86_64       randconfig-2104-20261127    clang-22   cocci
x86_64       randconfig-2105-20261127    clang-22   cocci
x86_64       randconfig-2200-20261126    clang-22   smatch
x86_64      randconfig-r2103-20261126    gcc-14     cocci
xtensa       randconfig-2200-20261126    gcc-11.5.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
