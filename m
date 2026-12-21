Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F25606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P7ZtlYri
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CF7F10EE91;
	Mon, 21 Dec 2026 20:16:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA56710EE77
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797884177; x=1829420177;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8sZESP5v1WIbLiMvHHRgSCSXbDatvB4QUD00I6UolM0=;
 b=P7ZtlYriR9C8K24KciFP0ZtNW5WHm1fYu94JEGnv3Dq1DFQF9J0SZ+qF
 9FMv8uCr0rQnolewiX2U64pe1DYtaIydQH6o6i2oIWx/TvzjJub2LuIIi
 sZbKnOeeLeaJl3Q9tPtvOuHvggfn+yiXSqs/MXUujQ4LKKU0BfFivFSvD
 scEigXpnz8ib+JfJkAmlVR09HYfmz9thTQ7gCj3uq+vdLmZyX8K6rlUK3
 M1NqJOBMBgn1D/MCfNdC0S/QQiQtNZ0XjxjUn2kkkD7Q9B0U+GYv4tFsu
 nkuXYbKClrj+E7deCWEavE0GPowWxAKSLH4gARtZR8oY92ZOmPcO6Oj6M A==;
X-CSE-ConnectionGUID: ohYdIhKESReMZUE8vijlfg==
X-CSE-MsgGUID: NVveeq50Sf6YnCw/FAU9JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917280"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6917280"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:15 -0800
X-CSE-ConnectionGUID: zEqO9KS0ToeikzegobBq8g==
X-CSE-MsgGUID: z1wPSkj9Qbqfw3pGogsS3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18732272"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:14 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v4 05/13] drm/xe/vf: Document that page offlining configfs is
 ignored
Date: Mon, 21 Dec 2026 21:14:41 +0100
Message-ID: <20261221201453.691515-6-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221201453.691515-1-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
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

On VFs, page offlining is controlled by the PF, which tracks the bad
pages and reports them to the VF. The enable_vram_page_offline and
bad_page_decay_secs configfs attributes are ignored there, but configfs
can't reliably hide them for VFs, as a VF assigned to a VM can't be
identified before probe.

Document that these attributes are ignored on VFs. Resolve the page
offlining policy in a single helper at the beginning of RAS init, so
it no longer depends on the has_sysctrl early return, and log there
that the configfs policy is ignored on VFs.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
v4: Resolve the page offlining policy at the RAS init (Piotr)
---
 drivers/gpu/drm/xe/xe_configfs.c |  6 ++++--
 drivers/gpu/drm/xe/xe_ras.c      | 28 ++++++++++++++++++++--------
 2 files changed, 24 insertions(+), 10 deletions(-)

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
diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index b759fb11de6d..10fa6c464e39 100644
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
@@ -1557,6 +1559,23 @@ void xe_ras_set_aer_internal_error(struct xe_device *xe)
 	xe->ras.state.aer_internal_error = true;
 }
 
+static bool resolve_enable_vram_page_offline(struct xe_device *xe)
+{
+	/*
+	 * TODO: Replace with xe->info.has_vram_page_offline once the feature flag is
+	 * plumbed through device info.
+	 */
+	if (xe->info.platform != XE_CRESCENTISLAND)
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
@@ -1570,20 +1589,13 @@ int xe_ras_init(struct xe_device *xe)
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
 
-- 
2.43.0

