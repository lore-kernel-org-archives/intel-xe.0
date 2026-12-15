Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C2606A332
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iBUWrGQt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A918210EBF4;
	Tue, 15 Dec 2026 03:23:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFD9110E859;
 Tue, 15 Dec 2026 03:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305021; x=1828841021;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4Jie6N9ZTP6EFRY66AwPLtJ+nQptW2mGX5Pg3IKvHhI=;
 b=iBUWrGQt+bt32XCwE0KWrr3U/q08nCfcsX93m3EsCpqauDjCLyIuTuDl
 IQXnVGGSdyomyXjoRh4QGuTKt8sxDNe+EvEpoKv4M4aKQZQLOjus0jv0H
 8Mt85mzeFyv0COKQth6P8yCMT2LJ0HaUuSdguG3Kxk20tvika/+gRlejP
 aFuybjbBHe5HZxLpOt7aHn3ZAFyJ4Z4jmeHFBMLZDr/oY7V6aJEp5e0cu
 9UZhzOV48UCRo+T2s+QD2UQy8C3NkrbLqjEPGUflDm3NVmyZbdH3sWZI0
 4vrG8qc50FSoWFwYNz5H52XogMxhgd/o9W0rTwTQA+vpBb/R++tbAWyMf g==;
X-CSE-ConnectionGUID: ON1MEzAgSCutAVJcFVGs9Q==
X-CSE-MsgGUID: K1tFhbBASQuGKfMVFniqXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6372377"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6372377"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:23:39 -0800
X-CSE-ConnectionGUID: /KtDwg2aRHavdaQebmEs6g==
X-CSE-MsgGUID: oLcifGERRDehfvs2MBRseg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16935796"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 19:23:37 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v10 07/18] drm/i915/display: Read out and verify pipelock state
Date: Tue, 15 Dec 2026 08:53:10 +0530
Message-Id: <20261215032321.1614255-8-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215032321.1614255-1-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

