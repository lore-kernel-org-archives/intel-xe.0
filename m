Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4BA606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 15:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RXKuR3Cc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E138D10EB80;
	Thu, 24 Dec 2026 15:15:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8315E10E69A
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 15:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798125352; x=1829661352;
 h=date:from:to:cc:subject:message-id;
 bh=OUTPgjXvMqdRMO9muk+nrRL8XBqPc+4Jr3myjHaipdk=;
 b=RXKuR3CcoDx9wlFYnfgAlnij+JpnlktVUheYFQvBarlzaukyPyE58bKM
 YQUt5P6MGRYo+uIva6cSur6EGLe3+x0MXc1zlSxA238lyaSKx3DF3CDQE
 RNdh9JgTntx7zra1MzViwWu1vxjY0w6qm8cQ3X3yKoMxukX+jciTp4/bc
 DYq8njorY5MYTAlMNHLVWwc//b2b7079lfIucvC6JhikH8tAYGrC3q/dy
 PivuOTm2eK2ctYr1bx9MCXUS0tjvEhUS/17sjxo+0IQ+gcHL2TQBzd56L
 ioCSR2vkJsE54Gkgl32sbs8tmAffrFiA2ILk7jctFQIHNo87N47PXeKkS A==;
X-CSE-ConnectionGUID: bim3uP30TDqZttUYZXNIIA==
X-CSE-MsgGUID: UW4fjgvfQFuPcKEDwemL8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7232043"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7232043"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 07:15:52 -0800
X-CSE-ConnectionGUID: 4B00BsYkQQSQ7zuf3KrJdw==
X-CSE-MsgGUID: SGLm7oU9Q86ECoYHr4IWeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19455295"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by orviesa006.jf.intel.com with ESMTP; 24 Dec 2026 07:15:51 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xgkXk-000000008Zv-32Kt;
 Thu, 24 Dec 2026 15:15:48 +0000
Date: Thu, 24 Dec 2026 23:15:10 +0800
From: kernel test robot <lkp@intel.com>
To: Gustavo Sousa <gustavo.sousa@intel.com>
Cc: intel-xe@lists.freedesktop.org
Subject: [drm-xe:drm-xe-next] BUILD SUCCESS WITH WARNING
 98209c0af1b6728dbf0f9092b0c970016ad9faaf
Message-ID: <20261224231510.u9BYxxuL-lkp@intel.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
branch HEAD: 98209c0af1b6728dbf0f9092b0c970016ad9faaf  drm/xe/xe3p: Interpret resource copy fuse as mask of sub-copies

Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261203103339.QKWQS3oC-lkp@intel.com

    drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]

Warning ids grouped by kconfigs:

recent_errors
|-- riscv-randconfig-2006-20261223
|   `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false
`-- s390-randconfig-2007-20261224
    `-- drivers-gpu-drm-xe-xe_configfs.c:warning:result-of-comparison-of-constant-with-expression-of-type-u32-(aka-unsigned-int-)-is-always-false

elapsed time: 2923m

configs tested: 39
configs skipped: 5

tested configs:
arc          randconfig-2001-20261223    gcc-8.5.0
arc          randconfig-2002-20261223    gcc-11.5.0
arc          randconfig-2005-20261223    gcc-13.5.0
arc          randconfig-2200-20261223    gcc-13.5.0 smatch
csky        randconfig-r2301-20261224    gcc-9.5.0  sparse
i386         randconfig-2300-20261223    clang-23   sparse
i386         randconfig-2300-20261224    clang-23   sparse
i386         randconfig-2301-20261223    gcc-14     sparse
i386         randconfig-2301-20261224    clang-23   sparse
i386         randconfig-2302-20261223    gcc-14     sparse
i386         randconfig-2302-20261224    clang-23   sparse
m68k        randconfig-r2300-20261224    gcc-14.4.0 sparse
m68k        randconfig-r2303-20261224    gcc-12.5.0 sparse
microblaze  randconfig-r2300-20261223    gcc-8.5.0  sparse
mips         randconfig-2000-20261223    gcc-13.5.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2002-20261223    gcc-8.5.0
mips        randconfig-r2305-20261224    gcc-15.3.0 sparse
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2001-20261223    gcc-13.5.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
riscv        randconfig-2006-20261223    clang-24
riscv        randconfig-2006-20261224    gcc-13.5.0
riscv        randconfig-2007-20261223    clang-24
riscv        randconfig-2007-20261224    clang-24
riscv       randconfig-r2304-20261224    clang-17   sparse
s390         randconfig-2006-20261223    gcc-14.4.0
s390         randconfig-2006-20261224    gcc-9.5.0
s390         randconfig-2007-20261223    gcc-12.5.0
s390         randconfig-2007-20261224    clang-18
sh           randconfig-2006-20261224    gcc-12.5.0
sh           randconfig-2007-20261224    gcc-10.5.0
sparc64     randconfig-r2302-20261223    clang-24   sparse
um           randconfig-2200-20261223    clang-24   smatch
x86_64       randconfig-2200-20261223    gcc-14     smatch
x86_64       randconfig-2300-20261224    clang-23   sparse
x86_64       randconfig-2301-20261224    gcc-14     sparse
x86_64       randconfig-2302-20261224    clang-23   sparse
xtensa       randconfig-2200-20261223    gcc-15.3.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
