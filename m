Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19282606A32E
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+OM8OxB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C15061124AB;
	Wed, 16 Dec 2026 07:54:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 470761124A6;
 Wed, 16 Dec 2026 07:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797407671; x=1828943671;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qFhripk+e7avW3/SUiW7eQI4ahT4aUsILhmB9JHIw+M=;
 b=l+OM8OxBR/0PkB/mqsgMYgMDRAJ3P+Tc0uxBxWbRUPy2mwC6uviPf5o/
 cAy1Aev+flBmIwYU2j4tL52IqJVESKVvrCf5YRow0lhZjy/wv1q0LD+wu
 6HKNaP7sQhuF6rGlyP7JwpTaYAXDHVhmt3nM0tnm/ccfb0wRsQu9mKtuq
 XQKRzZChgTv6CssHu3D1mK0JCPsb9tYSXqvTUuS+mXVqsZC8iORa9BANm
 OQX2ci8JWLvuTrYvHoj6a5uxhJhe0Gwka7KsiS9NM2ge4VEFsZfOjvx3e
 N88TU+6jFim+GHSTqLZcOjY7GKFAtdJr7+Dh7meZOpUv2SiLkvIaKGx+K A==;
X-CSE-ConnectionGUID: cU5u0Q3SQpakEicsvBierg==
X-CSE-MsgGUID: E3JnuJHjTLS6X3oDDBMIIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6505864"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6505864"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:54:31 -0800
X-CSE-ConnectionGUID: wdriM1/2StWJ65bRI8cJnw==
X-CSE-MsgGUID: pySuyqLGQFCY5xAfswNx3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17477564"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 23:54:30 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	intel-xe@lists.freedesktop.org
Subject: [RFC v1 2/6] drm/i915/display: Skip LRR transcoder updates on joiner
 secondaries
Date: Wed, 16 Dec 2026 13:15:39 +0530
Message-ID: <20261216074543.2320876-3-mitulkumar.ajitkumar.golani@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The update_lrr block in intel_pipe_fastset() reprograms the transcoder
vertical timings, the CMTG timings and the VRR timings. All of these are
transcoder level, but intel_pipe_fastset() runs for every pipe of a
joined set, so the shared transcoder gets programmed once per pipe.

This can already happen today on platforms that always use the VRR
timing generator, where allow_vblank_delay_fastset() may set update_lrr
for a joiner configuration.

Only do the LRR transcoder programming from the joiner primary. The
per-pipe uses of update_lrr (vblank evasion, active timings update) are
not affected.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29f..2e6b0a7de5bbb 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6882,7 +6882,8 @@ static void intel_pipe_fastset(const struct intel_crtc_state *old_crtc_state,
 		intel_cmtg_set_m_n(new_crtc_state);
 	}
 
-	if (new_crtc_state->update_lrr) {
+	if (new_crtc_state->update_lrr &&
+	    !intel_crtc_is_joiner_secondary(new_crtc_state)) {
 		intel_set_transcoder_timings_lrr(new_crtc_state, new_crtc_state->cpu_transcoder);
 		intel_cmtg_set_timings(new_crtc_state, LRR);
 		intel_vrr_set_fixed_rr_timings(new_crtc_state, new_crtc_state->cpu_transcoder);
-- 
2.48.1

