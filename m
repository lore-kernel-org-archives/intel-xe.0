Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D238E606A327
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OjQgH82p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F9981122C3;
	Wed,  2 Dec 2026 14:59:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F959112298;
 Wed,  2 Dec 2026 14:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223555; x=1827759555;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wk6LZ7U4eednnl4Dapci101bMid0htXRMgOlKn79dwc=;
 b=OjQgH82pyznGmZFWhM43Dqfy07B1JaBtHAsgInd0xm5W58e+LQ27Cxsh
 qHdVmTmHaLuOW5Goh38w5d3dMVQlnSVaWXeVH9Hp7cCpqu/2+RmygNKn0
 WQwKNjL32puP3ufuHo8ywVR7XQP5BVekzAj4bxphEX9wwCK/oUa5GSEwe
 xwXg1K2oAnnyEeEZ63kKPvAMMjQoWOGDrstxjTwZjF+JE91Hxp2qL3yb8
 DWSNNwsXaf444wzjnM7aWwniy0xJf6LGcaqZFjY+/3+ikRB1Q3Kkh+lgt
 9SJ3d3W+WAmIvoh+f4c8yYMCqpEzk720YyTA0HRRKYIA96mDebqLT8aDL Q==;
X-CSE-ConnectionGUID: efLpCjltSvmk6+U8e+7IBQ==
X-CSE-MsgGUID: Kyo0MCqmQoqeP+4wKZD9Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5226100"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5226100"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:14 -0800
X-CSE-ConnectionGUID: gOsw/LK0QECKlEfMLS5vBQ==
X-CSE-MsgGUID: NQsoLUYhSF+NfcIQ5SmrKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13762858"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:13 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 11/11] drm/i915/dsi: add bounds checks to mipi_exec_spi()
Date: Wed,  2 Dec 2026 16:58:24 +0200
Message-ID: <d25b3271a089cc83bae51ba9c3337e53020c3d4c.1796223381.git.jani.nikula@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the	passed in size to check	for bounds.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index 6b4896119db6..90e5ab8f5fd5 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -562,6 +562,14 @@ static int mipi_exec_spi(struct intel_dsi *intel_dsi, const u8 *data, int size)
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	int payload_size = data[5];
 
+	if (size && size < 6)
+		return -EINVAL;
+
+	payload_size = data[5];
+
+	if (size && size < payload_size + 6)
+		return -EINVAL;
+
 	drm_dbg_kms(display->drm, "Skipping SPI element execution\n");
 
 	return payload_size + 6;
-- 
2.47.3

