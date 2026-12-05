Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDAC606A69A
	for <intel-xe@archiver.kernel.org>; Sat,  5 Dec 2026 09:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DAimzlfc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4038410E2C7;
	Sat,  5 Dec 2026 09:56:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D59DB10E2C7;
 Sat,  5 Dec 2026 09:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796464561; x=1828000561;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=DHA1eGK2GOEsX6XJHm0Rd7tn89eWamEFM/Pzrn8Z4hw=;
 b=DAimzlfcC6plFqva3JCs72ezshOHWgZS7/2kkO75/x6ZvodCKx0HfYY4
 Yg0C6nbtCkPOLRa79RrlnlHImdzzz/EgOxoM0TYhN9gHqltRLInUPntMx
 ZtVtV3JixW2arXmQNrLW/hNVRtFHVEjb75DoE1TSVdFffvN93W+c0r0NT
 WZtsIktMASu6FU7VAF0x85XyjKoakaQn4j87v/TyyxhVMARsghk2QHfaI
 xS4H8OFcQIv0wE041wh6IANgPcapy/AFtrrDdLlG9gAf8TI3nydgFko1B
 BhQ6c861mKRHc92AeNNcyle0VEUOP3QC4k9VV2X2E0oXg9sPwrfje+e3A Q==;
X-CSE-ConnectionGUID: Md/uUaHwRlOjGeM262BROQ==
X-CSE-MsgGUID: iEKiRfEcRi+IGe46W59OCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457045"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457045"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: 2evZvCyiSw626mXqoOxB2w==
X-CSE-MsgGUID: WHEbuce+TrqmQe0Unp7ZmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169171"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZmUm-00000001m1q-45kE;
 Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:31 +0800
From: kernel test robot <lkp@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: oe-kbuild-all@lists.linux.dev, jani.nikula@intel.com
Subject: Re: [PATCH 4/8] drm/intel-display: introduce new kernel module for
 Intel display
Message-ID: <20261205061118.wPbQLc5V-lkp@intel.com>
References: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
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

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 510efc2b4932f99250fd283990d633498e301ce2]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-Enable-unclaimed-register-detection-on-xe-for-pre-LNL/20261203-153053
base:   510efc2b4932f99250fd283990d633498e301ce2
patch link:    https://lore.kernel.org/r/89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula%40intel.com
patch subject: [PATCH 4/8] drm/intel-display: introduce new kernel module for Intel display
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261205/20261205061118.wPbQLc5V-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205061118.wPbQLc5V-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205061118.wPbQLc5V-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   drivers/gpu/drm/i915/display/intel_rom.c: In function 'pci_free':
   drivers/gpu/drm/i915/display/intel_rom.c:88:9: error: implicit declaration of function 'pci_unmap_rom' [-Werror=implicit-function-declaration]
      88 |         pci_unmap_rom(rom->pdev, rom->oprom);
         |         ^~~~~~~~~~~~~
   drivers/gpu/drm/i915/display/intel_rom.c: In function 'intel_rom_pci':
   drivers/gpu/drm/i915/display/intel_rom.c:101:22: error: implicit declaration of function 'pci_map_rom'; did you mean 'pcie_caps_reg'? [-Werror=implicit-function-declaration]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                      ^~~~~~~~~~~
         |                      pcie_caps_reg
>> drivers/gpu/drm/i915/display/intel_rom.c:101:20: warning: assignment to 'void *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                    ^
   cc1: some warnings being treated as errors
--
   drivers/gpu/drm/i915/display/intel_display_device.c: In function 'probe_gmdid_display':
>> drivers/gpu/drm/i915/display/intel_display_device.c:1534:16: error: implicit declaration of function 'pci_iomap_range'; did you mean 'pcim_iomap_range'? [-Werror=implicit-function-declaration]
    1534 |         addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
         |                ^~~~~~~~~~~~~~~
         |                pcim_iomap_range
>> drivers/gpu/drm/i915/display/intel_display_device.c:1534:14: warning: assignment to 'void *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
    1534 |         addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
         |              ^
>> drivers/gpu/drm/i915/display/intel_display_device.c:1542:9: error: implicit declaration of function 'pci_iounmap'; did you mean 'pcim_iounmap'? [-Werror=implicit-function-declaration]
    1542 |         pci_iounmap(pdev, addr);
         |         ^~~~~~~~~~~
         |         pcim_iounmap
   cc1: some warnings being treated as errors


