Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6D8606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cJUAec0i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C46011215E;
	Wed,  2 Dec 2026 11:57:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 382F210EA05
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796212658; x=1827748658;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=26BF4uDAwWorvuY+vj68KB7njgabxVn52L/iAeDQtT0=;
 b=cJUAec0iJ9WhufDO1BtdD3rt78WHOJHIxKgWaDlpG9VsynswaWssOTBf
 3TVXjLg8x7OrheHyFddtf9C+ozYabTXYGEY66NKBG5MI5zpm1NqCD8Bfd
 EL/7BvH9e2BGlZV6Kh1NCYZ1Hcvb/oz6Bb8G3xwTgO16nZNduHTji4iV0
 moZ4ge3D9GHo+Mo9ZwVvUzx7A7UtBohk09jGhUv8dahUewcSt9YN+Nwru
 MZx2NGMPUkkEcHP0iF2mYn3PW5pip5TJvUajxL3eBw2Z6C8anToG1hDzf
 +xI8QpDDvvTVEPq87C4X/J4Ls32ee1gBnKM/IvwAEDhdhOMhxHoDe/Lk4 w==;
X-CSE-ConnectionGUID: VtwhyJm2QMepFdkp4dI45g==
X-CSE-MsgGUID: Ftedor39SrKx3zHL6ckx0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5096818"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5096818"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:57:38 -0800
X-CSE-ConnectionGUID: DltmMg+VRFSVciTzCzR3Ow==
X-CSE-MsgGUID: RAxLBW0sR4usUdMGkdcxGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13723580"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa003.fm.intel.com with ESMTP; 02 Dec 2026 03:57:35 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1 3/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
Date: Wed,  2 Dec 2026 17:27:18 +0530
Message-ID: <20261202115714.2320298-9-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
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

DB-ECC errors may be reported repeatedly for pages that firmware has
already hard-offlined. These repeated reports are not actionable but
still generate log messages and error events.

Suppress reporting for such pages to reduce noise. Keep reporting when
VRAM page offlining is disabled, as the page remains in use.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index fa23325fb691..b92295539499 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -398,6 +398,22 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
 	return true;
 }
 
+/* Check for a repeated DB-ECC error on an already hard-offlined page */
+static bool is_recurrent_db_ecc(struct xe_device *xe, struct xe_ras_error_array *arr)
+{
+	struct xe_ras_memory_error *info = (void *)arr->details;
+
+	if (arr->counter.common.component != XE_RAS_COMP_DEVICE_MEMORY ||
+	    info->category != XE_RAS_MEMORY_DB_ECC)
+		return false;
+
+	/* Report all errors when page offlining is disabled */
+	if (!xe_ras_get_enable_vram_page_offline(xe))
+		return false;
+
+	return page_is_hard_offlined(xe, info->sw_address);
+}
+
 /*
  * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
  * whether firmware is notified of the offline/remove action.
@@ -880,13 +896,15 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			if (!ras_counter_is_valid(xe, &arr->counter))
 				continue;
 
-			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
-				sev_to_str(severity));
+			if (!is_recurrent_db_ecc(xe, arr)) {
+				xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
+					sev_to_str(severity));
 
-			/* Send event once per component */
-			if (!(sent & BIT(component))) {
-				sent |= BIT(component);
-				ras_send_error_event(xe, severity, component);
+				/* Send event once per component */
+				if (!(sent & BIT(component))) {
+					sent |= BIT(component);
+					ras_send_error_event(xe, severity, component);
+				}
 			}
 
 			switch (component) {
-- 
2.48.1

