Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0C8606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 10:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBWJEd96
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94B5E1127A1;
	Thu,  3 Dec 2026 10:43:58 +0000 (UTC)
X-Greylist: delayed 430 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 10:43:51 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C9381127AF
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 10:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796294632; x=1827830632;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Zzix3v1ykbXv8hMPsXX7cMUOQG18jMuUJj5jdmR1d6Q=;
 b=OBWJEd96WiDqIYaxLzdMGFCgPjnRyhjJ86pysiHUdIDMewAL0NQsjMlE
 nXGRW5ksVvx9bh1YG+MYKFL0flPB/ICoTERaE3wqSPP1lp4+h0gOW2qvs
 all0yx4kAOv4TSoPjlafP0kNW+o1ra5hrgT5xUIVwIqFw3M9T4yX8XSFu
 8u32vzPr0ILvUc6IU6psC8drqCJr0QsSR5GT+n6EEhcfhfJzf4Gm/jnyV
 phnRgQMV7DQk2OoIb0+Bx418LfkcrTrnpTNeucCx31Hpj0TVwwgccLhaX
 zqeTc0GqtQC2LwQY+aKbovskbHbCNYPRkirnf5ozV2+B8yTHN14O9mM0g g==;
X-CSE-ConnectionGUID: rWIApcYtRjSWP/48NuasKg==
X-CSE-MsgGUID: TY+hIs8ZToaorY5boDvJPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="1808"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="1808"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:36:40 -0800
X-CSE-ConnectionGUID: ZC373MPTT3eKMBeowDslZQ==
X-CSE-MsgGUID: LAplQfRCQ7uLkn+ODGhtjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13853415"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa005.fm.intel.com with ESMTP; 03 Dec 2026 02:36:37 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 0/3] drm/xe/ras: Suppress repeated DB-ECC reports
Date: Thu,  3 Dec 2026 16:06:33 +0530
Message-ID: <20261203103632.2379654-5-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Firmware can repeatedly report DB-ECC errors for pages that have already
been hard-offlined. These reports are not actionable, but they still
generate logs, events, and CPER records.

The patch series suppresses the duplicate reporting while keeping the
existing page offline handling unchanged.

v2:
- Let the memory handler decide whether to skip the reports and send the
  event after the handler. (Rodrigo)
- Remove info log from xe_ras_process_errors(). (Riana)

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>

Aravind Iddamsetty (1):
  drm/xe/ras: Add helper to check hard-offlined pages

Mallesh Koujalagi (2):
  drm/xe/ras: Downgrade repeated page removal message to debug
  drm/xe/ras: Suppress reports for repeated DB-ECC errors

 drivers/gpu/drm/xe/xe_ras.c | 50 ++++++++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 17 deletions(-)

-- 
2.48.1

