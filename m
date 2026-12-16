Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C909606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BejEpelA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 375FF10E968;
	Wed, 16 Dec 2026 13:35:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5ADE21128DF
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428097; x=1828964097;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=WJ5LWK4S0Jb6YBTexNqm+gEN9a7dWoOxtIxMW1Wp2sk=;
 b=BejEpelAk7TrYKJcqQKWOYycETxuLPNRe0I+cGAAIqXGTfnzDCyDXMHt
 qmudHXcfwML4Zf8hekQLsalvK2DMMK+EPKSoGjKQExTiFYriIrBlagRfv
 czCgwujH3YTwcvPcA1hsmQU/pO98SCU+TNv2p84xJUN6T9vBzgpWnnkBv
 9Hz+usWKEs3nzPl8RMehbUAle+8Cb+LhOZNR/DnfZPKoDyhMooUhxr6GJ
 q82oOtyJOY8I1uxCSuCGUwaDNTiTFBpIbGfT1qCtqDE+0dubhz8C5Pl+V
 vzHX9c2boo2oAi4zXKYkVCmiMk/o2JvHPnQbI9JIqsVhSCTILM3TO01RL Q==;
X-CSE-ConnectionGUID: LJfIdzdWSpaPxSi3yT8q0w==
X-CSE-MsgGUID: Ty7Oz477SZG4AhHskiccSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418759"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418759"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:57 -0800
X-CSE-ConnectionGUID: QP66PZBTS5Ot4lJlu3RkYA==
X-CSE-MsgGUID: T4HZnYSJSr+R9cPrFQLYCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069390"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:55 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 11/15] drm/xe/guc: Register VF-accessible registers for error
 capture
