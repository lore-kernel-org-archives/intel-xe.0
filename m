Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06E0606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TBzruV8a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D21F10F45F;
	Mon, 14 Dec 2026 10:01:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B11F410F450;
 Mon, 14 Dec 2026 10:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242496; x=1828778496;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6vctXB2gOz5w4FOzcIbWFcam+/TJj2fNdGvuK/E8vMs=;
 b=TBzruV8awqotM/o1o6sLMKcjWWRDeqj1MnDI+bzN3KWTymUKvRT7w0jm
 Tw4DInUIkzC/W9AgUcUHM5S/Es9kowepgyktjzA43TM6MIFQUt+HC2zZI
 FKWjh4gdfYdjRNES2/lZmeT2lUZZGUTnFhllgNoftFA84C29Mo8fPv6nY
 44hmVfPFrvCVyzK9iC5h8vUpsuVKCwrP03rsjRu3cmvYQvHphzKIjChpZ
 5PCan+Wv+DPbfFfaVb0vwO8pkX63uLmmkk8JS45ai7d9Oh2yL4jS2ofrN
 W60/Rk6bbfmo7YNUdfys5HvD2FG35QdcRybKa36SgbYakoCS2QuXMoLil g==;
X-CSE-ConnectionGUID: 1V8Byrq+SsyVfDJzzkPgxg==
X-CSE-MsgGUID: MqKC0UJbRL6hN6RiroktEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275703"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275703"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:34 -0800
X-CSE-ConnectionGUID: YARilUV1TguMBbIsbmhl4Q==
X-CSE-MsgGUID: WiHpzBomSP63TYAfZoKMmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193670"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:33 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 09/16] drm/i915/dp: Compute the DSC slice config before the
 pipe bpp
Date: Mon, 14 Dec 2026 15:08:20 +0530
Message-ID: <20261214093829.2227331-10-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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

The DSC slice config depends only on the mode, the joined pipes and the
sink's DSC capabilities, not on the pipe or compressed bpp. Compute it
before intel_dp_dsc_compute_pipe_bpp(), instead of after it.

The link configuration selection run by intel_dp_dsc_compute_pipe_bpp()
currently sees a zeroed slice config. A following change will need the
slice count there.

No functional change, except that a mode without a valid slice config
now fails before the compressed bpp search instead of after it.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 9504cf1bca4e..6e6298bd1193 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3017,11 +3017,21 @@ int intel_dp_dsc_compute_config(struct intel_atomic_state *state,
 	if (!intel_dp_dsc_supports_format(connector, pipe_config->output_format))
 		return -EINVAL;
 
+	if (!intel_dp_dsc_get_slice_config(connector, adjusted_mode->crtc_clock,
+					   adjusted_mode->crtc_hdisplay, num_joined_pipes,
+					   &pipe_config->dsc.slice_config))
+		return -EINVAL;
+
 	/*
 	 * Link parameters, pipe bpp and compressed bpp have already been
 	 * figured out for DP MST DSC.
 	 */
 	if (!is_mst) {
+		/*
+		 * The link configuration selection in
+		 * intel_dp_dsc_compute_pipe_bpp() needs the slice config
+		 * computed by intel_dp_dsc_get_slice_config() above.
+		 */
 		ret = intel_dp_dsc_compute_pipe_bpp(state, intel_dp,
 						    pipe_config, conn_state,
 						    limits);
@@ -3032,11 +3042,6 @@ int intel_dp_dsc_compute_config(struct intel_atomic_state *state,
 		}
 	}
 
-	if (!intel_dp_dsc_get_slice_config(connector, adjusted_mode->crtc_clock,
-					   adjusted_mode->crtc_hdisplay, num_joined_pipes,
-					   &pipe_config->dsc.slice_config))
-		return -EINVAL;
-
 	ret = intel_dp_dsc_compute_params(connector, pipe_config);
 	if (ret < 0) {
 		drm_dbg_kms(display->drm,
-- 
2.50.1

