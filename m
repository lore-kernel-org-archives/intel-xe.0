Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0BE606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VHb1zhOX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C25421124B1;
	Wed, 16 Dec 2026 07:54:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 700A51124AB;
 Wed, 16 Dec 2026 07:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797407677; x=1828943677;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3iZJdoH8UU05gmFljzi2i2rAQRtq2pZT8dNJl7aLsTw=;
 b=VHb1zhOXdHL4ejgSD+3CAe1YQSGNwpv5sovNJUsTXvca4iXrPPhFG7vt
 7X94AV1L6U9m0FHdnv2K2QfH8uqAxDD5oej69YbZgqzIWC29F0c4cpkNt
 YpFmH1tIn06LhyCfD4uUaEUdefbzB0QmY6v9+ILqV6QoBsliRsouIcK3x
 mGmXLtSZkovcbB7cQ0SCFz4Z6Yk4XncEVruFz+Em+8g+WjBIT6f27hnxV
 8fx7iSXkIHJSzqqPIdR0gn1KLgpaAoQcOqryeRTn+O81jXsCM2ObvlRZ7
 Me6vZUlH5diXCfDmVp/FIggEE1EEVsxE/6WttwfYl8ZtuZOowEHYy9gR8 w==;
X-CSE-ConnectionGUID: g6y1bD+4TICnGSGfVdEzSQ==
X-CSE-MsgGUID: trltiJe/RMiXDaUo3SujWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6505868"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6505868"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:54:35 -0800
X-CSE-ConnectionGUID: MS66aWe4S8WXubu/yPedOg==
X-CSE-MsgGUID: 5wvyKP3NTOiQHa8R20BSMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17477593"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 23:54:34 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	intel-xe@lists.freedesktop.org
Subject: [RFC v1 5/6] drm/i915/vrr: Don't enable DC balance with joiner
Date: Wed, 16 Dec 2026 13:15:42 +0530
Message-ID: <20261216074543.2320876-6-mitulkumar.ajitkumar.golani@intel.com>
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

VRR DC balance is driven by the PIPEDMC, which is per pipe, and its
programming and the DSB commit handling around it are only done for the
pipe whose state is being committed. None of that is coordinated across
the pipes of a joined set.

intel_vrr_dc_balance_possible() only checks for PIPE A/B, so a joiner
configuration whose primary is PIPE A/B would get DC balance enabled
once VRR is allowed with the joiner.

Explicitly keep DC balance disabled with the joiner.

No functional change yet as VRR is not enabled with the joiner.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_vrr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index b828d99697c0a..d7ca4d6e65e80 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -449,6 +449,10 @@ intel_vrr_dc_balance_compute_config(struct intel_crtc_state *crtc_state)
 	    !crtc_state->vrr.enable || !display->params.enable_dc_balance)
 		return;
 
+	/* DC balance is driven by the per-pipe PIPEDMC, not wired up for joiner */
+	if (crtc_state->joiner_pipes)
+		return;
+
 	crtc_state->vrr.dc_balance.vmax = crtc_state->vrr.vmax;
 	crtc_state->vrr.dc_balance.vmin = crtc_state->vrr.vmin;
 	crtc_state->vrr.dc_balance.max_increase =
-- 
2.48.1

