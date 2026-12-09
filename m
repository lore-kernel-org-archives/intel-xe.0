Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ED9606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C5qoN8fg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F93B112103;
	Wed,  9 Dec 2026 10:03:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D502A1120B8
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796810632; x=1828346632;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=nVSPBhEq1vFTWOAVmw24qNpkhtTRuXKwGqpmP7buBbs=;
 b=C5qoN8fgWE20fzSD3aYBt0MDaMtUZjhyixazvu8t8aml2tKq5BV6Pvbi
 CiC5Y67k6vVBAtT5L6tSDBsWKn+BiKABK1FHeuZOi5dTSDjR2NygcrRDZ
 CSeVOtAtI/TUs1AxK0d2/XjNlCvdo8YdfQ92l5IdL9Spo2FXM0qElFnNR
 I6/Aa3MA7OfakwIGPiJ6q1IGo6+YJejN7e7OrSbVA8ve88c6GyCm2Duuq
 YkiVV++UJWam3xpx2mux1oINRc1FN0jh543p85THfTGGfc7negjfqAZLZ
 /nx2f1KHDWynvSy17LgDx0pNbVGyho6QKZ4SEHFVmqy+WlCVP/bj4iSHp g==;
X-CSE-ConnectionGUID: xH5v6HI5R3+k9qEanjvjNw==
X-CSE-MsgGUID: 2s4Ah6eiQwKya8HWd8Gt1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793271"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793271"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:03:51 -0800
X-CSE-ConnectionGUID: 4BoasGMjSXOfATplrU2HWw==
X-CSE-MsgGUID: cXheZaTlQTiMtRyr1BLS9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15446332"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa001.jf.intel.com with ESMTP; 09 Dec 2026 02:03:49 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v5 1/2] drm/xe/ras: Downgrade repeated page removal message to
 debug
Date: Wed,  9 Dec 2026 15:33:01 +0530
Message-ID: <20261209100259.2440988-5-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
References: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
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

Repeated errors on pages already hard-offlined by firmware only trigger
removal from the offline queue. Log these events at debug level to
avoid unnecessary dmesg noise.

Keep info-level logging for other page removals.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 1f41481274f8..148353db5655 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -303,6 +303,9 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 		if (ret)
 			xe_err(xe, "[RAS]: Failed to store offlined page 0x%llx: %d\n",
 			       page_address, ret);
+	} else if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT)) {
+		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
+		       page_address);
 	} else {
 		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
 	}
-- 
2.48.1

