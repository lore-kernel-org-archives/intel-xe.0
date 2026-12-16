Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB581606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GlfHZQoA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 660021124B3;
	Wed, 16 Dec 2026 07:54:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E89BE1124AE;
 Wed, 16 Dec 2026 07:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797407679; x=1828943679;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5xUCn4KLSy9VDZrCAyJzQ8hbXYn/qvw89UvmK5aq6oU=;
 b=GlfHZQoAr1YoJuBuue9hahgMHtrEs7z38gYPC5U2JcvOsr+yh6OZBdiD
 H5OiKYRQPgmV/bjhJB315DVlWpBxBubZ5VPmtMSLdsTcTuw+qKbsDW6WR
 RZ4h/OuPMiT7Mm+RrKkqX2gKigwGbzrwHtVqfVKye02LNAp6bjlfIF3Kh
 O9d9cAfSCXP8nww6tPdJtfb3BljiEUcsxcXHpG44brBzxkP+DYh6IPqnl
 0JfWyeO3yBzFAFOZZ1smFEr3QAfQsSw5NthhXf2nTVI5qlL7fMiUlyF7f
 Rqkfg1TRr340VhgP+AwGJwDd1cvaC33QCU2U3EK6cUT7FAus1PxKTRb5L A==;
X-CSE-ConnectionGUID: +c6r10e0RiSokt/48UtvLg==
X-CSE-MsgGUID: A6LX6enQTzOwJbo+6monaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6505870"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6505870"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:54:36 -0800
X-CSE-ConnectionGUID: q9TTf7F3RIq4Q/NQ7n1ptw==
X-CSE-MsgGUID: dqMgTb6BTsWLw6vWNl8Xwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17477600"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 23:54:36 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	intel-xe@lists.freedesktop.org
Subject: [RFC v1 6/6] drm/i915/vrr: Allow VRR with joiner on platforms always
 using VRR TG
Date: Wed, 16 Dec 2026 13:15:43 +0530
Message-ID: <20261216074543.2320876-7-mitulkumar.ajitkumar.golani@intel.com>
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

VRR with the joiner was restricted to fixed refresh rate because the
transcoder level programming was not correctly sequenced against the
pipe level programming of the joined pipes. That is now handled:
- the transcoder VRR/LRR programming is done only from the joiner
  primary,
- the VRR push is sent only from the joiner primary,
- VRR with joiner uses MMIO commits, where the joiner primary is
  updated after all the secondaries,
- DC balance is kept disabled with the joiner.

On platforms that always use the VRR timing generator, the timing
generator is enabled once per joined set from the encoder enable hook,
and the commit time work is limited to the vmin/vmax/flipline update
and the push. Allow VRR and LRR with the joiner on those platforms.
Other platforms keep using only fixed refresh rate with the joiner.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_vrr.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index d7ca4d6e65e80..6e50e7bbc4ea0 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -499,14 +499,11 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
 		intel_vrr_is_in_range(connector, drm_mode_vrefresh(adjusted_mode));
 
 	/*
-	 * Allow fixed refresh rate with VRR Timing Generator.
-	 * For now set the vrr.in_range to 0, to allow fixed_rr but skip actual
-	 * VRR and LRR.
-	 * #TODO For actual VRR with joiner, we need to figure out how to
-	 * correctly sequence transcoder level stuff vs. pipe level stuff
-	 * in the commit.
+	 * Allow VRR with joiner only where the VRR timing generator is always
+	 * enabled. Elsewhere allow just fixed refresh rate with the VRR timing
+	 * generator, skipping actual VRR and LRR.
 	 */
-	if (crtc_state->joiner_pipes)
+	if (crtc_state->joiner_pipes && !intel_vrr_always_use_vrr_tg(display))
 		crtc_state->vrr.in_range = false;
 
 	vmin = intel_vrr_compute_vmin(crtc_state);
-- 
2.48.1

