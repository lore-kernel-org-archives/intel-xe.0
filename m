Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB2B606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j4JoLI2V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71D4110E995;
	Mon, 21 Dec 2026 14:22:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F67910E9B2
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797862952; x=1829398952;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=OjhLjwxnZnNDtyydKaxnhQ9OY6Fir4fuTsLW/VNOX6s=;
 b=j4JoLI2VQMrTjZsj0qFgXAYv1DTRBe4t3v9sTQToGl0ZiMqScAPtnDx0
 B969VmWGCWokiy9WNXlVMLCDpkTzsSsfAhuSrXbzppS9YPb7q0ztsb8bt
 7lwePNwFzFcw8QscaK7s+tz5iajoEmZiWZAy7wmGN+4nwDf9062AryGw6
 3XhzXU82XejjX+YtF5Gl8oKN9l4TtNeOB3RQJYO4Q6rl6+Cwy74RbqfJP
 rtCmCGS9sKtbUZ8tAjbAIu8TDcPXW2GB2LJy9rw6E2U4kBRP1PIidrZen
 ANA6VvwZAYWBnQzFIffe+U9B6VdPKTUseoi4f/aaltYVH++uwFnc0KgKI w==;
X-CSE-ConnectionGUID: oINGHMK9Q72eA7+9gTUU6w==
X-CSE-MsgGUID: GI5Eh7o2TCCKahzpuCptuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7015154"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7015154"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:22:32 -0800
X-CSE-ConnectionGUID: Bg4t3B8ESnKhrtZfwf7F5Q==
X-CSE-MsgGUID: i1lnV+VESaiKxdPw3GPCqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20400631"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:22:30 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com
Subject: [RFC PATCH] drm/xe/ras: Trigger SBR on double-bit ECC errors for
 critical BOs
Date: Mon, 21 Dec 2026 19:52:23 +0530
Message-ID: <20261221142222.3758317-2-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Double-bit ECC errors are reported via IRQ. If the faulty page belongs
to a critical BO or stolen area, it cannot be offlined, so the device
must be reset to recover. Until now the driver wedged the device with the
bus reset recovery method and waited for userspace to trigger the reset.

Trigger SBR from root port/switch above USP from the driver instead.
If the reset cannot be performed, for example because a device on the
bus is locked, fall back to wedging the device with the bus reset recovery
method as before.

A misaligned page address or sysctrl error reported by firmware
cannot be fixed by a reset, so only log it and do not reset the bus.

Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
This patch is marked as RFC because the functionality
depends on
https://lore.kernel.org/all/4c908eaab127d82ecfdc1e9948964b2e641d41d8.1789478646.git.lukas@wunner.de/
Without this the device goes unresponsive.

Sent for sashiko comments and initial reviews.
---
 drivers/gpu/drm/xe/xe_ras.c | 44 +++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index b759fb11de6d..da107230519a 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -323,7 +323,7 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 
 	if (!IS_ALIGNED(page_address, XE_PAGE_SIZE)) {
 		xe_err(xe, "[RAS]: Unaligned page address: 0x%llx\n", page_address);
-		return -EINVAL;
+		return 0;
 	}
 
 	/* Suppress reports for already hard-offlined pages */
@@ -382,7 +382,8 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
  notify:
 	if (notify_fw) {
 		ret = send_page_offline_cmd(xe, page_address, action);
-		if (ret)
+		/* Other sysctrl failures are logged but not actionable */
+		if (ret == -ENOSPC)
 			return ret;
 	}
 
@@ -683,7 +684,23 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
 	return XE_RAS_RECOVERY_ACTION_RESET;
 }
 
-static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
+static void ras_bus_reset_or_wedge(struct xe_device *xe)
+{
+	struct pci_dev *usp = xe_pci_get_usp_dev(to_pci_dev(xe->drm.dev));
+
+	if (!IS_DGFX(xe) || xe->info.probe_display)
+		goto wedge;
+
+	/* Trigger SBR from the root port/switch above USP */
+	if (usp && !pci_reset_bus(usp))
+		return;
+
+wedge:
+	xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
+}
+
+static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr,
+				      bool *reset_required)
 {
 	struct xe_ras_memory_error *info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
@@ -732,12 +749,10 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			xe_wedge_declare(xe, 0);
 			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
 		}
-		/*
-		 * Wedge the device with a bus reset for errors that require SBR to recover.
-		 * TODO: Trigger SBR using pci_reset_bus
-		 */
+
+		/* Page cannot be offlined, needs SBR to recover */
 		if (ret) {
-			xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
+			*reset_required = true;
 			return XE_RAS_RECOVERY_ACTION_RESET;
 		}
 		break;
@@ -887,6 +902,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 	enum xe_ras_recovery_action final_action;
 	u32 remaining = XE_SYSCTRL_FLOOD_LIMIT;
 	struct xe_ras_get_soc_error response;
+	bool reset_required = false;
 	u8 sent = 0;
 	size_t rlen;
 	int ret;
@@ -959,7 +975,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 				action = handle_soc_internal_errors(xe, arr);
 				break;
 			case XE_RAS_COMP_DEVICE_MEMORY:
-				action = handle_device_memory_errors(xe, arr);
+				action = handle_device_memory_errors(xe, arr, &reset_required);
 				break;
 			case XE_RAS_COMP_PCIE:
 				action = handle_pcie_errors(xe, arr);
@@ -988,10 +1004,16 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 
 	} while (response.additional_errors);
 
-	return final_action;
+	goto out;
 
 err:
-	return XE_RAS_RECOVERY_ACTION_RESET;
+	final_action = XE_RAS_RECOVERY_ACTION_RESET;
+out:
+	/* Reset once, after all pending errors are drained from firmware */
+	if (reset_required)
+		ras_bus_reset_or_wedge(xe);
+
+	return final_action;
 }
 
 /**
-- 
2.47.1

