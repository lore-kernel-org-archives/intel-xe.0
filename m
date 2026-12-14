Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDE1606A33A
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lV+TQ/NE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7204210F467;
	Mon, 14 Dec 2026 11:22:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F65210F467
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247353; x=1828783353;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sxGFms+oBv1jv5mQwdN1yhqPR2Y2wsXDwJJAQuZwuKk=;
 b=lV+TQ/NEhq7JrZyT9h2swOiD3ccq2HB94EgeXjf6unBLmQxbRGW46276
 VJE19g2cevjh4t3C0ztW6y7xNKhQqo+liXOxRX6al4cbelXdLZ7rQ9aLg
 OunGtNOXQHzWUJUvbRveMH0i5rufU3E/Dpeb8md/W9Pt6zh2nS+S482v7
 glJv3D+AdIz3IpAQzacI/G3QoNz4vWxu39of5KA+SzEDSFgrH1MkBFGzx
 2ubwywv658f8WBYXcFGfSOpz1pvvi/D0RL8nxGY+E+NMM2oJQ2jz2fTK4
 Jtp80QNhoUogv9jB1Gy81De+6NNPcswUXSh2LTMZJ/HLMkVmiq+LYjUup Q==;
X-CSE-ConnectionGUID: 3lyJ0v2ES1iM03MMo3krYA==
X-CSE-MsgGUID: bVYR+B5ISKebzv0QLv7E4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6156108"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6156108"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:22:27 -0800
X-CSE-ConnectionGUID: uX00dBheQFm89XJCebDYAQ==
X-CSE-MsgGUID: VNfteDTeR429WK2tll2oKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16701779"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 03:22:25 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v4 5/7] Revert "drm/xe/cri: Increase default CCS preempt
 timeout to 7.5s"
Date: Mon, 14 Dec 2026 16:57:24 +0530
Message-ID: <20261214112718.4100250-14-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 2868e2fa60eb.

Thread-group preemption is selected by userspace per context and is not
specific to CRI, so instead of  CRI-only override replaces it with a
Kconfig default for the compute engine class on all platforms.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 959661ecb1a2..7f304b9fe0e1 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -581,13 +581,6 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
 			}
 		}
 
-		/* CRI compute uses thread-group preemption, which needs a longer timeout */
-		if (gt_to_xe(gt)->info.platform == XE_CRESCENTISLAND &&
-		    hwe->class == XE_ENGINE_CLASS_COMPUTE)
-			hwe->eclass->sched_props.preempt_timeout_us =
-				min_t(u32, 7500 * 1000,
-				      hwe->eclass->sched_props.preempt_timeout_max);
-
 		/* Record default props */
 		hwe->eclass->defaults = hwe->eclass->sched_props;
 	}
-- 
2.43.0

