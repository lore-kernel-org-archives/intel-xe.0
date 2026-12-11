Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E6E606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LrMIoLvP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3B4910E34D;
	Fri, 11 Dec 2026 06:09:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 126FB10E512;
 Fri, 11 Dec 2026 06:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796969362; x=1828505362;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=7U2XNANSVqbGDiEF7XhMKL2+DA4jIVd4gk8tGTeyhsg=;
 b=LrMIoLvPNMKbgDn8okxjB8N9jqQGGxndful+UM2LBAWg6p/c+he0MX72
 zGI9FSVkqvKM+RDijdbY3JgtUkU+PU3hkWhThZ85XGa4U8/8bDPnc7lZN
 HozIKv6Zx4FP8FQT0oBFY2l86h7BlMnjvuDUUkr+8G+j2KbT4mzTM+inF
 uW6D7Ksjf0H/MRmFyW0Bugn324Gh02BMlaz0YQjBofsjucqb+sGRkiphG
 238ocjg/FWMkJgx34P/Le0zL/IKxWVahGxOPLTMAiskcWoZ/8sW8yIELT
 9N06dDJckw9bs0zIFkIPydvYWevSxjyCDq/oOao8Ga1zrLvAa/Sp795Ge g==;
X-CSE-ConnectionGUID: N449ySW1SK60KlaMt1sGeg==
X-CSE-MsgGUID: iChR0kiWQpmjalIjMcyRUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5875181"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5875181"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:08:25 -0800
X-CSE-ConnectionGUID: Fvj2/2kKSt+qJpgWN9oAJQ==
X-CSE-MsgGUID: UbM4oYifRnKoBMJEfx7EjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15731867"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:08:23 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH] drm/i915/display: Set conn_state crtc during sanitize encoder
 disable
Date: Fri, 11 Dec 2026 11:23:03 +0530
Message-ID: <20261211055303.2030126-1-ankit.k.nautiyal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_sanitize_encoder() calls the encoder disable hooks before the
connector atomic state is updated, so conn_state->crtc can still be NULL.
Hooks like vlv_disable_backlight() use it and can oops.

Temporarily set conn_state->crtc along with best_encoder.

Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_modeset_setup.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.c b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
index bb8f3acd3595..94a18b267fee 100644
--- a/drivers/gpu/drm/i915/display/intel_modeset_setup.c
+++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
@@ -635,15 +635,18 @@ static void intel_sanitize_encoder(struct intel_encoder *encoder)
 		 */
 		if (crtc_state) {
 			struct drm_encoder *best_encoder;
+			struct drm_crtc *conn_crtc;
 
 			drm_dbg_kms(display->drm,
 				    "[ENCODER:%d:%s] manually disabled\n",
 				    encoder->base.base.id,
 				    encoder->base.name);
 
-			/* avoid oopsing in case the hooks consult best_encoder */
+			/* avoid oopsing in case the hooks consult best_encoder or crtc */
 			best_encoder = connector->base.state->best_encoder;
+			conn_crtc = connector->base.state->crtc;
 			connector->base.state->best_encoder = &encoder->base;
+			connector->base.state->crtc = &crtc->base;
 
 			/* FIXME NULL atomic state passed! */
 			if (encoder->disable)
@@ -653,6 +656,7 @@ static void intel_sanitize_encoder(struct intel_encoder *encoder)
 				encoder->post_disable(NULL, encoder, crtc_state,
 						      connector->base.state);
 
+			connector->base.state->crtc = conn_crtc;
 			connector->base.state->best_encoder = best_encoder;
 		}
 		encoder->base.crtc = NULL;
-- 
2.50.1

