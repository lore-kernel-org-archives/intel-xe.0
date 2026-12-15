Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D33606A322
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=afiSe8S2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19C5710EC0C;
	Tue, 15 Dec 2026 03:24:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DB4610EB50;
 Tue, 15 Dec 2026 03:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305026; x=1828841026;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=gLLywAjPCLh7bwF03NYTpb6wUB9ETDzEyQRxlf17MIg=;
 b=afiSe8S2cSqEw0mRIuR2FzHy//+mhX+FWp4uw/nNORv/nkQO7DREufdq
 rVVhB0PRNaDzpHnI6M+bDV3/EFY4IeCjP6LRwMSSrOiwQD7PRRgDn5L2o
 YLbZbtTwJPKgyaDzIiDkBpXvb6f6/J7GgNMBbdfDxCcUa3d7NTc4Yp2Nf
 ZFO90uz+yGU02vodsCQYdfZ8tkikVzshX7y+oVrikIBVjGiXyllr7o8Lo
 XS12y0gKzVB4g5FkFCBzuYEyzSYOrHH/jac8b87TxCP0Y73/XbjNHwUlG
 izBQKOUJ4n/RgN4jGny9EU4JbfrqjmOV1ambt3q0o8vencM0jQsidI1we A==;
X-CSE-ConnectionGUID: 1XwtqZxnQc67HQ7OUnEjgw==
X-CSE-MsgGUID: 7OypT7bCQ4q5umJIVj7xjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6372385"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6372385"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:23:44 -0800
X-CSE-ConnectionGUID: hEAckIVxSYCW5LPgrTe7uw==
X-CSE-MsgGUID: 1xXhM7nuTAOPs29q3J4AcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16935835"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 19:23:42 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v10 10/18] drm/i915/display: Add HAS_PORT_SYNC()
Date: Tue, 15 Dec 2026 08:53:13 +0530
Message-Id: <20261215032321.1614255-11-suraj.kandpal@intel.com>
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

Add a macro for the platforms that use transcoder port sync, instead of
open coding the display version range where the port sync group is
computed. Pipelock is going to need its own check next to it.

No functional change.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi.c            | 2 +-
 drivers/gpu/drm/i915/display/intel_display_device.h | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index bdb8a568f9e4..c1d920b7c502 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -4677,7 +4677,7 @@ intel_ddi_port_sync_transcoders(struct intel_atomic_state *state,
 	 * From, xe3lpd onwards we have defeatured this with reference to
 	 * Wa_16024710867
 	 */
-	if (!IS_DISPLAY_VER(display, 9, 30))
+	if (!HAS_PORT_SYNC(display))
 		return 0;
 
 	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
index c6a5409e2db0..769a634f5a7e 100644
--- a/drivers/gpu/drm/i915/display/intel_display_device.h
+++ b/drivers/gpu/drm/i915/display/intel_display_device.h
@@ -196,6 +196,7 @@ struct intel_display_platforms {
 #define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 35)
 #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >= 35)
 #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >= 14)
+#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
 #define HAS_PSR(__display)		(DISPLAY_INFO(__display)->has_psr)
 #define HAS_PSR_HW_TRACKING(__display)	(DISPLAY_INFO(__display)->has_psr_hw_tracking)
 #define HAS_PSR2_SEL_FETCH(__display)	(DISPLAY_VER(__display) >= 12)
-- 
2.34.1

