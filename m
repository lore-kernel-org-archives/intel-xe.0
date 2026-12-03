Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6947D606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 10:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cI6uvgXr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DF591125AC;
	Thu,  3 Dec 2026 10:22:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C06501125AC
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 10:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796293317; x=1827829317;
 h=date:from:to:cc:subject:message-id;
 bh=gla55pOwgHJTB5U21hXXEdAqYUr34qrNY0xCOQbBIzU=;
 b=cI6uvgXrdBy0yG9CmAlL0HRLqg8Dw8vL+E07wzTBMRfU7BSbb3HHFB79
 Sv1ZC9IWjihFdSIZvoVhiJIxVYz5Ur0KyISuX93b4oRWxrZ6C4KL2tf8O
 GtHLikEyDRa/aHufTSzCoLndPoy3zgDhJrBIj50mYWkkzbVJmX7p7xFux
 6y0/5ogGrm2JDxXDSgm2g43YEreWkWNDTGwcF1ToXvHJ5m2XWQZL4bq6p
 mPnxRSjXk0lpYYhSCq8wZRkoijdBhlycJU0faIP7J0+LbNP5PKnG32jmt
 zRQ6qkZLWBtqg16WdItBtwL4x1om7k7vN87BGmIatW0x1Y1z8OIV6tDxY A==;
X-CSE-ConnectionGUID: MIxUMgKLSTy2dMUep03Rgw==
X-CSE-MsgGUID: PV+wu+TfSZ6pCxU978S2yA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150849"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5150849"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:21:57 -0800
X-CSE-ConnectionGUID: TmZVx3YURoe/M+Zlq4TVdQ==
X-CSE-MsgGUID: FxXQF5AfR3StjdhHDa55Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13911146"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1)
 ([10.211.93.152])
 by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 02:21:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZ3wn-000000003fu-0WZ1;
 Thu, 03 Dec 2026 10:21:53 +0000
Date: Thu, 03 Dec 2026 11:21:19 +0100
From: kernel test robot <lkp@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, intel-xe@lists.freedesktop.org,
 Arvind Yadav <arvind.yadav@intel.com>
Subject: [drm-xe:drm-xe-next 2/3]
 drivers/gpu/drm/xe/xe_debugfs.c:124:3: warning: misleading indentation;
 statement is not part of the previous 'if'
Message-ID: <20261203111901.XsHwVygi-lkp@intel.com>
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   9aebc8e322508d912451d9904b124bad09fa8dae
commit: b2d368d1b266e6a4d0e0b400106847e8b4100c1f [2/3] drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in
config: s390-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203111901.XsHwVygi-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203111901.XsHwVygi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203111901.XsHwVygi-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/xe/xe_debugfs.c:124:3: warning: misleading indentation; statement is not part of the previous 'if' [-Wmisleading-indentation]
     124 |                 return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
         |                 ^
   drivers/gpu/drm/xe/xe_debugfs.c:120:2: note: previous statement is here
     120 |         if (pfn == 0)
         |         ^
   1 warning generated.


vim +/if +124 drivers/gpu/drm/xe/xe_debugfs.c

    98	
    99	static ssize_t inject_mempage_offline_trigger(struct file *f,
   100						      const char __user *ubuf,
   101						      size_t size, loff_t *pos)
   102	{
   103		struct xe_device *xe = file_inode(f)->i_private;
   104		struct xe_tile *tile = xe_device_get_root_tile(xe);
   105		struct xe_vram_region *vr = tile->mem.vram;
   106		u64 pfn;
   107		int ret;
   108	
   109		if (!vr)
   110			return -ENODEV;
   111	
   112		ret = kstrtou64_from_user(ubuf, size, 0, &pfn);
   113		if (ret)
   114			return ret;
   115	
   116		if (!xe_fault_mempage_offline())
   117			return size;
   118	
   119		xe_warn(xe, "Page offlining test interface accessed. Notice: Offlined or reserved memory pages cannot be reclaimed dynamically. A driver rebind (unbind and bind loop) is required post-test to clean up.\n");
   120		if (pfn == 0)
   121			return xe_ttm_vram_inject_fault(xe) ?: size;
   122	
   123		/* User provided PFN - convert to DPA and inject */
 > 124			return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
   125	}
   126	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
