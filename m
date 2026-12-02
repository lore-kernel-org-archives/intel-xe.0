Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474ED606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 15:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YZM7Oy9v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1012D1122DB;
	Wed,  2 Dec 2026 15:15:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 419591122DB;
 Wed,  2 Dec 2026 15:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796224546; x=1827760546;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=Gm/cCLFyt4O2aMf7Desj0tXUrm+mYi8mqhL219S4ylM=;
 b=YZM7Oy9vwL0TLqVU3hzdN30T51SbAhJXsONGqrXJUf3y+mb4LcrLHDfE
 lTIQb8tfW9kLRyajKYnMsblVDqplvs6dmNWKaMjIgEkDyzwoXiANZ8DF8
 8kCUrDqOFYWkaMWIeqy7HPMsHfJjWpLyi6JHlb09X3BrpSkbf2vz3cBNc
 dUIGECu2mJokZ22h9f+b3QPcPJISwucZRREHKccd+/NRTiw7+vQXhtX71
 8Tm6jG5C92GUThxHIl3BI8KgaLmue9WjgslIwGE/ekQAxZsAJagBoGLDR
 abeRS/aEJ4ti7pUVpu26Oh22pBqIbYBexPA9XJrwAOh4kHoc9EqlRcT5R g==;
X-CSE-ConnectionGUID: KG1ZxgA2S/+4P3qT1Xkbvw==
X-CSE-MsgGUID: z/24rlY3SNSi8YzPy4TZOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5060434"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5060434"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:15:45 -0800
X-CSE-ConnectionGUID: 70hD1x7rRxyDgyRtfnIeBA==
X-CSE-MsgGUID: 4gv3B0cJTsGngki5WltbuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13773245"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:15:44 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: [PATCH v2] drm/i915/dsi: add bounds checks to mipi_exec_spi()
Date: Wed,  2 Dec 2026 17:15:40 +0200
Message-ID: <20261202151540.1174616-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <d25b3271a089cc83bae51ba9c3337e53020c3d4c.1796223381.git.jani.nikula@intel.com>
References: <d25b3271a089cc83bae51ba9c3337e53020c3d4c.1796223381.git.jani.nikula@intel.com>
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

v2: Actually don't access data before the bounds check (Sashiko)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index ff161bbee5a0..95aa3fa58fda 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -560,7 +560,15 @@ static int mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data, int size)
 static int mipi_exec_spi(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
-	int payload_size = data[5];
+	int payload_size;
+
+	if (size && size < 6)
+		return -EINVAL;
+
+	payload_size = data[5];
+
+	if (size && size < payload_size + 6)
+		return -EINVAL;
 
 	drm_dbg_kms(display->drm, "Skipping SPI element execution\n");
 
-- 
2.47.3

