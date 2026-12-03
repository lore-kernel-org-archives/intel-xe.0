Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1A8606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 15:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A3lzyGJo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91CD210E617;
	Thu,  3 Dec 2026 15:12:32 +0000 (UTC)
X-Greylist: delayed 433 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 15:12:24 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9774A10E74D
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 15:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796310744; x=1827846744;
 h=date:from:to:cc:subject:message-id;
 bh=ONbhtbkRwO4b/OqmOoZdw+iLm2nOVjDuo6lSTWxo4Pw=;
 b=A3lzyGJo0j5ddgjOVCSJcO/bq/giLeo1AVSyooVzeoC01frDhOJHsZy9
 Y/6fewi0GzGCB6AaBVFGm1FQX6z2Z6zXmuCrCQ+iDrHSr/n+UcwLYT0Kf
 tOZpuXFiSWGEhgBGIWiWQ2Fq+W80RPhuRKmpc96RsHTciqAc8FPqORkX0
 nqQCAIpii7uiaPbXLcX9qC78zXzkPo3Sn/fajTU6+/CMcBPWI45FkBPtC
 scRFSej1pnSOqBDG+Cxa2xGDUgKQKxPfmy955JnwR6lJstF27Q4zOkXC6
 oTQIpAOxxZ/rtjCLeRx7e9VZqyRRRUkIAu6HG2zksMiR/Y5Y4EBHgDVjd A==;
X-CSE-ConnectionGUID: 0ryRdDhiSBa3TgfUUnjBMg==
X-CSE-MsgGUID: 8/EG9g5FTIifImQTs2zbxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="25981"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="25981"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 07:05:09 -0800
X-CSE-ConnectionGUID: Q5/17/egT5m6V4pDO4Wqhw==
X-CSE-MsgGUID: CwKrNzDjRn2FES2Mu3+JXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14068924"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1)
 ([10.211.93.152])
 by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 07:05:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZ8Mr-000000003nO-46r2;
 Thu, 03 Dec 2026 15:05:05 +0000
Date: Thu, 03 Dec 2026 16:04:49 +0100
From: kernel test robot <lkp@intel.com>
To: Badal Nilawar <badal.nilawar@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, intel-xe@lists.freedesktop.org,
 Anshuman Gupta <anshuman.gupta@intel.com>, linux-doc@vger.kernel.org
Subject: [drm-xe:drm-xe-next 4/5] htmldocs:
 Documentation/ABI/testing/sysfs-driver-intel-xe-amc:1: WARNING: Definition
 list ends without a blank line; unexpected unindent. [docutils]
Message-ID: <20261203160326.de2YUA8C-lkp@intel.com>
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
commit: a7203f33910e05f4824bd06a172655563e0be6e5 [4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261203/20261203160326.de2YUA8C-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203160326.de2YUA8C-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Using alabaster theme
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
>> Documentation/ABI/testing/sysfs-driver-intel-xe-amc:1: WARNING: Definition list ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:387: WARNING: Duplicate C declaration, also defined at driver-api/basics:436.
   Declaration is '.. c:function:: unsigned int jiffies_to_msecs (const unsigned long j)'. [duplicate_declaration.c]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:410: WARNING: Duplicate C declaration, also defined at driver-api/basics:453.


vim +1 Documentation/ABI/testing/sysfs-driver-intel-xe-amc

   > 1	What:		/sys/bus/pci/drivers/xe/.../amc_alert_reason

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