vim +1534 drivers/gpu/drm/i915/display/intel_display_device.c

69d439818fe501e Matt Roper  2023-05-23  1524  
12e6f6dc78e4f4a Matt Roper  2023-05-23  1525  static const struct intel_display_device_info *
1a6330df069f90b Jani Nikula 2024-11-11  1526  probe_gmdid_display(struct intel_display *display, struct intel_display_ip_ver *ip_ver)
12e6f6dc78e4f4a Matt Roper  2023-05-23  1527  {
1a6330df069f90b Jani Nikula 2024-11-11  1528  	struct pci_dev *pdev = to_pci_dev(display->drm->dev);
fdf531b80345aa0 Jani Nikula 2024-05-22  1529  	struct intel_display_ip_ver gmd_id;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1530  	void __iomem *addr;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1531  	u32 val;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1532  	int i;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1533  
d1dc0c08e251728 Jani Nikula 2026-05-05 @1534  	addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
12e6f6dc78e4f4a Matt Roper  2023-05-23  1535  	if (!addr) {
1a6330df069f90b Jani Nikula 2024-11-11  1536  		drm_err(display->drm,
1a6330df069f90b Jani Nikula 2024-11-11  1537  			"Cannot map MMIO BAR to read display GMD_ID\n");
ae6daede02d2a31 Jani Nikula 2024-05-22  1538  		return NULL;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1539  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1540  
12e6f6dc78e4f4a Matt Roper  2023-05-23  1541  	val = ioread32(addr);
12e6f6dc78e4f4a Matt Roper  2023-05-23 @1542  	pci_iounmap(pdev, addr);
12e6f6dc78e4f4a Matt Roper  2023-05-23  1543  
bf9e1bdaf125f8a Jani Nikula 2023-08-04  1544  	if (val == 0) {
1a6330df069f90b Jani Nikula 2024-11-11  1545  		drm_dbg_kms(display->drm, "Device doesn't have display\n");
ae6daede02d2a31 Jani Nikula 2024-05-22  1546  		return NULL;
bf9e1bdaf125f8a Jani Nikula 2023-08-04  1547  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1548  
08b970ab01c94e9 Uma Shankar 2026-02-05  1549  	gmd_id.ver = REG_FIELD_GET(GMD_ID_DISPLAY_ARCH_MASK, val);
08b970ab01c94e9 Uma Shankar 2026-02-05  1550  	gmd_id.rel = REG_FIELD_GET(GMD_ID_DISPLAY_RELEASE_MASK, val);
08b970ab01c94e9 Uma Shankar 2026-02-05  1551  	gmd_id.step = REG_FIELD_GET(GMD_ID_DISPLAY_STEP, val);
12e6f6dc78e4f4a Matt Roper  2023-05-23  1552  
fdf531b80345aa0 Jani Nikula 2024-05-22  1553  	for (i = 0; i < ARRAY_SIZE(gmdid_display_map); i++) {
fdf531b80345aa0 Jani Nikula 2024-05-22  1554  		if (gmd_id.ver == gmdid_display_map[i].ver &&
fdf531b80345aa0 Jani Nikula 2024-05-22  1555  		    gmd_id.rel == gmdid_display_map[i].rel) {
fdf531b80345aa0 Jani Nikula 2024-05-22  1556  			*ip_ver = gmd_id;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1557  			return gmdid_display_map[i].display;
fdf531b80345aa0 Jani Nikula 2024-05-22  1558  		}
fdf531b80345aa0 Jani Nikula 2024-05-22  1559  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1560  
1a6330df069f90b Jani Nikula 2024-11-11  1561  	drm_err(display->drm,
1a6330df069f90b Jani Nikula 2024-11-11  1562  		"Unrecognized display IP version %d.%02d; disabling display.\n",
fdf531b80345aa0 Jani Nikula 2024-05-22  1563  		gmd_id.ver, gmd_id.rel);
ae6daede02d2a31 Jani Nikula 2024-05-22  1564  	return NULL;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1565  }
12e6f6dc78e4f4a Matt Roper  2023-05-23  1566  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
