Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B566606A33F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 06:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IvL4z6+u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2E2C10F1FB;
	Wed,  9 Dec 2026 06:14:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E25D710EB9A;
 Wed,  9 Dec 2026 06:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796796853; x=1828332853;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4Jie6N9ZTP6EFRY66AwPLtJ+nQptW2mGX5Pg3IKvHhI=;
 b=IvL4z6+u7f6gwHEDQyI0j/fF9ZMlc081mBMtkEwMRdSWMFKBrHomTtMn
 qlAu9g6ZsqLeBJrWp5S0t13rU7RN7JuMY8YIF8aRzsWsrwHgNVV+Ux6By
 fKtx7ABYl+oY8Ed3/7nDWoVJLF1kmNNehDH/ZQtMrfVmZg8lhj6k2tFqI
 V2yg5Co+YH85FSzQ60b5r7WdOA+bC3pH9z7BjNwtHhs62ovUUi79W/ypF
 rSdUeqbu31aGg24UKEM+Cd+UYYfC8wJHsJEUCv+TJj7/1AlF5YPX3PVOD
 gBYzf3+s1jM8JovjFd9U0e9OCjfKG+ibdCC4ykOCMhSucLuRYkFSwK3cI A==;
X-CSE-ConnectionGUID: eiH8roB9TNCzBRkfhAB3Qw==
X-CSE-MsgGUID: 9D1abaBGR7yVEZGFt3Hxfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5624163"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5624163"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 22:14:13 -0800
X-CSE-ConnectionGUID: pzl+fk29R66ZPbJtb5so1g==
X-CSE-MsgGUID: qMFq6ti3RRaNgrGvduCufg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15517837"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 22:14:11 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v4 07/17] drm/i915/display: Read out and verify pipelock state
Date: Wed,  9 Dec 2026 11:43:43 +0530
Message-Id: <20261209061353.3253273-8-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209061353.3253273-1-suraj.kandpal@intel.com>
References: <20261209061353.3253273-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read back the pipelock secondary config from TRANS_DDI_FUNC_CTL2 and
add it to the state checker and the crtc state dump.

Read the genlock enable bit on its own, whatever the genlock mode is,
so that genlock left on in any other mode, like primary or remote
secondary, gets flagged by the state checker instead of reading back as
not synced.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v2 -> v3:
- Read back and verify the genlock enable on its own (Ankit)

 .../drm/i915/display/intel_crtc_state_dump.c  |  6 +++++
 drivers/gpu/drm/i915/display/intel_ddi.c      | 23 ++++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_display.c  |  3 +++
 3 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
index 89103a298bae..fc62b1a93fe7 100644
--- a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
+++ b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
@@ -217,6 +217,12 @@ void intel_crtc_state_dump(const struct intel_crtc_state *pipe_config,
 		   transcoder_name(pipe_config->sync_primary_transcoder),
 		   pipe_config->sync_secondaries_mask);
 
+	if (HAS_PIPELOCK(display))
+		drm_printf(&p, "pipelock: enable: %s, tg start delay: %u, per frame sync: %s\n",
+			   str_yes_no(pipe_config->pipelock.enable),
+			   pipe_config->pipelock.tg_start_delay,
+			   str_yes_no(pipe_config->pipelock.per_frame_sync));
+
 	drm_printf(&p, "joiner: %s, pipes: 0x%x\n",
 		   intel_crtc_is_joiner_secondary(pipe_config) ? "secondary" :
 		   intel_crtc_is_joiner_primary(pipe_config) ? "primary" : "no",
diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index f0412d5cbc83..bdb8a568f9e4 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -3986,7 +3986,16 @@ static enum transcoder bdw_transcoder_master_readout(struct intel_display *displ
 {
 	u32 master_select;
 
-	if (DISPLAY_VER(display) >= 11) {
+	if (HAS_PIPELOCK(display)) {
+		u32 ctl2 = intel_de_read(display,
+					 TRANS_DDI_FUNC_CTL2(display, cpu_transcoder));
+
+		if ((ctl2 & GENLOCK_ENABLE) == 0 ||
+		    (ctl2 & GENLOCK_MODE_MASK) != GENLOCK_MODE_LOCAL_SECONDARY)
+			return INVALID_TRANSCODER;
+
+		master_select = REG_FIELD_GET(PORT_SYNC_MODE_MASTER_SELECT_MASK, ctl2);
+	} else if (DISPLAY_VER(display) >= 11) {
 		u32 ctl2 = intel_de_read(display,
 					 TRANS_DDI_FUNC_CTL2(display, cpu_transcoder));
 
@@ -4020,6 +4029,18 @@ static void bdw_get_trans_port_sync_config(struct intel_crtc_state *crtc_state)
 	crtc_state->sync_primary_transcoder =
 		bdw_transcoder_master_readout(display, crtc_state->cpu_transcoder);
 
+	if (HAS_PIPELOCK(display)) {
+		u32 ctl2 = intel_de_read(display,
+					 TRANS_DDI_FUNC_CTL2(display, crtc_state->cpu_transcoder));
+
+		crtc_state->pipelock.enable = ctl2 & GENLOCK_ENABLE;
+		if (crtc_state->pipelock.enable) {
+			crtc_state->pipelock.tg_start_delay =
+				REG_FIELD_GET(TG_START_DELAY_MASK, ctl2);
+			crtc_state->pipelock.per_frame_sync = ctl2 & PIPELOCK_PER_FRAME_SYNC;
+		}
+	}
+
 	for_each_cpu_transcoder_masked(display, cpu_transcoder, transcoders) {
 		enum intel_display_power_domain power_domain;
 		struct ref_tracker *trans_wakeref;
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index c5d8d1178dd6..30ead7ac459c 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -5627,6 +5627,9 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 
 	PIPE_CONF_CHECK_X(sync_secondaries_mask);
 	PIPE_CONF_CHECK_I(sync_primary_transcoder);
+	PIPE_CONF_CHECK_BOOL(pipelock.enable);
+	PIPE_CONF_CHECK_I(pipelock.tg_start_delay);
+	PIPE_CONF_CHECK_BOOL(pipelock.per_frame_sync);
 	PIPE_CONF_CHECK_X(joiner_pipes);
 
 	PIPE_CONF_CHECK_BOOL(dsc.config.block_pred_enable);
-- 
2.34.1

