Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDC0606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 20:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WB0geJ30
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E979010E638;
	Thu, 17 Dec 2026 20:52:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 831FE10E638
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 20:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797540743; x=1829076743;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=fAN/JCut10ZnpLhZXKSXUCsi8Uz1yARBRa/m9euzqTw=;
 b=WB0geJ303Q4/gYRSlu+0p8y9YNukRrEW807AdiHfL6FLwi2bGn+ZfrDw
 9jhV1p4n0l0pg8vxAC9bG9b7Opb8yAlEKCmz9rHEpCQjkBQgxe16r5FK2
 BJ2Yj3IkFv0VLEwlTTbtyczYE719Txou84NssHWabkFzLKgPULKzDIkZy
 4X0my3xL+a2oKQcQNL9+uVkL160bRezRn3qwvKnr9hhz0E1ngPCUyZm/k
 jfxr49k1HXJRw2e3QLyNahqDRZsu2x0JYQqAXfOa9jHP1LBi7AlYHPTu+
 WeaAsky0h8dJdIukfCTQrJDPVoO8cSstzHUKdL3d9STyYdP5xutagZmMz Q==;
X-CSE-ConnectionGUID: xTowp+f3Q0OuRj1T0zKeLQ==
X-CSE-MsgGUID: oCoiCoWFSxKYNYBNITO7hA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6691513"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6691513"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 12:52:22 -0800
X-CSE-ConnectionGUID: PJCttQ6EShSfMhPOu+HoeQ==
X-CSE-MsgGUID: SmaZ2K1LRZqsMSzle6pMuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17674232"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 12:52:22 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 rodrigo.vivi@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v2 1/1] drm/xe/wa: Implement Wa_15019958655
Date: Thu, 17 Dec 2026 12:52:15 -0800
Message-ID: <d0ad8bdc7daf9759f8d674acea7851e95ab3291c.1797540510.git.harish.chegondi@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement Wa_15019958655 by disabling TDL clock gating for IP 35.11
Disabling EU stall sampling when profiling a workload can lead to
stuck samples due to TDL clock gating. Implement Wa_15019958655
to restore EU stall sampling functionality by disabling TDL clock
gating.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
---
v2: Add the reason for this workaround (Umesh)

 drivers/gpu/drm/xe/regs/xe_gt_regs.h | 1 +
 drivers/gpu/drm/xe/xe_wa.c           | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
index 06d45b1f2218..973901feb09c 100644
--- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
+++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
@@ -378,6 +378,7 @@
 
 #define SUBSLICE_UNIT_LEVEL_CLKGATE2		XE_REG_MCR(0x9528)
 #define   CPSSUNIT_CLKGATE_DIS			REG_BIT(9)
+#define   TDLUNIT_CLKGATE_DIS			REG_BIT(0)
 
 #define SSMCGCTL9530				XE_REG_MCR(0x9530)
 #define   RTFUNIT_CLKGATE_DIS			REG_BIT(18)
diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
index 32e7e2ba5a64..4c5766ca278d 100644
--- a/drivers/gpu/drm/xe/xe_wa.c
+++ b/drivers/gpu/drm/xe/xe_wa.c
@@ -307,6 +307,13 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr gt_was = XE_RTP_TABLE_SR(
 	  XE_RTP_RULES(GRAPHICS_VERSION(3510), GRAPHICS_STEP(A0, B0)),
 	  XE_RTP_ACTIONS(SET(GUC_INTR_CHICKEN, DISABLE_SIGNALING_ENGINES))
 	},
+
+	/* Xe3p_XPC */
+
+	{ XE_RTP_NAME("15019958655"),
+	  XE_RTP_RULES(GRAPHICS_VERSION(3511)),
+	  XE_RTP_ACTIONS(SET(SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKGATE_DIS))
+	},
 );
 EXPORT_SYMBOL_IF_KUNIT(gt_was);
 
-- 
2.43.0

