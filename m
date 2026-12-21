Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D391E606A335
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4UN2CD4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B64310F4C5;
	Mon, 21 Dec 2026 09:45:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD63410F4C6
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846302; x=1829382302;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XcoxVefYP6VzZWr9sQniS0gLvyteBzo7/fABIrBQkxs=;
 b=f4UN2CD4WQgQpfB2qKWXdrf2Q9yiVycAEP6Rf+QdXWgf+V1RMUBcdveU
 DdCVwMfUl9QjY0SqPAxmdopQHM6GiO2QG4AXwKQcXXo9N0IKzqhhTgoaY
 l6IGupw2A1rckCZfgX/PpQGmLMeB/NwBAIj154Ze7ewbeBuSfGzWqVn2J
 ++7fHGR5u/EtSvNYMKVUNGM+6dHNmAZ49zW6YqaR9IBVLydmpuPTmVyFU
 iZG9IWOAVF8DFROqQSGxvf9SDKep1VtlwFy6uQRv9FDbz0BYv4cF6yXIN
 kYSNdC1g0La54QxNgCos5X/0O+2KZABjEnhkNhsfJArXB8m7rvuY5WH2K A==;
X-CSE-ConnectionGUID: DsejCfK4RKOp2WxZvMeOZA==
X-CSE-MsgGUID: 1mli3ifDSZ6HCPsWiECCoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6950791"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6950791"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:45:02 -0800
X-CSE-ConnectionGUID: EvkEwySCT+2uBqc+fJ7Wag==
X-CSE-MsgGUID: h8zNFbrDQtGl2d076TrkeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18778770"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:45:00 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com, rodrigo.vivi@intel.com,
 soham.purkait@intel.com, Anoop Vijay <anoop.c.vijay@intel.com>,
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 "Michael J. Ruhl" <michael.j.ruhl@intel.com>
Subject: [PATCH 2/4] drm/xe: Move SoC remapper initialization to early probe
Date: Mon, 21 Dec 2026 15:14:42 +0530
Message-ID: <20261221094440.3418509-8-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261221094440.3418509-6-riana.tauro@intel.com>
References: <20261221094440.3418509-6-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initialize the SoC remapper in early device probe. A later patch in the
series reads the firmware version during early probe, which requires the
SoC remapper.

Also, remove the redundant SoC remapper init in the survivability mode
path.

Cc: Anoop Vijay <anoop.c.vijay@intel.com>
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/xe_device.c             | 8 ++++----
 drivers/gpu/drm/xe/xe_survivability_mode.c | 1 -
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 6a2d00212b6c..d693ff447d52 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -742,6 +742,10 @@ int xe_device_probe_early(struct xe_device *xe)
 	if (IS_SRIOV_VF(xe))
 		vf_update_device_info(xe);
 
+	err = xe_soc_remapper_init(xe);
+	if (err)
+		return err;
+
 	/*
 	 * Check for pcode uncore_init status to confirm if the SoC
 	 * initialization is complete. Until done, any MMIO or lmem access from
@@ -998,10 +1002,6 @@ int xe_device_probe(struct xe_device *xe)
 	if (err)
 		return err;
 
-	err = xe_soc_remapper_init(xe);
-	if (err)
-		return err;
-
 	err = xe_sysctrl_init(xe);
 	if (err)
 		return err;
diff --git a/drivers/gpu/drm/xe/xe_survivability_mode.c b/drivers/gpu/drm/xe/xe_survivability_mode.c
index 62849b173156..30d8cf9b2355 100644
--- a/drivers/gpu/drm/xe/xe_survivability_mode.c
+++ b/drivers/gpu/drm/xe/xe_survivability_mode.c
@@ -354,7 +354,6 @@ static int enable_boot_survivability_mode(struct pci_dev *pdev)
 
 	xe_heci_gsc_init(xe);
 
-	xe_soc_remapper_init(xe);
 	xe_vsec_init(xe);
 
 	if (survivability->fdo_mode) {
-- 
2.47.1

