Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009C6606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hOQLrW73
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3F3511228D;
	Wed,  2 Dec 2026 14:58:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C871C112298;
 Wed,  2 Dec 2026 14:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223530; x=1827759530;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=uA9+tJF7L4O72+ghK5XRmeves840jraqVxkTSBl4fR4=;
 b=hOQLrW73fSmTUWpYgIKEdocf9uGoyjl8BbteL0MprpCv8M/fMR/dmvcD
 XuGmTtNp8WeyJIKVdwvU18ZL9ePRrCuw6AngYCmJ2QW7uZYnj9/N0Rx0x
 glyaJrUH/ho/PzxaqkiD4hl5j5dGxzKDDfV2jvH6YF+cDq1LFA2oWH1Q+
 Bczk4BBPNdhm1yjMnBqdZ1ozKFEoFZJPktF0zbvI6AT3hymDJ3ChGWhRe
 1FTmAsb20nDL2DsgcyZgweM6f9Udu0j6VsMfHmt7FyiV6BspjQ2OQMYzB
 cckCraq/YeQTtApw9NdBVz78z/Y+mdDzvhOjgFeh7GEvrTtrZoP8rveto w==;
X-CSE-ConnectionGUID: FYAOsal+Syy5dBqyc2sGPA==
X-CSE-MsgGUID: I7j2Vt0IQiWg6DoW6wNoOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5155737"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5155737"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:49 -0800
X-CSE-ConnectionGUID: 1WfgkhYMQWG7YQExvSf2NA==
X-CSE-MsgGUID: S/E95KZtSVSuaVpsKlM2/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13500861"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:48 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 05/11] drm/i915/dsi: add error handling to element execution
Date: Wed,  2 Dec 2026 16:58:18 +0200
Message-ID: <9ff478bfbf4cb069e61e2fa92c4c86f72204804a.1796223381.git.jani.nikula@intel.com>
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

Make it possible to return errors from the element handlers. Actual
returning of errors will be added later.

Continue execution on inconsistent size. Trust the size from the
structure rather than parsing in this case.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 21 +++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index bb1acd7d67f5..cfe9e79fa6ec 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -671,14 +671,25 @@ static void intel_dsi_vbt_exec(struct intel_dsi *intel_dsi,
 		}
 
 		ret = mipi_elem_exec(intel_dsi, data);
+		if (ret < 0) {
+			if (!operation_size) {
+				/* No size, can't continue without parse result. */
+				drm_err(display->drm, "MIPI operation %u failed with %pe\n",
+					operation_byte, ERR_PTR(ret));
+				return;
+			}
 
-		/* Consistency check if we have size. */
-		if (operation_size && ret != operation_size) {
-			drm_err(display->drm, "Inconsistent operation size\n");
-			return;
+			drm_dbg_kms(display->drm, "MIPI operation %u failed with %pe\n",
+				    operation_byte, ERR_PTR(ret));
+		} else if (operation_size && ret != operation_size) {
+			/* Consistency check if we have size. */
+			drm_dbg_kms(display->drm, "Inconsistent operation size (expected %d, parsed %d\n)",
+				    operation_size, ret);
+		} else {
+			operation_size = ret;
 		}
 
-		data += ret;
+		data += operation_size;
 	}
 }
 
-- 
2.47.3

