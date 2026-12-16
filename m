Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090ED606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XAyWbt7C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7E201124A9;
	Wed, 16 Dec 2026 07:54:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4DAD10E7C3;
 Wed, 16 Dec 2026 07:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797407670; x=1828943670;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Lw5f3EjjA4IZ79GwdKQL1N6IUk4tfyDvD/vCLqLRAKc=;
 b=XAyWbt7CUAlRyrYnuGpCZwL4oiqMO8ewJ2G7vRpZoXRXtRUr0OKuSzgC
 fHsD8INq3MEdsJ9aEQTQ1v/SvfokudSolta56cJzr49RSs6CrFBWOWyOv
 sUH7qhJtjDpgTfiDVHpJgGrSLkg6Z/P2VOq5rcb2AyTHsTeD1xQQt94XO
 GwEAaewK5Hgw7CgQhA/ZWEfQ5Qfr39+iaEqi2OU3s05kx2tHMoFIukmKi
 L6Em9/6vP6/vPU1DloVzXsBLzwn6TiyoCtuGuvQl2r8taCNBvbN1MNBt0
 X8QFPqikYBnFnLgM0hImRsAQ2Erd6qcQS9RwnQgK9vS1WrYYqjJLLXCP7 A==;
X-CSE-ConnectionGUID: t8CMW/gxRGS+dgw2su6xCA==
X-CSE-MsgGUID: sao0/Gg4RtSHaxBPwc3nfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6505862"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6505862"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:54:30 -0800
X-CSE-ConnectionGUID: vvVG09FJS0G+YeOnAVFBKA==
X-CSE-MsgGUID: l9Pvf7X4T5mxLWde74HCJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17477558"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 23:54:29 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	intel-xe@lists.freedesktop.org
Subject: [RFC v1 1/6] drm/i915/vrr: Program transcoder VRR registers only from
 the joiner primary
Date: Wed, 16 Dec 2026 13:15:38 +0530
Message-ID: <20261216074543.2320876-2-mitulkumar.ajitkumar.golani@intel.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261216074543.2320876-1-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216074543.2320876-1-mitulkumar.ajitkumar.golani@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All pipes of a joined set share the primary's cpu_transcoder, and their
crtc states carry identical vrr.* values copied from the primary. The
commit path however runs once per pipe, so the transcoder gets
programmed by intel_vrr_set_transcoder_timings(), intel_vrr_enable()
and intel_vrr_disable() once for every joined pipe.

Skip the transcoder programming on joiner secondaries, as is already
done for PSR2_MAN_TRK_CTL. The checks live inside the helpers rather
than at the call sites so that the per-pipe bookkeeping around them,
e.g. intel_crtc_update_active_timings(), still runs for every pipe.

intel_vrr_get_config() and intel_vrr_is_push_sent() are only reading the
shared transcoder and remain valid for secondaries, so leave them alone.

No functional change without the joiner. With the joiner VRR is not yet
enabled, so this only drops redundant writes of identical values.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_vrr.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index e59345bd1d337..d7267d7b722f8 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -674,6 +674,9 @@ void intel_vrr_set_transcoder_timings(const struct intel_crtc_state *crtc_state)
 	if (!HAS_VRR(display))
 		return;
 
+	if (intel_crtc_is_joiner_secondary(crtc_state))
+		return;
+
 	/*
 	 * Bspec says:
 	 * "(note: VRR needs to be programmed after
@@ -1005,6 +1008,9 @@ void intel_vrr_enable(const struct intel_crtc_state *crtc_state)
 	if (!crtc_state->vrr.enable)
 		return;
 
+	if (intel_crtc_is_joiner_secondary(crtc_state))
+		return;
+
 	intel_vrr_set_vrr_timings(crtc_state);
 	intel_vrr_enable_dc_balancing(crtc_state);
 
@@ -1019,6 +1025,9 @@ void intel_vrr_disable(const struct intel_crtc_state *old_crtc_state)
 	if (!old_crtc_state->vrr.enable)
 		return;
 
+	if (intel_crtc_is_joiner_secondary(old_crtc_state))
+		return;
+
 	if (!intel_vrr_always_use_vrr_tg(display))
 		intel_vrr_tg_disable(old_crtc_state);
 
-- 
2.48.1

