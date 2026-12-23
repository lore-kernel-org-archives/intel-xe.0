Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D56606A333
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JR4PHgBN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 904DA10E2B9;
	Wed, 23 Dec 2026 08:06:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AB5B10E9BD;
 Wed, 23 Dec 2026 08:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798013207; x=1829549207;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=1rMxJaIg9e405ctV+0lE/ErXsJij0xrSIFItfMhyCkY=;
 b=JR4PHgBNHirnf0btVObOfKheNToyd08FGg0pMB2Q4AE3OgC7TAsUST+8
 meEulLWaLvKlMyoYGDrKBRKuBeYb9HZkG+d6x7Cl5PAS1ZeL4zuTgVmua
 sZ2bcQk/5vycjCAbiVktHOC/6UiKZ8Ccpz6xgapkYwikCLfuI6ck6jPf4
 NciCEgFN+/o5BqTk3VCeMVqvUa6nTo0MWMMafey6jmCPdFTpIVw5VL+SR
 FwTA57EudJfa3NnZjee9hb+F0XTP8NLhwcVkIiacpkMtWx4ov6uuMRNpi
 wcUKCpSPRZhH64LApGGet3zjm5M5EXU66J4FG85d43YAmScilZY6MPd3g Q==;
X-CSE-ConnectionGUID: zIWh6ARbQhu4scc1fmZLHA==
X-CSE-MsgGUID: nhMF8BQeRtuv3ER43zvtNg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7263852"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7263852"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:06:46 -0800
X-CSE-ConnectionGUID: FamPzQVpSlyLXG24kaXybg==
X-CSE-MsgGUID: mF9EZLgURL2rx53fsYX8uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="20953628"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 00:06:45 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v7 5/5] drm/i915/display: Leave the PSR frame change to the
 joiner primary
Date: Wed, 23 Dec 2026 08:06:35 +0000
Message-ID: <20261223080635.932158-6-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223080635.932158-1-mika.kahola@intel.com>
References: <20261223080635.932158-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With PSR2 on joined pipes the secondary's DSB also sends the trans push
and polls the PSR2 status of the primary's transcoder. The poll gets no
response:

 [CRTC:354:pipe B] DSB 0 response timeout

Both are per transcoder and the primary already does them. Skip them
on the secondary. Do it in intel_vrr_send_push() and
intel_psr_wait_for_idle_dsb() so that the color DSB and the MMIO commit
are covered too. The color DSB of the secondary fails the same way:

 [CRTC:354:pipe B] DSB 1 response timeout

intel_vrr_send_push() sends the VRR push too, so that is also left to
the primary. VRR is not enabled with joiner, so nothing changes for it
today.

The DSBs of the joined pipes are not synchronised with each other, so
nothing guarantees that the secondary has armed its update before the
primary pushes. That is not changed here.

v2: Use intel_crtc_is_joiner_secondary() (Ville)
    Check inside intel_vrr_send_push() and
    intel_psr_wait_for_idle_dsb() (Sashiko)
v3: Add the Fixes tag (Sashiko)
    Note that the DSBs are not synchronised (Sashiko)
v4: Skip the wait in intel_psr_wait_for_idle_locked() as well (Jouni)
    Drop the check from intel_vrr_send_push() (Jouni)

Fixes: 82a273802e29 ("drm/i915/psr: Allow Panel Replay and PSR2 with joiner")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 191da79055a5..483b30e5f738 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3495,6 +3495,10 @@ void intel_psr_wait_for_idle_locked(const struct intel_crtc_state *new_crtc_stat
 	if (!new_crtc_state->has_psr)
 		return;
 
+	/* The joined pipes drive one transcoder, so wait once from the primary. */
+	if (intel_crtc_is_joiner_secondary(new_crtc_state))
+		return;
+
 	for_each_intel_encoder_mask_with_psr(display->drm, encoder,
 					     psr_encoder_mask(new_crtc_state)) {
 		struct intel_dp *intel_dp = enc_to_intel_dp(encoder);
@@ -3524,6 +3528,10 @@ void intel_psr_wait_for_idle_dsb(struct intel_dsb *dsb,
 	if (!new_crtc_state->has_psr || new_crtc_state->has_panel_replay)
 		return;
 
+	/* The joined pipes drive one transcoder, so wait once from the primary. */
+	if (intel_crtc_is_joiner_secondary(new_crtc_state))
+		return;
+
 	if (new_crtc_state->has_sel_update)
 		_psr2_ready_for_pipe_update_locked(new_crtc_state, dsb);
 	else
-- 
2.43.0

