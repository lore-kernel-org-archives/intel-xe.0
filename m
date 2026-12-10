Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C75606A33F
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ddg+cq73
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5778112910;
	Thu, 10 Dec 2026 10:05:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6191D1129AE
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796897143; x=1828433143;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=50Hs9VQxNo9vMsPT+DfqYh0ofKEy2lLIZGZHL17ml50=;
 b=Ddg+cq73MSAGdrB6nPlagvU3cRdGl8RbDTnSjs/XWc9ZkaVYriHWYccS
 3hfLn4jcZwFlbhC1mDqMO5zz5KHRyvNQUdBWDVo3piwsr6KZUxdMadOgn
 VHX1nWgk9cxd07crvJOjryzdZZWPTIe0s+6629pz8xr8ajSFWS7xYd/4+
 vZwBSrsrLyGuoRTSMCnP+8vyx2BuFhj+k0TNiPQQ8dhy1q3ON6S/9S0fw
 xvqOm51MaJRAWw/wjCyPlQF6a8ypIaTxfqZBPuplsLWgMnf0hLgJhAqqa
 HMKgk1hxXWFqMnuxBvJ3DD0VcLCy4k0PaZkvZRB+1svwx4z8IT+wrBEr3 Q==;
X-CSE-ConnectionGUID: actOcfvKSTK6lG9Bk0BkyA==
X-CSE-MsgGUID: SX1Vg30ESjy+sdIcdieNDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5903200"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5903200"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:05:43 -0800
X-CSE-ConnectionGUID: pUe/WILNT7m1+zukmlK0vw==
X-CSE-MsgGUID: mxst9MnxQe6/Hq2TAFMvoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15353237"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 02:05:41 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, aravind.iddamsetty@linux.intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 5/5] drm/xe/guc_ct: Use atomic logging under ct->fast_lock
Date: Thu, 10 Dec 2026 15:35:26 +0530
Message-ID: <20261210100520.2552419-12-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
References: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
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

Several error paths in GuC CT can run while ct->fast_lock is held.
Since the lock is a spinlock, these paths execute in atomic context.

Replace xe_log_err() with xe_log_err_atomic() in these paths so CPER
records are allocated with GFP_ATOMIC instead of GFP_KERNEL.

Fixes: a403d443fb1f ("drm/xe/guc: Report errors that cause a CT shutdown using SIGID")
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
v2:
- Add fixes tag. (Daniele)
---
 drivers/gpu/drm/xe/xe_guc_ct.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 121955ac4abf..9c96e94b99d0 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -889,9 +889,9 @@ static bool h2g_has_room(struct xe_guc_ct *ct, u32 cmd_len)
 
 			desc_write(xe, h2g, status, desc_status | GUC_CTB_STATUS_OVERFLOW);
 
-			xe_log_err(ct_to_gt(ct), GUC, -EPIPE,
-				   "CT: invalid head offset %u >= %u)\n",
-				   h2g->info.head, h2g->info.size);
+			xe_log_err_atomic(ct_to_gt(ct), GUC, -EPIPE,
+					  "CT: invalid head offset %u >= %u)\n",
+					  h2g->info.head, h2g->info.size);
 			CT_DEAD(ct, h2g, H2G_HAS_ROOM);
 			return false;
 		}
@@ -960,13 +960,13 @@ static void __g2h_release_space(struct xe_guc_ct *ct, u32 g2h_len)
 	bad |= !ct->g2h_outstanding;
 
 	if (bad) {
-		xe_log_err(ct_to_gt(ct), GUC, -ETOOMANYREFS,
-			   "CT: Invalid G2H release: %d + %d vs %d - %d -> %d vs %d, outstanding = %d!\n",
-			   ct->ctbs.g2h.info.space, g2h_len,
-			   ct->ctbs.g2h.info.size, ct->ctbs.g2h.info.resv_space,
-			   ct->ctbs.g2h.info.space + g2h_len,
-			   ct->ctbs.g2h.info.size - ct->ctbs.g2h.info.resv_space,
-			   ct->g2h_outstanding);
+		xe_log_err_atomic(ct_to_gt(ct), GUC, -ETOOMANYREFS,
+				  "CT: Invalid G2H release: %d + %d vs %d - %d -> %d vs %d, outstanding = %d!\n",
+				  ct->ctbs.g2h.info.space, g2h_len,
+				  ct->ctbs.g2h.info.size, ct->ctbs.g2h.info.resv_space,
+				  ct->ctbs.g2h.info.space + g2h_len,
+				  ct->ctbs.g2h.info.size - ct->ctbs.g2h.info.resv_space,
+				  ct->g2h_outstanding);
 		CT_DEAD(ct, &ct->ctbs.g2h, G2H_RELEASE);
 		return;
 	}
@@ -1034,7 +1034,7 @@ static int ct_corrupted(struct xe_guc_ct *ct, struct guc_ctb *ctb,
 	va_start(va_args, msg);
 	vaf.fmt = msg;
 	vaf.va  = &va_args;
-	xe_log_err(ct_to_gt(ct), GUC, err, "CT: %pV", &vaf);
+	xe_log_err_atomic(ct_to_gt(ct), GUC, err, "CT: %pV", &vaf);
 	va_end(va_args);
 
 	process_ct_dead(ct, ctb, reason_code);
@@ -2102,7 +2102,7 @@ static void g2h_fast_path(struct xe_guc_ct *ct, u32 *msg, u32 len)
 	}
 
 	if (ret) {
-		xe_log_err(gt, GUC, ret, "CT: G2H action 0x%04x failed\n", action);
+		xe_log_err_atomic(gt, GUC, ret, "CT: G2H action 0x%04x failed\n", action);
 		CT_DEAD(ct, NULL, FAST_G2H);
 	}
 }
-- 
2.48.1

