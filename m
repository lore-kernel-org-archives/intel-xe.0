Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C135606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mrtv39wS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20E741120D0;
	Wed,  9 Dec 2026 10:33:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDB0910E689
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796812381; x=1828348381;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sxGFms+oBv1jv5mQwdN1yhqPR2Y2wsXDwJJAQuZwuKk=;
 b=mrtv39wSxM2Zyy+U8c8vSPaMFxSOOHNRKekzL65R+cpVJXFb6scgDU/U
 cR2tKwGl1GH/eh8d9rFlatWQReSmMKBxYZeSadZo9lDO/U9m1ipk7Um6f
 wKbmzRhWyXVAvCQmIlUVKIq5OOt7vz7gOuRIwgI+l5dtIuoqvc/xA+SiU
 LF0Nfbm80+457S9QaXLIsz3O5eWJ5qQXWJcgtP7eNgF/zPx7/kelmMnj3
 FrTvyObDvUDRnUDvluVt2j1/2Zd1ql6kuiOp+aXiRT1QuGjCrcAw7wrKV
 G+1g4s9GrWg58bEFc4voNGFIH7psR49O3YMT8+A7/CLMRmUkrVOkiUE1i A==;
X-CSE-ConnectionGUID: RUQMrecSS92lGPiPVv0kIw==
X-CSE-MsgGUID: 39e9/IPKSe62zNzCe2FdFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5667097"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5667097"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:33:01 -0800
X-CSE-ConnectionGUID: rqUEh8SnTim+5S32fe+3BA==
X-CSE-MsgGUID: XyyLPsmdTo6z5+5/VPPabA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15339801"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa003.fm.intel.com with ESMTP; 09 Dec 2026 02:32:59 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH 3/4] Revert "drm/xe/cri: Increase default CCS preempt timeout
 to 7.5s"
Date: Wed,  9 Dec 2026 16:07:54 +0530
Message-ID: <20261209103750.3701714-9-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
References: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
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

