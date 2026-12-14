Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2992606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BJxRSslj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8392310E670;
	Mon, 14 Dec 2026 05:05:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49D9410E588;
 Mon, 14 Dec 2026 05:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797224724; x=1828760724;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6j9Poy5us9RrGFXhXvHFdirGXBkmuAXxXozzw1k34yY=;
 b=BJxRSsljl/z91dBKr/kGOqITJnLQFNKiXcjqrr+r1/fAwG9YgA9uUOXh
 JzQnccV6jNJmglzL7MbFxM1z2/vbL4u5PmbjKmvK7B08rfxLK8eCSABay
 VqPIPCmArcPRRYnsZQENKRPaonQ0iFuPqEhTK5xW0rT4/gX0/Bx5Rl/oT
 sZzW8tGtU66Z0exGRT9bqnbxKsHtF2pZEmL847pKumSmy+kOUWWId7ur+
 C3u/VCfwLf3dfftv6KzIOSAgLfEQfC9jgybkzcRwEVSZMWLC3i3rwWk9X
 0DjURXkkezO/6zL4wh7VG01S+hWRMTZrGMSsfgcROMZIGb9nNAkQTDRoE w==;
X-CSE-ConnectionGUID: pybBMCL8Q+el1RSXrOk9sg==
X-CSE-MsgGUID: UH3DcbucTMaZVMZNld/+cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6305765"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6305765"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:05:23 -0800
X-CSE-ConnectionGUID: f5FVzcGaQ/iegw325kU0xg==
X-CSE-MsgGUID: ZnomxDdAT026qsYzajVHYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17109052"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa010.fm.intel.com with ESMTP; 13 Dec 2026 21:05:22 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v9 04/18] drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
Date: Mon, 14 Dec 2026 10:34:50 +0530
Message-Id: <20261214050503.1231136-5-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214050503.1231136-1-suraj.kandpal@intel.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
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

On platforms with pipelock, set up a sync secondary as a local genlock
secondary of its primary instead of enabling port sync. Track the
genlock enable separately in the crtc state, so that it can be verified
on its own. The primary itself needs no programming. This has to be
done before TRANS_DDI_FUNC_CTL is enabled, which is where the port sync
config is written today, so reuse that.

Nothing computes a sync group on these platforms yet.

Bspec: 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v2 -> v3:
- Track the genlock enable in pipelock.enable (Ankit)

 drivers/gpu/drm/i915/display/intel_ddi.c      | 24 +++++++++++++++++--
 .../drm/i915/display/intel_display_types.h    |  7 ++++++
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index eb41895988b5..7e813b09391c 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -488,6 +488,22 @@ static u32 bdw_trans_port_sync_master_select(enum transcoder master_transcoder)
 		return master_transcoder + 1;
 }
 
+static u32 pipelock_ctl2_val_get(const struct intel_crtc_state *crtc_state)
+{
+	u32 val;
+
+	if (!crtc_state->pipelock.enable)
+		return 0;
+
+	val = GENLOCK_ENABLE | GENLOCK_MODE_LOCAL_SECONDARY |
+		TG_START_DELAY(crtc_state->pipelock.tg_start_delay);
+
+	if (crtc_state->pipelock.per_frame_sync)
+		val |= PIPELOCK_PER_FRAME_SYNC;
+
+	return val;
+}
+
 static void
 intel_ddi_config_transcoder_dp2(const struct intel_crtc_state *crtc_state,
 				bool enable)
@@ -639,8 +655,12 @@ void intel_ddi_enable_transcoder_func(struct intel_encoder *encoder,
 			u8 master_select =
 				bdw_trans_port_sync_master_select(primary_transcoder);
 
-			ctl2 |= PORT_SYNC_MODE_ENABLE |
-				PORT_SYNC_MODE_MASTER_SELECT(master_select);
+			if (HAS_PIPELOCK(display))
+				ctl2 |= pipelock_ctl2_val_get(crtc_state);
+			else
+				ctl2 |= PORT_SYNC_MODE_ENABLE;
+
+			ctl2 |= PORT_SYNC_MODE_MASTER_SELECT(master_select);
 		}
 
 		intel_de_write(display,
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index 4e42c710ead4..5ecd5f1154f4 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -1395,6 +1395,13 @@ struct intel_crtc_state {
 	/* Bitmask of secondary transcoders synced to this one */
 	u16 sync_secondaries_mask;
 
+	/* Only valid on a pipelock secondary */
+	struct {
+		bool enable;
+		u16 tg_start_delay;
+		bool per_frame_sync;
+	} pipelock;
+
 	/* Only valid on TGL+ */
 	enum transcoder mst_master_transcoder;
 
-- 
2.34.1

