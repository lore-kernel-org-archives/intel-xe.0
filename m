Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B47606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 02:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U5c+qg/x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0F5310E0E0;
	Fri, 11 Dec 2026 02:54:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7407010E0E0;
 Fri, 11 Dec 2026 02:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796957648; x=1828493648;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4iVPsebOfhlnkrdnGdHOyV6vK6feTDFsre39o8tAF2A=;
 b=U5c+qg/xucHyZ/M2dhIOMT+jUv0VmDBEfqASOw90Q15RVU12x1DG17pf
 LdJoTLHSZd9/kSdT9OEYP41lNWAC+IOLNlJ8xiDlp8+AjN18F6zK+Q+AI
 S+M51QAfNHnGijZoaiY5FebBLJXvKs/xF6641jyWBURjeuhPvY59dxjsT
 UszozOaVTplTG3Mkbq0O9tzOC4FzmKLZhdm3MxZwWS/owDGSj8Xg+gVIf
 3mSWajMnVFLzwqYqGVzrp3dGm5fdxXVMxzDeTvYWuSC36vnKHQIOOnqe7
 fsnX10RGakyMtAsMaVBd31dM7hnuhvbSI2TrZK9p+EUuIsw5ULcA6mc0j A==;
X-CSE-ConnectionGUID: 6r1rAJAdQkeM+rxn5MacGQ==
X-CSE-MsgGUID: JoFilYQQTl2jKvx9zXIRsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5877333"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5877333"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 18:54:07 -0800
X-CSE-ConnectionGUID: L9eCKMQYRcClaC7N6vO6zg==
X-CSE-MsgGUID: sqXrSIefTJGjd/aQ29awcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16162540"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 18:54:06 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH] drm/i915/hdmi: Avoid KBL enc_en WA when crtc is NULL
Date: Fri, 11 Dec 2026 08:08:44 +0530
Message-ID: <20261211023844.1826391-1-ankit.k.nautiyal@intel.com>
X-Mailer: git-send-email 2.50.1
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kbl_repositioning_enc_en_signal() gets the pipe from
connector->base.state->crtc. It can also run from the HDCP link check
worker during re-authentication.

If the output is being disabled, the new connector state with a NULL
crtc may already be swapped in before intel_hdcp_disable() runs,
leading to a NULL pointer dereference.

Bail out with an error when there is no crtc.

Fixes: 7412826c078b ("drm/i915: Fix KBL HDCP2.2 encrypt status signalling")
Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_hdmi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index 834900b0d11a..ec5c7899d4d4 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -1528,6 +1528,14 @@ static int kbl_repositioning_enc_en_signal(struct intel_connector *connector,
 	u32 scanline;
 	int ret;
 
+	if (!crtc) {
+		drm_dbg_kms(display->drm,
+			    "[CONNECTOR:%d:%s] no crtc, skipping KBL enc_en WA\n",
+			    connector->base.base.id, connector->base.name);
+
+		return -EINVAL;
+	}
+
 	for (;;) {
 		scanline = intel_de_read(display,
 					 PIPEDSL(display, crtc->pipe));
-- 
2.50.1

