Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F7D606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kLMJX4vH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1458510FBBE;
	Tue, 22 Dec 2026 17:59:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F2C410FBB1
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962390; x=1829498390;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7cH1n3EPTUNLVDuCrFsQYcWrsqLnSUhHxQtDVGSQGQg=;
 b=kLMJX4vHG0A7t2O8zbGiwgWEByPfyPdVt+2v1WFzo/hAlDuDGuwXjZp0
 XrUUa6nwf6Xv7JknZMnzRXr+mA2uNJ8prBuKs8I+jS4nuGX1pKqG4uWma
 V3PtA6z3AVWxJMrPKTDdsZEppRKUmUdtAp7D6Gbp/JKeqBGR2cRQmujQX
 k3bQWgikCpRw00j/RGMz73Tcoo6Bb2arnh4ntl0sjRAufSSXXmzDjsEZT
 K/trQbPSr29tuki1SWtHKWj8iG2D/8mJgm5LTgTinlED1IIuLfrCQyPmM
 TCChrc8DDrA5wfHhcD/f2yJ6oZRQJYuTtdTreQxOwQJfuwq73ICzDxLMd g==;
X-CSE-ConnectionGUID: kawdSeSfT76PQa6S6twsqQ==
X-CSE-MsgGUID: 2ptbJtRsQRO7rZ4cWT2F0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7083285"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7083285"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:49 -0800
X-CSE-ConnectionGUID: 2MhqiYtVT467GKrNDh48/g==
X-CSE-MsgGUID: M0ypiycpTHK8WPFF38xxCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="10671567"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:47 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 03/13] drm/xe/vf: Document that page offlining configfs is
 ignored
Date: Tue, 22 Dec 2026 18:59:20 +0100
Message-ID: <20261222175933.888879-4-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On VFs, page offlining is controlled by the PF, which tracks the bad
pages and reports them to the VF. The enable_vram_page_offline and
bad_page_decay_secs configfs attributes are ignored there, but configfs
can't reliably hide them for VFs, as a VF assigned to a VM can't be
identified before probe.

Document that these attributes are ignored on VFs. Resolve the page
offlining policy in a single helper at the beginning of RAS init, so
it no longer depends on the has_sysctrl early return, and log there
that the configfs policy is ignored on VFs. Don't read the bad page
decay interval from configfs on VFs either, so the VRAM manager never
arms the local decay worker there.

Add xe_device_has_vram_page_offline() to check for page offlining
support in a single place.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
v4: Resolve the page offlining policy at the RAS init (Piotr)
v5: Add xe_device_has_vram_page_offline() helper (Piotr)
    Don't read the bad page decay interval from configfs on VFs (Piotr)
---
 drivers/gpu/drm/xe/xe_configfs.c     |  6 ++++--
 drivers/gpu/drm/xe/xe_device.h       |  9 +++++++++
 drivers/gpu/drm/xe/xe_ras.c          | 24 ++++++++++++++++--------
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 10 +++++++++-
 4 files changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 3a05e1cd9dda..f2267eb1a9b7 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -163,7 +163,8 @@
  *
  *      # echo 0 > /sys/kernel/config/xe/0000:03:00.0/enable_vram_page_offline
  *
- * This attribute can only be set on CRI before binding to the device.
+ * This attribute can only be set on CRI before binding to the device. It is
+ * ignored on VFs, where page offlining is controlled by the PF.
  *
  * Bad page decay:
  * ---------------
@@ -174,7 +175,8 @@
  *
  *      # echo 3600 > /sys/kernel/config/xe/0000:03:00.0/bad_page_decay_secs
  *
- * This attribute can only be set on CRI before binding to the device.
+ * This attribute can only be set on CRI before binding to the device. It is
+ * ignored on VFs, where page offlining is controlled by the PF.
  *
  * Allowed engines:
  * ----------------
diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
index 6b1e48369bdd..63efbfb071c2 100644
--- a/drivers/gpu/drm/xe/xe_device.h
+++ b/drivers/gpu/drm/xe/xe_device.h
@@ -190,6 +190,15 @@ static inline bool xe_device_has_mert(const struct xe_device *xe)
 	return xe->info.has_mert;
 }
 
+static inline bool xe_device_has_vram_page_offline(const struct xe_device *xe)
+{
+	/*
+	 * TODO: Replace with xe->info.has_vram_page_offline once the feature flag is
+	 * plumbed through device info.
+	 */
+	return xe->info.platform == XE_CRESCENTISLAND;
+}
+
 static inline bool xe_device_is_in_reset(struct xe_device *xe)
 {
 	return atomic_read(&xe->in_reset);
diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index b759fb11de6d..4df96bf1abb5 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -19,6 +19,8 @@
 #include "xe_pm.h"
 #include "xe_printk.h"
 #include "xe_ras.h"
+#include "xe_sriov.h"
+#include "xe_sriov_printk.h"
 #include "xe_survivability_mode.h"
 #include "xe_sysctrl.h"
 #include "xe_sysctrl_event_types.h"
@@ -1557,6 +1559,19 @@ void xe_ras_set_aer_internal_error(struct xe_device *xe)
 	xe->ras.state.aer_internal_error = true;
 }
 
+static bool resolve_enable_vram_page_offline(struct xe_device *xe)
+{
+	if (!xe_device_has_vram_page_offline(xe))
+		return false;
+
+	if (IS_SRIOV_VF(xe)) {
+		xe_sriov_dbg(xe, "page offlining is controlled by the PF, configfs policy is ignored\n");
+		return true;
+	}
+
+	return xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe->drm.dev));
+}
+
 /**
  * xe_ras_init - Initialize Xe RAS
  * @xe: xe device instance
@@ -1570,20 +1585,13 @@ int xe_ras_init(struct xe_device *xe)
 	struct xe_ras_state *state = &xe->ras.state;
 	int ret;
 
-	state->enable_vram_page_offline = true;
+	state->enable_vram_page_offline = resolve_enable_vram_page_offline(xe);
 
 	xe_drm_ras_init(xe);
 
 	if (!xe->info.has_sysctrl)
 		return 0;
 
-	/*
-	 * TODO: Replace with xe->info.has_vram_page_offline once the feature flag is
-	 * plumbed through device info.
-	 */
-	xe->ras.state.enable_vram_page_offline =
-		xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe->drm.dev));
-
 	if (IS_ENABLED(CONFIG_PCIEAER))
 		ras_usp_aer_init(xe);
 
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 0b442aaa6d04..59f9d771e50c 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -495,6 +495,14 @@ static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
 	ttm_set_driver_manager(&xe->ttm, mgr->mem_type, NULL);
 }
 
+static u32 resolve_bad_page_decay_secs(struct xe_device *xe)
+{
+	if (!xe_device_has_vram_page_offline(xe) || IS_SRIOV_VF(xe))
+		return 0;
+
+	return xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
+}
+
 int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 			   u32 mem_type, u64 size, u64 io_size,
 			   u64 default_page_size)
@@ -513,7 +521,7 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 	INIT_LIST_HEAD(&mgr->offlined_pages);
 	INIT_LIST_HEAD(&mgr->queued_pages);
 	INIT_DELAYED_WORK(&mgr->decay_gc_work, xe_ttm_vram_decay_gc_worker);
-	decay_secs = xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
+	decay_secs = resolve_bad_page_decay_secs(xe);
 	/* secs_to_jiffies() multiplies in u32 and would overflow */
 	mgr->decay_interval_jiffies = (unsigned long)decay_secs * HZ;
 	mgr->default_page_size = default_page_size;
-- 
2.43.0

