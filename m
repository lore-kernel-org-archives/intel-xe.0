Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733CE606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 19:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PMrsK8Mf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33EE110FC4A;
	Tue,  1 Dec 2026 19:28:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29DE610FC52;
 Tue,  1 Dec 2026 19:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796153290; x=1827689290;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=v6Y7Asq6rL5SYrnPepeTkuhJP/DperzJmQRPzIYfRMM=;
 b=PMrsK8Mfduwily6YOZBXXbrhUqUjuckfyLiHj5VAVtO4kK90tuRPq9eE
 AHC6qfBFrCc8m0UhZX2uCeFs9s0flibyGIy70FlslPxx1K7GgptjuTGgl
 rmC4AuAhKOA8hTb2yjDxbH5/QxWb7Gk21FgaKeQeCbaSykf43cY8KBEwD
 mQdv1enpqbVkU5k0g3RebMf3GCQIN/Qw3fE3tvdL21D/jJpwWlMPt9nTO
 Z+sjvAileldsfPhrp5wT2mCCa/MqmF8A7kTS2goZcE5+cr6ZlAeluR4IN
 CtfNwhDSed2steg0JHzbeuFc4W6Z/o/xEVgPHxLRO2NVNAMtqN/LGNxwx Q==;
X-CSE-ConnectionGUID: 0/D5Vr/uSQKgAfc5jYD5XQ==
X-CSE-MsgGUID: ojZ9IHoRTmW9GZULBqR8pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4955760"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4955760"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:28:10 -0800
X-CSE-ConnectionGUID: 1KUSeaK5TvWmJkDuMKqLgA==
X-CSE-MsgGUID: n2vZKC1XSCCd23ahWVmcfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13301032"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:28:08 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org,
	Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2 5/7] drm/i915/de: Add intel_parent_mmio_regs() interface
Date: Tue,  1 Dec 2026 21:27:35 +0200
Message-ID: <20261201192737.13451-6-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
References: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Eliminate the last uncore usage (to get the pointer to the
memory mapped registers) in intel_de.c with a new
intel_parent_mmio_regs() interface.

Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_de.c      | 8 ++------
 drivers/gpu/drm/i915/display/intel_parent.c  | 5 +++++
 drivers/gpu/drm/i915/display/intel_parent.h  | 1 +
 drivers/gpu/drm/i915/i915_driver.c           | 6 ++++++
 drivers/gpu/drm/xe/display/xe_display.c      | 8 ++++++++
 include/drm/intel/display_parent_interface.h | 3 +++
 6 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i915/display/intel_de.c
index d65f68b649d1..dbf96ce0347e 100644
--- a/drivers/gpu/drm/i915/display/intel_de.c
+++ b/drivers/gpu/drm/i915/display/intel_de.c
@@ -11,7 +11,7 @@
 #include "intel_display_regs.h"
 #include "intel_display_rpm.h"
 #include "intel_display_trace.h"
