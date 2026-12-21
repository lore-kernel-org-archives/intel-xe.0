Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB02606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yk47IWne
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9721510F4C4;
	Mon, 21 Dec 2026 09:45:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B5BB10E8CF
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846295; x=1829382295;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ckNtt93KUMKLAoaaauCxTsSarqnrUqSOMA16dFUPyOM=;
 b=Yk47IWneTSiPGD6Sb2iZ+HZ0HDbBtrMwr63c0jFZUwaQaiYrjLzNuL8H
 PlQ02i624P9hIag4idcFFrvLt0QFWjipynNJwQ/RBBCafDwX1dv8PcfUE
 yrkW/bALIWXaPKXUltGLEU8R9twUaheau9vgnlCGA/vtSY3DNZEoodDFI
 +D08saBcqFNGA/4LkFtqBSUi4Mh/v4JiIEs864dTfAKXBQWuhOyUflcbd
 GpmF64ta3IWNNQXl79o6H0g9aSsC/P3SMrub+m36GvumOC0BZzEVrW1yp
 971gzEGL8XgK41AY7LGLSMZyxnU775W6L01soStupDlqPK7LS0655rv+y A==;
X-CSE-ConnectionGUID: Udf8xgKTSS6vDPsyuMUUhQ==
X-CSE-MsgGUID: RcvYoa4MRWG6NL/0Ko3etg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6950780"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6950780"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:44:54 -0800
X-CSE-ConnectionGUID: jwnbsD7JQq2lIXqFz0ztcQ==
X-CSE-MsgGUID: WQHxiVh3Ra+AjsffOuWwBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18778744"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:44:53 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com, rodrigo.vivi@intel.com,
 soham.purkait@intel.com
Subject: [PATCH 0/4] Add support for fw version
Date: Mon, 21 Dec 2026 15:14:40 +0530
Message-ID: <20261221094440.3418509-6-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series prints the IFWI firmware version, the device UID and the
driver source version during early probe, and reports the firmware
version in the Intel CPER header.

Patches 1 and 2 are preparation. They make sure the VF feature flags
and the SoC remapper are set up in early probe, which the IFWI version
read needs.

Patch 3 and 4 prints the probe banner and adds it to the cper header.

Riana Tauro (4):
  drm/xe: Move sysctrl feature flag disablement to VF device info setup
  drm/xe: Move SoC remapper initialization to early probe
  drm/xe: Print device UID and IFWI version at probe
  drm/xe/cper: Add fw_id to Intel CPER header

 drivers/gpu/drm/xe/regs/xe_pmt.h           |  3 ++
 drivers/gpu/drm/xe/regs/xe_regs.h          |  3 ++
 drivers/gpu/drm/xe/xe_cper.c               |  6 +++
 drivers/gpu/drm/xe/xe_cper_types.h         |  5 +-
 drivers/gpu/drm/xe/xe_device.c             | 62 +++++++++++++++++-----
 drivers/gpu/drm/xe/xe_device_types.h       |  6 +++
 drivers/gpu/drm/xe/xe_pci.c                |  8 +--
 drivers/gpu/drm/xe/xe_pci_types.h          |  1 +
 drivers/gpu/drm/xe/xe_survivability_mode.c |  1 -
 drivers/gpu/drm/xe/xe_vsec.c               |  2 -
 10 files changed, 75 insertions(+), 22 deletions(-)

-- 
2.47.1