Date: Wed, 16 Dec 2026 19:04:38 +0530
Message-ID: <20261216133426.526063-28-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Separate the capture register set into common and PF only register sets
and register common register sets for both PF and VF.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_capture.c | 66 ++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index e528b3e9d158..49a15f86eca8 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -106,13 +106,11 @@ struct __guc_capture_parsed_output {
 	{ FORCEWAKE_GT,			REG_32BIT,	0,	0,	0,	"FORCEWAKE_GT"}
 
 #define COMMON_BASE_ENGINE_INSTANCE \
-	{ RING_HWSTAM(0),		REG_32BIT,	0,	0,	0,	"HWSTAM"}, \
 	{ RING_HWS_PGA(0),		REG_32BIT,	0,	0,	0,	"RING_HWS_PGA"}, \
 	{ RING_HEAD(0),			REG_32BIT,	0,	0,	0,	"RING_HEAD"}, \
 	{ RING_TAIL(0),			REG_32BIT,	0,	0,	0,	"RING_TAIL"}, \
 	{ RING_CTL(0),			REG_32BIT,	0,	0,	0,	"RING_CTL"}, \
 	{ RING_MI_MODE(0),		REG_32BIT,	0,	0,	0,	"RING_MI_MODE"}, \
-	{ GFX_MODE(0),			REG_32BIT,	0,	0,	0,	"GFX_MODE"}, \
 	{ RING_ESR(0),			REG_32BIT,	0,	0,	0,	"RING_ESR"}, \
 	{ RING_EMR(0),			REG_32BIT,	0,	0,	0,	"RING_EMR"}, \
 	{ RING_EIR(0),			REG_32BIT,	0,	0,	0,	"RING_EIR"}, \
@@ -138,6 +136,10 @@ struct __guc_capture_parsed_output {
 	{ RING_BUFFER_HEAD_PREEMPT_REG(0),		REG_32BIT, 0,	0,	0,	"RING_BUFFER_HEAD_PREEMPT_REG"}, \
 	{ RING_BB_ADDR_DIFF(0),		REG_32BIT, 0,	0,	0,	"RING_BB_ADDR_DIFF"} \
 
+#define COMMON_BASE_ENGINE_INSTANCE_PF_ONLY \
+	{ RING_HWSTAM(0),               REG_32BIT,      0,      0,      0,      "HWSTAM"}, \
+	{ GFX_MODE(0),                  REG_32BIT,      0,      0,      0,      "GFX_MODE"}
+
 #define COMMON_XELP_RC_CLASS \
 	{ RCU_MODE,			REG_32BIT,	0,	0,	0,	"RCU_MODE"}
 
@@ -168,10 +170,12 @@ struct __guc_capture_parsed_output {
 	{ RING_CSPWRFSM(0),		REG_32BIT,	0,	0,	0,	"RING_CSPWRFSM"}, \
 	{ RING_CSBEFSM(0),		REG_32BIT,	0,	0,	0,	"RING_CSBEFSM"}, \
 	{ RING_CSFE_GLB_CHICKEN3(0),	REG_32BIT,	0,	0,	0,	"RING_CSFE_GLB_CHICKEN3"}, \
-	{ RING_PSMI_CTL(0),		REG_32BIT,	0,	0,	0,	"RING_PSMI_CTL"}, \
 	{ RING_INSTPS(0),		REG_32BIT,	0,	0,	0,	"RING_INSTPS"}, \
 	{ RING_BB_STATE(0),		REG_32BIT,	0,	0,	0,	"RING_BB_STATE"}
 
+#define XE3P_CS_DEBUG_INSTANCE_PF_ONLY \
+	{ RING_PSMI_CTL(0),		REG_32BIT,	0,	0,	0,	"RING_PSMI_CTL"}
+
 /*
  * CS_CHICKEN1 has GPGPU/3D preempt bits; keep with RCS/CCS only.
  * RCS+CCS share GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE, so these cannot
@@ -193,6 +197,7 @@ static const struct __guc_mmio_reg_descr xe_lp_global_regs[] = {
 /* Render / Compute Per-Engine-Instance */
 static const struct __guc_mmio_reg_descr xe_rc_inst_regs[] = {
 	COMMON_BASE_ENGINE_INSTANCE,
+	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
 };
 
 /* Render / Compute Engine-Class */
@@ -209,6 +214,11 @@ static const struct __guc_mmio_reg_descr xe_hpg_rc_class_regs[] = {
 /* Media Decode/Encode Per-Engine-Instance */
 static const struct __guc_mmio_reg_descr xe_vd_inst_regs[] = {
 	COMMON_BASE_ENGINE_INSTANCE,
+	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
+};
+
+static const struct __guc_mmio_reg_descr xe_vd_inst_regs_vf[] = {
+	COMMON_BASE_ENGINE_INSTANCE,
 };
 
 /* Video Enhancement Engine-Class */
@@ -219,23 +229,45 @@ static const struct __guc_mmio_reg_descr xe_vec_class_regs[] = {
 /* Video Enhancement Per-Engine-Instance */
 static const struct __guc_mmio_reg_descr xe_vec_inst_regs[] = {
 	COMMON_BASE_ENGINE_INSTANCE,
+	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
 };
 
-#define XE_BLT_INST_REGS \
-	COMMON_BASE_ENGINE_INSTANCE
+static const struct __guc_mmio_reg_descr xe_vec_inst_regs_vf[] = {
+	COMMON_BASE_ENGINE_INSTANCE,
+};
 
 /* Blitter Per-Engine-Instance */
 static const struct __guc_mmio_reg_descr xe_blt_inst_regs[] = {
-	XE_BLT_INST_REGS,
+	COMMON_BASE_ENGINE_INSTANCE,
+	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
+};
+
+static const struct __guc_mmio_reg_descr xe_blt_inst_regs_vf[] = {
+	COMMON_BASE_ENGINE_INSTANCE,
 };
 
 /* XE_LP - GSC Per-Engine-Instance */
 static const struct __guc_mmio_reg_descr xe_lp_gsc_inst_regs[] = {
 	COMMON_BASE_ENGINE_INSTANCE,
+	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
+};
+
+static const struct __guc_mmio_reg_descr xe_lp_gsc_inst_regs_vf[] = {
+	COMMON_BASE_ENGINE_INSTANCE,
 };
 
 /* Render / Compute Per-Engine-Instance */
 static const struct __guc_mmio_reg_descr xe3p_rc_inst_regs[] = {
+	COMMON_BASE_ENGINE_INSTANCE,
+	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY,
+	XE3P_BASE_ENGINE_INSTANCE,
+	XE3P_CS_DEBUG_INSTANCE,
+	XE3P_CS_DEBUG_INSTANCE_PF_ONLY,
+	XE3P_RC_CS_PREEMPT_INSTANCE,
+	XE3P_RC_SLICE_INSTANCE,
+};
+
+static const struct __guc_mmio_reg_descr xe3p_rc_inst_regs_vf[] = {
 	COMMON_BASE_ENGINE_INSTANCE,
 	XE3P_BASE_ENGINE_INSTANCE,
 	XE3P_CS_DEBUG_INSTANCE,
@@ -245,7 +277,15 @@ static const struct __guc_mmio_reg_descr xe3p_rc_inst_regs[] = {
 
 /* Xe3p Blitter Per-Engine-Instance */
 static const struct __guc_mmio_reg_descr xe3p_blt_inst_regs[] = {
-	XE_BLT_INST_REGS,
+	COMMON_BASE_ENGINE_INSTANCE,
+	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY,
+	XE3P_CS_DEBUG_INSTANCE,
+	XE3P_CS_DEBUG_INSTANCE_PF_ONLY,
+	XE3P_BCS_ONLY_INSTANCE,
+};
+
+static const struct __guc_mmio_reg_descr xe3p_blt_inst_regs_vf[] = {
+	COMMON_BASE_ENGINE_INSTANCE,
 	XE3P_CS_DEBUG_INSTANCE,
 	XE3P_BCS_ONLY_INSTANCE,
 };
@@ -307,16 +347,28 @@ static const struct __guc_mmio_reg_descr_group xe3p_lists[] = {
 	MAKE_REGLIST(xe_lp_global_regs, PF, GLOBAL, 0),
 	MAKE_REGLIST(xe_hpg_rc_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
 	MAKE_REGLIST(xe3p_rc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
+	MAKE_REGLIST(xe3p_rc_inst_regs_vf, VF, ENGINE_INSTANCE,
+		     GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
 	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
+	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
 	MAKE_REGLIST(xe_vd_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
+	MAKE_REGLIST(xe_vd_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
 	MAKE_REGLIST(xe_vec_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
+	MAKE_REGLIST(xe_vec_class_regs, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
 	MAKE_REGLIST(xe_vec_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
+	MAKE_REGLIST(xe_vec_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
 	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
+	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
 	MAKE_REGLIST(xe3p_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
+	MAKE_REGLIST(xe3p_blt_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
 	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
+	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
 	MAKE_REGLIST(xe_lp_gsc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
+	MAKE_REGLIST(xe_lp_gsc_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
 	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_PAGING),
+	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_PAGING),
 	MAKE_REGLIST(xe_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_PAGING),
+	MAKE_REGLIST(xe_blt_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_PAGING),
 	{}
 };
 static const char * const capture_list_type_names[] = {
-- 
2.53.0

