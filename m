Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09777606A33A
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 11:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i3XsW4HZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C98EE10E3EC;
	Sun,  6 Dec 2026 11:28:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8720310E95F
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 11:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796556475; x=1828092475;
 h=date:from:to:cc:subject:message-id;
 bh=xiNzXwylq6dRDGoCPg6jpVJY4s/zBkcBq9KpYegPAJs=;
 b=i3XsW4HZP5zirlRSV1rMgR3hwL3n4ZvhdLsjhB606Nimkg8wpMIT58c0
 L0cWLNOQ5vg7Th3400WFgT50XUfz/iOnnSmXLw+NNZwT8Augt7ONpeWi9
 /e0W8iYPZ7D1m3DxweqXsPkxMmWMk5PrUd2Q74XtNfp0bpA81BSZX+Hdh
 XcCSYAYPhowujs0ZihvMHsXH4cRbZ2Vurj9QV4ckgJukQCccU5zesQUQr
 wnhTqWacPIY6wvKKm1fQ8IWOzu2Qs4vHXw1u1+CUU8vcBWQZpWe6t8aCL
 YpaQVa7KQnSRaSiVpX/+7M+SzrfLbxVkgm3fEpbChNomrG3tfMkLW7IcR w==;
X-CSE-ConnectionGUID: ddeQnnyHTC+i/OTabGDWog==
X-CSE-MsgGUID: 7EM9HJp3SDa0M6adKm+kng==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384255"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384255"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: FnYOGQWeTqeaAnXBYfmhEg==
X-CSE-MsgGUID: 9YcIu1TKTkqI88QIk9yS0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498760"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1)
 ([10.211.93.152])
 by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xaAPG-000000004tC-2GYs;
 Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:20 +0100
From: kernel test robot <lkp@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 intel-xe@lists.freedesktop.org, Arvind Yadav <arvind.yadav@intel.com>
Subject: [drm-xe:drm-xe-next 1/3]
 drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of
 constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int')
 is always false
Message-ID: <20261204092810.25U3Dy0o-lkp@intel.com>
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   d7746fe25405987f3ff9e28c17474edd8ce662b6
commit: 13c06626da71b9c87587ca4af60aba9937832241 [1/3] drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
config: x86_64-randconfig-2001-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204092810.25U3Dy0o-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204092810.25U3Dy0o-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204092810.25U3Dy0o-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int') is always false [-Werror,-Wtautological-constant-out-of-range-compare]
    1223 |         if (val > MAX_JIFFY_OFFSET / HZ)
         |             ~~~ ^ ~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +1223 drivers/gpu/drm/xe/xe_configfs.c

  1211	
  1212	static ssize_t bad_page_decay_secs_store(struct config_item *item,
  1213						 const char *page, size_t len)
  1214	{
  1215		struct xe_config_group_device *dev = to_xe_config_group_device(item);
  1216		u32 val;
  1217		int ret;
  1218	
  1219		ret = kstrtou32(page, 0, &val);
  1220		if (ret)
  1221			return ret;
  1222	
> 1223		if (val > MAX_JIFFY_OFFSET / HZ)
  1224			return -EINVAL;
  1225	
  1226		guard(mutex)(&dev->lock);
  1227		if (is_bound(dev))
  1228			return -EBUSY;
  1229	
  1230		dev->config.bad_page_decay_secs = val;
  1231	
  1232		return len;
  1233	}
  1234	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
