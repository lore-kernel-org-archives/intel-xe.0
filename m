Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93A5606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 14:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZjqsTRB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B1E310FB34;
	Tue, 22 Dec 2026 14:48:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 674E610FB2D;
 Tue, 22 Dec 2026 14:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797950912; x=1829486912;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4eQAk+7MgdsAaglPKCBup928Sbb9MabCLppN6LamSqk=;
 b=PZjqsTRBnH52welAbGHGVBj5FOjGebqyFgyCetXnhBdNnLIceMMsCa17
 Sj3Ud3d+wvQlyPCT7xPqlYiW0fNB3zGqM1M/bXmmewmZqbhDilsqbGxiy
 /3O9U+4Tol/YJ48QjqkgGRTr891r/7B2xVDqgSAS31GomDxutm822n6rB
 msx5oi90Rh3/YyjrpSa3+9EhQpiuJLDrlky2+rHYA0NBWQWegHA9NeVyN
 3Lt8CoZfHWbQtijfgckekZz0o+Zo3yEQb1IM+I2D/RyZxseIrm0t0q19+
 xYqbWejYHEIljQLvNYbWP9CVQFxYGyv9UjY5JnEZwTlHlufXzaTHb4eRK Q==;
X-CSE-ConnectionGUID: Au9tOQ7eTA+SfIQpMgDWYg==
X-CSE-MsgGUID: A8vbDWRCTTiY+Jb2q4UENQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6993111"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6993111"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:48:31 -0800
X-CSE-ConnectionGUID: 0BTG7tAAQ0Se+iSrGbY2GQ==
X-CSE-MsgGUID: HvN+2JjyTjGFguY4zWxBLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="21008402"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.95])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:48:29 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org,
 Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
 Julien Pause <julien@julienpause.com>
Subject: [PATCH] drm/i915/vrr: Don't touch VRR timing registers on pre-MTL+HDMI
Date: Tue, 22 Dec 2026 16:48:25 +0200
Message-ID: <20261222144825.18196-1-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Apparently some ICL machines (eg. HP Laptop 15-dw2xxx) can still
hang when writing the VRR timing registers when using an HDMI output.
commit 93f3a267c3dd ("drm/i915/vrr: Configure VRR timings after
enabling TRANS_DDI_FUNC_CTL") fixed this for DP, but apparently
it's not sufficient for HDMI on some machines.

Sadly I wasn't able to reproduce this locally, but I don't have
the exact same machine. What I have is a Dell XPS 13 7390 2-in-1
which doesn't even have a real HDMI output, but I hacked the code
to add a fake one. No idea why some machines are more hangy
than others.

Avoid the problem by skipping the entire VRR state computation
for HDMI outputs on pre-MTL systems. HDMI+VRR timing generator
doesn't work on pre-MTL anyway, so computing the state is
pointless, and with no VRR state computed none of the VRR
timing registers will be written (only TRANS_VRR_CTL will be
written with 0, which is apparently fine).

Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Tested-by: Julien Pause <julien@julienpause.com>
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/18124
Fixes: dda7dcd9da73 ("drm/i915/vrr: Use fixed timings for platforms that support VRR")
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_vrr.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index 7aa1a3c9c111..9fc17fb9194b 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -490,6 +490,18 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
 	if (!HAS_VRR(display))
 		return;
 
+	/*
+	 * HDMI + VRR timing generator not supported prior to MTL, so
+	 * no point in computing any VRR state. Also some ICL machines
+	 * (eg. HP Laptop 15-dw2xxx) hang if VRR timing registers are
+	 * written while using an HDMI output, even if TRANS_DDI_FUNC_CTL
+	 * has already been enabled. Skipping the state computation
+	 * skips all writes to VRR timing registers.
+	 */
+	if (DISPLAY_VER(display) < 14 &&
+	    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
+		return;
+
 	if (adjusted_mode->flags & DRM_MODE_FLAG_INTERLACE)
 		return;
 
-- 
2.56.1

