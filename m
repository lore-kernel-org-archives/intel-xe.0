Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF89606A330
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iHDidvKn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7059210E70D;
	Thu,  3 Dec 2026 13:16:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4330D10E70D
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 13:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796303786; x=1827839786;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+ryYmD2g/4qIfy1ys8Wu5paMINzWEw5iuUa9bKwvT5Q=;
 b=iHDidvKnKe+Aq1BlqFlsDxT4DOeNsZCS794IgKxkpsod4Ud5KGJNyLwE
 PUnRNvF4as3lUECINGJyb7+4Z3rXm12Cs98SMLA2bJcLf6r4cka4VDDiq
 G65dM4qi3Mr1PjcE+mO0UZI2JwcZDMrFqx1wl+3fU9R42/gGEp2BmO72r
 ROMVr8q+PM8KtJLMPvbNLBZTGE7vIrPN2+hCYLRvHCx263xG/Glic39cG
 PWrscrs4kzo5HgkBNhOQXqdeDXQb4HC2jh2W6VM1A9K5AP8P3IUz5kHbQ
 +2+3bMuWvjxcTqw7b0VogFJjTK5Dtb1OmFl5Q5RA9UenTnHsnFRpc7xWS w==;
X-CSE-ConnectionGUID: 44EFToTiSrel6ZtmgTO46A==
X-CSE-MsgGUID: 1yMPq45gTI+jQ6HEBpNWtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5309030"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5309030"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:16:25 -0800
X-CSE-ConnectionGUID: sw9PY1efSfCIB00Yhuqn0w==
X-CSE-MsgGUID: r6mPY4F6Ta2H6WFCcPQJ5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13947159"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:16:23 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v3 2/2] drm/xe/ras: Wedge device if page offline list is full
 at probe
Date: Thu,  3 Dec 2026 18:46:13 +0530
Message-ID: <20261203131610.1375755-6-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203131610.1375755-4-soham.purkait@intel.com>
References: <20261203131610.1375755-4-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During probe, the driver reads the permanently offlined pages from the
firmware's offline list. If the list has reached its maximum number of
entries, the firmware cannot offline any more pages, so further memory
errors cannot be contained by page offlining.

Wedge the device with an unknown recovery method and fail probe in
this case, as manual intervention is required.

Signed-off-by: Soham Purkait <soham.purkait@intel.com>
---
v1:
 - Add consistent dmesg. (Riana)
---
 drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index a934ba7f66d8..8b1c2777adb5 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -467,6 +467,11 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 			return;
 		}
 	} while (common->additional_data);
+
+	if (!xe_wedged(xe) && list_req && state->max_pages && total_pages >= state->max_pages) {
+		xe_err(xe, "[RAS]: page offline list is full\n");
+		xe_wedge_declare(xe, 0);
+	}
 }
 
 /*
@@ -1538,5 +1543,8 @@ int xe_ras_init(struct xe_device *xe)
 	if (ret)
 		return ret;
 
+	if (xe_wedged(xe))
+		return -ECANCELED;
+
 	return xe_cper_sysfs_init(xe);
 }
-- 
2.43.0

