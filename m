Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5150606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JPTcWBYr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B78110E1DC;
	Mon, 30 Nov 2026 15:04:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81C0910E1DC
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 15:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796051091; x=1827587091;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LYVwnfs8egcOodw+vZzWv25yuJ2L28bcf6zfhpb6R7o=;
 b=JPTcWBYrsv10Ni8GqIZf7bq6d4pMKyThgHpTnRUv7qZIq1FWxs+hToqj
 A41p0IYtfRdg/tIkmKK6vvcIh/NoBqg7pmOszKzz99FsNUAL61e6n7U3i
 RWchgnEicj4FH2rDDYT/StHg5szg85n0PJ1aPL1Q1wL+15mTlFYBG6gY5
 kxOmSZ2wFoaHefNkFP7cKKmFrxcBYWqyhChnbjjj7nqvtV+IoC0EE4013
 Sz8SnGfG3la6F43mfLlNNYLLyz5yNeVEkbeeGiKxnp0f0xOsVAyvr2xhe
 RPA46kg+ADYmbfg3n+J9BmbZ4pGoeot07N2ptuWnHVu6ERnkILjLf2AyL A==;
X-CSE-ConnectionGUID: qr45qsWSQbGer+/+dfyhMQ==
X-CSE-MsgGUID: HShYIyrLS8Cb5FL48/avdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4773468"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4773468"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:04:51 -0800
X-CSE-ConnectionGUID: XYX+nvi1Tla9nSov5onpGg==
X-CSE-MsgGUID: q8MqUR79S/adVyuUFsBigg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12949028"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:04:50 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, satyanarayana.k.v.p@intel.com,
 tomasz.lis@intel.com, raag.jadav@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 5/5] drm/xe/pf: Support PCIe FLR when VFs are enabled
Date: Mon, 30 Nov 2026 16:03:15 +0100
Message-ID: <20261130150315.1954064-6-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130150315.1954064-1-lukasz.laguna@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow PCIe FLR handling on PF when VFs are enabled.

The VF configurations are pushed to GuC by the PF restart workers.
Wait for these workers before unwedging the PF, so that the VFs can be
used once the reset completes.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_device.c    |  3 +++
 drivers/gpu/drm/xe/xe_pci_error.c |  2 +-
 drivers/gpu/drm/xe/xe_sriov_pf.c  | 27 +++++++++++++++++++--------
 drivers/gpu/drm/xe/xe_sriov_pf.h  |  2 ++
 4 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index a9e1b8782551..1cf4e1471ce2 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1543,6 +1543,9 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 	if (flr) {
 		if (err)
 			return err;
+
+		if (IS_SRIOV_PF(xe))
+			xe_sriov_pf_wait_restart(xe);
 	} else {
 		/*
 		 * Try to bring up display before bailing from GT resume failure,
diff --git a/drivers/gpu/drm/xe/xe_pci_error.c b/drivers/gpu/drm/xe/xe_pci_error.c
index ed3060071708..57e6685281ae 100644
--- a/drivers/gpu/drm/xe/xe_pci_error.c
+++ b/drivers/gpu/drm/xe/xe_pci_error.c
@@ -235,7 +235,7 @@ static void xe_pci_error_resume(struct pci_dev *pdev)
 
 static inline bool xe_pci_reset_skip(struct xe_device *xe)
 {
-	return !IS_DGFX(xe) || xe_sriov_pf_num_vfs(xe) || xe->info.probe_display;
+	return !IS_DGFX(xe) || xe->info.probe_display;
 }
 
 static void xe_pci_reset_prepare(struct pci_dev *pdev)
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.c b/drivers/gpu/drm/xe/xe_sriov_pf.c
index a6c70fe4ae03..8bbca88beee0 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf.c
@@ -146,22 +146,17 @@ int xe_sriov_pf_init_late(struct xe_device *xe)
 }
 
 /**
- * xe_sriov_pf_wait_ready() - Wait until PF is ready to operate.
- * @xe: the &xe_device to test
- *
- * This function can only be called on PF.
+ * xe_sriov_pf_wait_restart() - Wait for PF restart workers.
+ * @xe: the PF &xe_device
  *
  * Return: 0 on success or a negative error code on failure.
  */
-int xe_sriov_pf_wait_ready(struct xe_device *xe)
+int xe_sriov_pf_wait_restart(struct xe_device *xe)
 {
 	struct xe_gt *gt;
 	unsigned int id;
 	int err;
 
-	if (xe_wedged(xe))
-		return -ECANCELED;
-
 	for_each_gt(gt, xe, id) {
 		err = xe_gt_sriov_pf_wait_ready(gt);
 		if (err)
@@ -171,6 +166,22 @@ int xe_sriov_pf_wait_ready(struct xe_device *xe)
 	return 0;
 }
 
+/**
+ * xe_sriov_pf_wait_ready() - Wait until PF is ready to operate.
+ * @xe: the &xe_device to test
+ *
+ * This function can only be called on PF.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_sriov_pf_wait_ready(struct xe_device *xe)
+{
+	if (xe_wedged(xe))
+		return -ECANCELED;
+
+	return xe_sriov_pf_wait_restart(xe);
+}
+
 /**
  * xe_sriov_pf_recover_vfs() - Recover provisioned VFs after PF FLR.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.h b/drivers/gpu/drm/xe/xe_sriov_pf.h
index 0c6a404878c2..93a4a73d2bf1 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf.h
@@ -16,6 +16,7 @@ struct xe_device;
 bool xe_sriov_pf_readiness(struct xe_device *xe);
 int xe_sriov_pf_init_early(struct xe_device *xe);
 int xe_sriov_pf_init_late(struct xe_device *xe);
+int xe_sriov_pf_wait_restart(struct xe_device *xe);
 int xe_sriov_pf_wait_ready(struct xe_device *xe);
 int xe_sriov_pf_recover_vfs(struct xe_device *xe);
 int xe_sriov_pf_lockdown(struct xe_device *xe);
@@ -25,6 +26,7 @@ void xe_sriov_pf_print_vfs_summary(struct xe_device *xe, struct drm_printer *p);
 static inline bool xe_sriov_pf_readiness(struct xe_device *xe) { return false; }
 static inline int xe_sriov_pf_init_early(struct xe_device *xe) { return 0; }
 static inline int xe_sriov_pf_init_late(struct xe_device *xe) { return 0; }
+static inline int xe_sriov_pf_wait_restart(struct xe_device *xe) { return 0; }
 static inline int xe_sriov_pf_recover_vfs(struct xe_device *xe) { return 0; }
 static inline int xe_sriov_pf_lockdown(struct xe_device *xe) { return 0; }
 static inline void xe_sriov_pf_end_lockdown(struct xe_device *xe) { }
-- 
2.43.0

