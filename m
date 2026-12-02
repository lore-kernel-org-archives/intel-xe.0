Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85DE606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HZEOMSiA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DA2F10E5B9;
	Wed,  2 Dec 2026 14:59:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 153FB10E5B9;
 Wed,  2 Dec 2026 14:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223550; x=1827759550;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6TA7bksJqHwT2rzv0n+s+Y/2krTll4CH0Wz9yaRS+Vc=;
 b=HZEOMSiAgafhXHlCuOGZcPJdm8qH0XFq7d0ns/4El2Fbne4nSSdmKxu3
 nQRWbHStnzjr8j5Mzrpg9E41N3AB4czpVhGizGOYy8k4Gy9OMwwwsNIPr
 35QCkKvV54hXCPQhouaJyOOSYFzW/O3M+1CqJplBXsTSHIDpx85D1JQfE
 9NMa3N1u+5wFM/n3sUGooJ/bKdlXxTfm1I+LvgHO+3LTioknR/H3gOriZ
 5gbUXzpOlwvAQugCWKbcUmMCDF36J56/UFk9P7+q7VjMq36h2ZbQQ0d5q
 rXWO+3XR830C7waC71H6fL0Bbq7btm7Zy6IsGB96TeJHDHrESBGdF52V9 w==;
X-CSE-ConnectionGUID: Gjz4BircQxycsXbaF0Bgzg==
X-CSE-MsgGUID: Z2XW05HZR8unMfeuSZ4q7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5226080"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5226080"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:04 -0800
X-CSE-ConnectionGUID: 7sGzllEBTamfiL9cNpMT6w==
X-CSE-MsgGUID: O9vp9GE8SvKAitrVLw6eSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13762807"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:02 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 08/11] drm/i915/dsi: add bounds checks to mipi_exec_delay()
Date: Wed,  2 Dec 2026 16:58:21 +0200
Message-ID: <067d43333ca96c2e5a8bab33f9483ae23aaff835.1796223381.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796223381.git.jani.nikula@intel.com>
References: <cover.1796223381.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the	passed in size to check	for bounds.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index 1bcf689dbcf1..dd06ddcf7fc6 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -196,7 +196,12 @@ static int mipi_exec_send_packet(struct intel_dsi *intel_dsi, const u8 *data, in
 static int mipi_exec_delay(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
-	u32 delay = *((const u32 *) data);
+	u32 delay;
+
+	if (size && size < 4)
+		return -EINVAL;
+
+	delay = *((const u32 *)data);
 
 	drm_dbg_kms(display->drm, "%d usecs\n", delay);
 
-- 
2.47.3