-#include "intel_uncore.h"
+#include "intel_parent.h"
 
 static int intel_de_wait_for_register(struct intel_display *display,
 				      intel_reg_t reg, u32 mask, u32 value,
@@ -604,11 +604,7 @@ static bool driver_is_i915(void)
 
 void intel_de_init(struct intel_display *display)
 {
-#ifdef I915
-	display->mmio.regs = to_intel_uncore(display->drm)->regs;
-#else
-	display->mmio.regs = __compat_uncore_to_mmio(to_intel_uncore(display->drm))->regs;
-#endif
+	display->mmio.regs = intel_parent_mmio_regs(display);
 
 	spin_lock_init(&display->mmio.lock);
 
diff --git a/drivers/gpu/drm/i915/display/intel_parent.c b/drivers/gpu/drm/i915/display/intel_parent.c
index ed3e21b0a927..24daf61542a1 100644
--- a/drivers/gpu/drm/i915/display/intel_parent.c
+++ b/drivers/gpu/drm/i915/display/intel_parent.c
@@ -451,6 +451,11 @@ bool intel_parent_has_fenced_regions(struct intel_display *display)
 	return display->parent->has_fenced_regions && display->parent->has_fenced_regions(display->drm);
 }
 
+void __iomem *intel_parent_mmio_regs(struct intel_display *display)
+{
+	return display->parent->mmio_regs(display->drm);
+}
+
 void intel_parent_transient_data_flush(struct intel_display *display)
 {
 	if (display->parent->transient_data_flush)
diff --git a/drivers/gpu/drm/i915/display/intel_parent.h b/drivers/gpu/drm/i915/display/intel_parent.h
index 923cb6464a98..28c1196a260f 100644
--- a/drivers/gpu/drm/i915/display/intel_parent.h
+++ b/drivers/gpu/drm/i915/display/intel_parent.h
@@ -155,6 +155,7 @@ int intel_parent_vlv_iosf_write(struct intel_display *display, enum vlv_iosf_sb_
 /* generic */
 bool intel_parent_has_auxccs(struct intel_display *display);
 bool intel_parent_has_fenced_regions(struct intel_display *display);
+void __iomem *intel_parent_mmio_regs(struct intel_display *display);
 void intel_parent_transient_data_flush(struct intel_display *display);
 bool intel_parent_vgpu_active(struct intel_display *display);
 void intel_parent_fence_priority_display(struct intel_display *display, struct dma_fence *fence);
diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index 923b239714b7..017871b9aaa2 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -737,6 +737,11 @@ static bool has_fenced_regions(struct drm_device *drm)
 	return intel_gt_support_legacy_fencing(to_gt(to_i915(drm)));
 }
 
+static void __iomem *mmio_regs(struct drm_device *drm)
+{
+	return to_intel_uncore(drm)->regs;
+}
+
 static bool vgpu_active(struct drm_device *drm)
 {
 	return intel_vgpu_active(to_i915(drm));
@@ -763,6 +768,7 @@ static const struct intel_display_parent_interface parent = {
 	.fence_priority_display = fence_priority_display,
 	.has_auxccs = has_auxccs,
 	.has_fenced_regions = has_fenced_regions,
+	.mmio_regs = mmio_regs,
 	.vgpu_active = vgpu_active,
 };
 
diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index b1a6008bf15c..6a179d0683e5 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -444,6 +444,13 @@ static bool has_auxccs(struct drm_device *drm)
 	return xe->info.platform == XE_ALDERLAKE_P;
 }
 
+static void __iomem *mmio_regs(struct drm_device *drm)
+{
+	struct xe_device *xe = to_xe_device(drm);
+
+	return xe->mmio.regs;
+}
+
 /*
  * TDF (Transient-Data-Flush) is needed for Xe2+ where special L3:XD caching can
  * be enabled through various PAT index modes. Idea is to use this caching mode
@@ -472,6 +479,7 @@ static const struct intel_display_parent_interface parent = {
 	.stolen = &xe_display_stolen_interface,
 	.wa = &xe_display_wa_interface,
 	.has_auxccs = has_auxccs,
+	.mmio_regs = mmio_regs,
 	.transient_data_flush = transient_data_flush,
 };
 
diff --git a/include/drm/intel/display_parent_interface.h b/include/drm/intel/display_parent_interface.h
index fd799980c941..8dbce1790821 100644
--- a/include/drm/intel/display_parent_interface.h
+++ b/include/drm/intel/display_parent_interface.h
@@ -314,6 +314,9 @@ struct intel_display_parent_interface {
 		/** @has_fenced_regions: Support legacy fencing? Optional. */
 		bool (*has_fenced_regions)(struct drm_device *drm);
 
+		/** @mmio_regs: Return the pointer to the memory mapped registers. */
+		void __iomem *(*mmio_regs)(struct drm_device *drm);
+
 		/** @transient_data_flush: Transient data flush. Optional. */
 		void (*transient_data_flush)(struct drm_device *drm);
 
-- 
2.56.1

