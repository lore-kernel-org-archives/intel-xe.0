Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA58606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X+KtVqOH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03D7611228F;
	Wed,  2 Dec 2026 14:58:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A970C112295;
 Wed,  2 Dec 2026 14:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223525; x=1827759525;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4rYwLOkUYA83ZMGrRBalfhOcz3HUP7xJRDEobaeZrSU=;
 b=X+KtVqOHUjmFC+UpXHjPvb/qjGLjZNLMz6qIVPTp3TN+/3+TnZnJMcyu
 pVIQnF64r37VWew1zItRtzj3QetEuR/gDY161vJbKqWS/L9scSHLA9kaN
 MnGj3Y4EDgo49fBkvfvUuK/m/uMiFvxe/dkYtVQGx4xQObSZTLD4oAkMV
 lml/7SFv5EgsUOlwaoyewd0f0ydpcCsftPiFr9bY58ZpMCzJGZTdJ8ELY
 UFjG0d63bJeH16WFSwDA9Ll2UvY7HgyCYBIIRv9hrSXTIPyGxjsmSBRTj
 zn/SXgXyAnxXTjL2n9cd8/S4W2XOND5Y51nujh4dJbp8TetQ19GFNDbdc A==;
X-CSE-ConnectionGUID: JcoDLvCRQBWTLV442lUl2A==
X-CSE-MsgGUID: jI7+zdswRHWUby4I1hyLLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5155735"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5155735"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:45 -0800
X-CSE-ConnectionGUID: TAINClbUSNeudpYLZnPA1g==
X-CSE-MsgGUID: Zmhqh5pzTMKZqI9Rk9Fyow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13500844"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:44 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 04/11] drm/i915/dsi: focus on the happy day scenario path,
 handle errors first
Date: Wed,  2 Dec 2026 16:58:17 +0200
Message-ID: <3c1329ef3c4b942bb310ba337767442559600840.1796223381.git.jani.nikula@intel.com>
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

Handle the exceptional cases first, and keep the happy day scenario in
the least indented path. This helps clarity, but also makes follow-up
changes easier.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 43 ++++++++++----------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index e3c40391df29..bb1acd7d67f5 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -644,42 +644,41 @@ static void intel_dsi_vbt_exec(struct intel_dsi *intel_dsi,
 	while (*data != MIPI_SEQ_ELEM_END) {
 		u8 operation_byte = *data++;
 		u8 operation_size = 0;
-
-		if (operation_byte < ARRAY_SIZE(exec_elem))
-			mipi_elem_exec = exec_elem[operation_byte];
-		else
-			mipi_elem_exec = NULL;
+		int ret;
 
 		/* Size of Operation. */
 		if (connector->panel.vbt.dsi.seq_version >= 3)
 			operation_size = *data++;
 
-		if (mipi_elem_exec) {
-			int ret;
-
-			ret = mipi_elem_exec(intel_dsi, data);
+		if (operation_byte < ARRAY_SIZE(exec_elem))
+			mipi_elem_exec = exec_elem[operation_byte];
+		else
+			mipi_elem_exec = NULL;
 
-			/* Consistency check if we have size. */
-			if (operation_size && ret != operation_size) {
-				drm_err(display->drm,
-					"Inconsistent operation size\n");
+		if (!mipi_elem_exec) {
+			if (!operation_size) {
+				/* No size, can't skip without parsing. */
+				drm_err(display->drm, "Unsupported MIPI operation byte %u\n",
+					operation_byte);
 				return;
 			}
 
-			data += ret;
-		} else if (operation_size) {
 			/* We have size, skip. */
-			drm_dbg_kms(display->drm,
-				    "Unsupported MIPI operation byte %u\n",
+			drm_dbg_kms(display->drm, "Unsupported MIPI operation byte %u\n",
 				    operation_byte);
 			data += operation_size;
-		} else {
-			/* No size, can't skip without parsing. */
-			drm_err(display->drm,
-				"Unsupported MIPI operation byte %u\n",
-				operation_byte);
+			continue;
+		}
+
+		ret = mipi_elem_exec(intel_dsi, data);
+
+		/* Consistency check if we have size. */
+		if (operation_size && ret != operation_size) {
+			drm_err(display->drm, "Inconsistent operation size\n");
 			return;
 		}
+
+		data += ret;
 	}
 }
 
-- 
2.47.3

