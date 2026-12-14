Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AC8606A32D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 16:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mpHjrnXg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED24310F76A;
	Mon, 14 Dec 2026 16:07:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8645010F76A
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 16:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797264462; x=1828800462;
 h=date:from:to:cc:subject:message-id;
 bh=kEx7KC2ywUz31h7n1Nk2dZq1//pT2Dbs5mklZ7Pkass=;
 b=mpHjrnXg1R6X/rFbv+uQPWvZahK2Z0ubW252oota05Yi/W4FfXDDU14j
 eenQCNErH76ro1z1IRdQj0zjLKhRtDb9j2CfTXExQIRhxYsKk4HJg/X+a
 wsnO6/uFAOQwXaRh1iBxYHmzGsrQQwLpd/fNKnp+gB+Nn2E7TFlRTnxi/
 ykQrn04AlJNejlkL0GTYNd7Tup8l7fJC3nutOwyopH9H+ArSoUrFFyJOM
 rIr2WlLueqy/HDKOoLvE216DQaLsYHnnmKUssLne+yRFxlUZ7ys5Wsfez
 YZGHtoVKi/mUAqOo78w+JJ3lR+0zUNe3ubDjPEXB2p9ErlfdVA6EC8kb9 g==;
X-CSE-ConnectionGUID: jTkkT/+QRNKH3MLEkfDWBQ==
X-CSE-MsgGUID: ZtGmxIUXStGf4I3VNkfmug==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="594825"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="594825"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 08:07:41 -0800
X-CSE-ConnectionGUID: MqWnFF5JQqKJQQe7OIztVw==
X-CSE-MsgGUID: oTAXC8MRQ7WABLtRqTbDWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16702489"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 08:07:40 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xd8aP-00000000HA1-3rpC;
 Mon, 14 Dec 2026 16:07:37 +0000
Date: Tue, 15 Dec 2026 00:06:50 +0800
From: kernel test robot <lkp@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD SUCCESS
 9d9f429ed638b953f817678dda9d258e2283eab7
Message-ID: <20261215000650.iFIdPN05-lkp@intel.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
branch HEAD: 9d9f429ed638b953f817678dda9d258e2283eab7  drm/xe/hwmon: Remove registration_lock

elapsed time: 4361m

configs tested: 70
configs skipped: 12

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha       randconfig-r2111-20261212    gcc-8.5.0  cocci
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    gcc-16.2.0
arc         randconfig-r2109-20261212    gcc-8.5.0  cocci
arm                       allnoconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64       randconfig-r2107-20261212    gcc-9.5.0  cocci
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
hexagon                  allmodconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
i386                      allnoconfig    gcc-16.2.0
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261213    gcc-14
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261213    gcc-14
loongarch                 allnoconfig    gcc-16.2.0
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips         randconfig-2200-20261212    clang-20   smatch
nios2                    allmodconfig    clang-20
nios2                     allnoconfig    clang-19
nios2       randconfig-r2110-20261212    gcc-11.5.0 cocci
openrisc                 allmodconfig    clang-20
openrisc                  allnoconfig    clang-19
parisc                    allnoconfig    clang-19
parisc                   allyesconfig    clang-17
powerpc                   allnoconfig    clang-19
riscv                     allnoconfig    clang-19
s390                     allmodconfig    clang-17
s390                      allnoconfig    clang-19
s390         randconfig-2200-20261212    clang-17   smatch
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    clang-19
sh                       allyesconfig    clang-17
sparc                     allnoconfig    clang-19
sparc        randconfig-2002-20261212    gcc-16.2.0
sparc        randconfig-2003-20261212    gcc-16.2.0
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc       randconfig-r2108-20261212    gcc-8.5.0  cocci
sparc64                  allmodconfig    clang-20
sparc64      randconfig-2002-20261212    gcc-13.5.0
sparc64      randconfig-2003-20261212    clang-20
um                       allmodconfig    clang-17
um                        allnoconfig    clang-19
um                       allyesconfig    gcc-16.2.0
um           randconfig-2002-20261212    gcc-14
um           randconfig-2003-20261212    clang-24
um          randconfig-r2106-20261212    gcc-14     cocci
x86_64                    allnoconfig    clang-19
x86_64                          kexec    clang-22
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    gcc-14
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa                   allyesconfig    clang-20
xtensa       randconfig-2002-20261212    gcc-14.4.0
xtensa       randconfig-2003-20261212    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
