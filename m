Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91ACA606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uij0+YWQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CE4010F0F3;
	Mon,  7 Dec 2026 09:16:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0932F10F0D2
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796634992; x=1828170992;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QDkZ4AqE0g/eeJ5qQbzwCyVyitvFwqNsuBliI2XJcB0=;
 b=Uij0+YWQdprKEIl/Rqb7f+MtMq87kJ56vYbcermG3eViSyxXQUP+/yiE
 zWgMJ7eB6TmYcOwbcscIuhswEtYJDvCFfbdc2WoP1A3nBADPdlaw1/z6a
 2ix1bU24C9CkcPH7C+FrRJZ1FBNayHTwPejZSKuyYdDbuNC5nOsD9LOyu
 WphXtSLDux3xUpYOnExZ8g9SXnp8gH6KBu4RcWLVFURmQogqNH1nn0bxV
 XldB4KJRW+4TXz4+n5iI5zjkK/XSUegQt6XBi1L6SCORmy7MpiAT5wRIl
 0CcLgK27ln0wqitmgSscgjWdpbwQPV1DP9OaymKwXWGezO9AsIbmbJk4A g==;
X-CSE-ConnectionGUID: hVeF9DRxSKuJo2JhEKicmA==
X-CSE-MsgGUID: e9u5U+qNQPa/ckQg30ToaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5522057"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5522057"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:16:31 -0800
X-CSE-ConnectionGUID: tS/t6tJJTuuZH8ocaGV4LA==
X-CSE-MsgGUID: QsTYwotNSiO1zqdS1HqUAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14911174"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 01:16:28 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4 1/4] drm/xe/ras: Add helper to check hard-offlined pages
Date: Mon,  7 Dec 2026 14:46:22 +0530
Message-ID: <20261207091620.2425242-7-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
References: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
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

From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

Introduce page_is_hard_offlined() to encapsulate the lookup of
hard-offlined pages in the offlined_pages xarray.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Co-developed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index dfe6ff34126c..9c52d67eb8e0 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -255,6 +255,11 @@ static inline const char *comp_to_str(u8 component)
 	return xe_ras_components[component];
 }
 
+static bool page_is_hard_offlined(struct xe_device *xe, u64 page_address)
+{
+	return !!xa_load(&xe->ras.state.offlined_pages, page_address >> XE_PTE_SHIFT);
+}
+
 static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 				 enum xe_ras_page_action action)
 {
@@ -312,7 +317,6 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 
 static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
 {
-	struct xe_ras_state *state = &xe->ras.state;
 	enum xe_ras_page_action action;
 	u64 addr;
 	int ret;
@@ -357,7 +361,7 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 	case -EEXIST:
 		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
 		       page_address);
-		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
+		if (page_is_hard_offlined(xe, page_address))
 			action = XE_RAS_PAGE_ACTION_REMOVE;
 		else
 			action = XE_RAS_PAGE_ACTION_OFFLINE;
-- 
2.48.1

