Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FCF606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SoV1nDN1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 256A11131FD;
	Thu, 17 Dec 2026 15:50:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18EA11131E1
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797522632; x=1829058632;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=MC1CgAC+tBj+78e6vrRaJxgLQP+q9IFxGtsxQvuUJPE=;
 b=SoV1nDN1nf96KjkVf13m/SbGDmMwQ3Y2HX/ZXU9U6RMCSxVsdVLiZQ8g
 9+TOSE4RaE8iXbuQOzkRj4sjXTG/cI8VY/6z4j2uWfXfFX6Rq5DhmkUa+
 rcADfst7yhhpsJo4YJ+lHxCbZToo0dgpMeyNK7Rr4m5u4K8qqtPnKfH/j
 YWWeUQvDVdMbLTA8OhBAUhDoXc4IGJ2Qq8bACXaDUHR+STp/g218sF59e
 KUR8hhbH+d9v3FYyBwkBdnb93hXeaJ2V5GHr7VyrUseXDUyQoDaqWVWkX
 CBGI34d7RVzVHEkN5Kfa/1PM2PRN9Zj50/hrnu0NS0oT5mi8JI4Uhn4nQ A==;
X-CSE-ConnectionGUID: 2CoaqY00QXWCwNTW8UgbYw==
X-CSE-MsgGUID: JeuAP0qsTE2bCd0Rr+LY0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6525833"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6525833"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:31 -0800
X-CSE-ConnectionGUID: 8evjRqyhRuirFNxEw8GPdg==
X-CSE-MsgGUID: B9lNOVLRQ9GaOhPK3LYAIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17591705"
Received: from zzombora-mobl1 (HELO [192.168.0.182]) ([10.245.244.46])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:31 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Thu, 17 Dec 2026 15:49:32 +0000
Subject: [PATCH v3 1/6] drm/xe/bo: check placement before early return in
 xe_bo_migrate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drm-tip-v3-1-dba2e94b3d37@intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
In-Reply-To: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Matthew Auld <matthew.auld@intel.com>
X-Mailer: b4 0.14.3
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

xe_bo_migrate() returns 0 early when bo->ttm.resource->mem_type already
matches mem_type before calling xe_bo_can_migrate(). When a VRAM-only
user BO is evicted to XE_PL_TT under VRAM pressure, a subsequent
DRM_XE_VM_BIND_OP_PREFETCH to XE_PL_TT succeeds instead of returning
-EINVAL and binds live GPU PTEs to the evicted system memory pages. On
an LR / fault-mode VM, where exec does not re-validate BOs, the GPU can
then access the VRAM-only BO directly in system memory without restoring
it to VRAM (or restoring backed-up FlatCCS metadata on platforms where
xe_bo_needs_ccs_pages() is true).

Validate that mem_type is an allowed placement before the early return,
while preserving the early 0 return for already-resident ttm_bo_type_sg
BOs (whose xe_bo_can_migrate() returns false) and keeping the mem_type
check ahead of xe_bo_is_pinned().

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org # v6.12+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..82a32259a731 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -4120,13 +4120,16 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
 	xe_bo_assert_held(bo);
 	tctx = tctx ? tctx : &ctx;
 
+	if (bo->ttm.type != ttm_bo_type_sg && !xe_bo_can_migrate(bo, mem_type))
+		return -EINVAL;
+
 	if (bo->ttm.resource->mem_type == mem_type)
 		return 0;
 
 	if (xe_bo_is_pinned(bo))
 		return -EBUSY;
 
-	if (!xe_bo_can_migrate(bo, mem_type))
+	if (bo->ttm.type == ttm_bo_type_sg)
 		return -EINVAL;
 
 	xe_place_from_ttm_type(mem_type, &requested);

-- 
2.56.1

