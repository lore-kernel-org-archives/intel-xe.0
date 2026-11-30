Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2A2606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I/XqeRTQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E57AB10F14A;
	Mon, 30 Nov 2026 15:03:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D27F10E8FE
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 15:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796051017; x=1827587017;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Eb2B9K7OJXVZ3udl413DTcm3LOvRiaL35GhpZioqIF4=;
 b=I/XqeRTQKVGpJwL8kwUIM3ji9B2XbNI4nRnsJfa7bwSvTmclBZMayDQn
 ilS8fGd3GFa/ue/uYSlOYH3LhVxN+VU33wKnRVF2S2Pn4caF7N52XQnaM
 MzomQjsYMtlKdrcp3/UVF3YJWUXA7tg7VW1fQW3+LRBi0iDcxzHL3uS+Q
 iUmQAp/mpc8mAg23b4+59knUwgJ4x1DJNiErxeXXbrNdVT6IxXCp6i4sy
 uoowbBJapN4OhMmz6YONYQUHwJsP9Q9lssXjPdS6CWj1HN2Yfh/3nqh0/
 aiGkkoCTtZ7j+OSwUg8KRhahuI5UzTzHvA+OKz11dCrK/4EmHu4xB5QZf w==;
X-CSE-ConnectionGUID: rBAiAfJ6Sy+NmVOgaif+Tw==
X-CSE-MsgGUID: VtVCyuwoROuREW9fgcg08w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4765913"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4765913"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:37 -0800
X-CSE-ConnectionGUID: Km266xsSSAepkdiyJ+r7aA==
X-CSE-MsgGUID: 2cM2EDtdRRuydxkOipd53A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12827849"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:35 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, satyanarayana.k.v.p@intel.com,
 tomasz.lis@intel.com, raag.jadav@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 1/5] drm/xe/pf: Add helper to rewrite VF LMTT page table tree
Date: Mon, 30 Nov 2026 16:03:11 +0100
Message-ID: <20261130150315.1954064-2-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130150315.1954064-1-lukasz.laguna@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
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

After PF FLR, VF LMTT state is lost and must be restored before VFs can
use LMEM again.

Add a helper that rewrites the root and intermediate PDEs for all VFs,
using the existing page table tree. Repopulation of leaf entries is left
to the caller.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_lmtt.c | 60 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_lmtt.h |  1 +
 2 files changed, 61 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_lmtt.c b/drivers/gpu/drm/xe/xe_lmtt.c
index ea2a3eeefccd..329ef4adf911 100644
--- a/drivers/gpu/drm/xe/xe_lmtt.c
+++ b/drivers/gpu/drm/xe/xe_lmtt.c
@@ -485,6 +485,66 @@ static int lmtt_alloc_range(struct xe_lmtt *lmtt, unsigned int vfid, u64 start,
 	return err;
 }
 
+static void lmtt_rewrite_tree(struct xe_lmtt *lmtt, struct xe_lmtt_pt *pd)
+{
+	unsigned int i, num_entries;
+
+	num_entries = lmtt->ops->lmtt_pte_num(pd->level);
+
+	for (i = 0; i < num_entries; i++) {
+		struct xe_lmtt_pt *pt = pd->entries[i];
+		u64 pt_addr, pde;
+
+		/* VF page tables are allocated contiguously from offset 0 */
+		if (!pt)
+			break;
+
+		pt_addr = xe_bo_main_addr(pt->bo, XE_PAGE_SIZE);
+		pde = lmtt->ops->lmtt_pte_encode(pt_addr, pd->level);
+
+		lmtt_write_pte(lmtt, pd, pde, i);
+
+		if (pt->level != 0)
+			lmtt_rewrite_tree(lmtt, pt);
+	}
+}
+
+/**
+ * xe_lmtt_reinit_pages() - Reinit LMTT page table tree.
+ * @lmtt: the &xe_lmtt to update
+ *
+ * This function rewrites existing LMTT page table tree for all VFs.
+ * Leaf entries are not populated, see xe_lmtt_populate_pages().
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_lmtt_reinit_pages(struct xe_lmtt *lmtt)
+{
+	struct xe_lmtt_pt *pd = lmtt->pd;
+	unsigned int n, num_entries;
+	struct xe_lmtt_pt *pt;
+	u64 pt_addr, pde;
+
+	lmtt_assert(lmtt, pd);
+
+	num_entries = lmtt->ops->lmtt_pte_num(pd->level);
+
+	for (n = 1; n < num_entries; n++) {
+		pt = pd->entries[n];
+		if (!pt)
+			continue;
+
+		pt_addr = xe_bo_main_addr(pt->bo, XE_PAGE_SIZE);
+		pde = lmtt->ops->lmtt_pte_encode(pt_addr, pd->level);
+
+		lmtt_write_pte(lmtt, pd, pde, n);
+		if (pt->level != 0)
+			lmtt_rewrite_tree(lmtt, pt);
+	}
+
+	return 0;
+}
+
 static struct xe_lmtt_pt *lmtt_leaf_pt(struct xe_lmtt *lmtt, unsigned int vfid, u64 addr)
 {
 	struct xe_lmtt_pt *pd = lmtt->pd;
diff --git a/drivers/gpu/drm/xe/xe_lmtt.h b/drivers/gpu/drm/xe/xe_lmtt.h
index 5ef065dd573c..c0567c5e5e94 100644
--- a/drivers/gpu/drm/xe/xe_lmtt.h
+++ b/drivers/gpu/drm/xe/xe_lmtt.h
@@ -20,6 +20,7 @@ void xe_lmtt_invalidate_hw(struct xe_lmtt *lmtt);
 int xe_lmtt_prepare_pages(struct xe_lmtt *lmtt, unsigned int vfid, u64 range);
 int xe_lmtt_populate_pages(struct xe_lmtt *lmtt, unsigned int vfid, struct xe_bo *bo, u64 offset);
 void xe_lmtt_drop_pages(struct xe_lmtt *lmtt, unsigned int vfid);
+int xe_lmtt_reinit_pages(struct xe_lmtt *lmtt);
 u64 xe_lmtt_estimate_pt_size(struct xe_lmtt *lmtt, u64 size);
 u64 xe_lmtt_page_size(struct xe_lmtt *lmtt);
 #else
-- 
2.43.0

