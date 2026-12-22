Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18E9606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JNKOTCuY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65A4B10EA72;
	Tue, 22 Dec 2026 15:33:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE34810E9A4
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797953622; x=1829489622;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RUVu0bpoWlppalKzawYUMeaIPyjU8IzACMOyYfTn9i8=;
 b=JNKOTCuY1jET8YmpRQSTRviKEwaGNx1GZxY2o6DRKrjqzk9lnsMTeoze
 pOJWRWcgwjhd0EfLhTU2MIc4fM9Zlan+ErXSs+9KPaYEQch9bAT55RKTW
 BVhwL8NA/O3w6LiTWG5fsAULDyYBwRjFPJQn2n61H1xOh+v8iedSVHC9o
 x7TdLcJW6LawTSOh8fXFvKusrK4RGeGagBvv1tWeurqXqgeBqPGkcu3LT
 Ikhod/y4hGNd1GAS7ZV3RnFKb2XDuaASWVM8kgpR9tIcnRrUi8+hVXPw5
 MGH0q25vO7kohWqCPanrbKir3WDQS9rgO2H9KPqmK5dX5uRZKJKu1hWgU A==;
X-CSE-ConnectionGUID: m8rB+NWrRP29UnIYzvtzAA==
X-CSE-MsgGUID: MaXscjh3SH2U2gVLuvm3Lw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7035910"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7035910"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:33:42 -0800
X-CSE-ConnectionGUID: j31yGRqHTdaaLk6NdEP2jA==
X-CSE-MsgGUID: 9LEI1ehbST6I1RbuBwS0FA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18846401"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by orviesa004.jf.intel.com with ESMTP; 22 Dec 2026 07:33:39 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v5 5/7] Revert "drm/xe/cri: Increase default CCS preempt
 timeout to 7.5s"
Date: Tue, 22 Dec 2026 21:08:48 +0530
Message-ID: <20261222153843.2172841-14-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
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

