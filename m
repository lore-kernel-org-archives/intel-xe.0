Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3F8606A324
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nP9PJZtr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1463710EEFB;
	Wed, 16 Dec 2026 21:46:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18F2810EA4B
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797457598; x=1828993598;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=dQ1ySq0/yJj4oimLX2IONXkcBXm6Bcjocm0JngTF71Y=;
 b=nP9PJZtryk1l5Mm0P3pB07N28XkLBUNMDg2xXAXaFERP8SvNxUeeLngK
 EsziPXXKkvgydyRx5XPC8hcOHnF8OAg0hN1ukI+qTFCcOGBS3IagyjBRV
 J98wyD/vO65Rcoy2OystoPIq4Uv3z75LI9TOEs0bEzOLu7LndqaxltZ2N
 H906JRDFKxRg09mcKWk+kdu/C6fMrfJRLNvNjT4Yi/+nrcyn6Qa9eUyLU
 iV06eJrpNk1QidPlnxCuAPucdMfjAZ1Ws9u6cOgOTg8NN3uqRJwCV13vv
 J2OXnM2/CpGr3A3xDRHJTrqMFQF4EQSS4IWYFhsU3G2H95IDUyfHXfPNO A==;
X-CSE-ConnectionGUID: +nkRjkLwS9CuSxlMmsoAeQ==
X-CSE-MsgGUID: /I42OU7vSA2nZIZTqOPm2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6489143"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6489143"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:38 -0800
X-CSE-ConnectionGUID: mnmrAXrcSUGVRxIL7CaXZQ==
X-CSE-MsgGUID: 07k+AAZyR2iAyJiQ3wgd9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17343833"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.146])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:37 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Wed, 16 Dec 2026 21:44:14 +0000
Subject: [PATCH 1/6] drm/xe/bo: check placement before early return in
 xe_bo_migrate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-drm-tip-v1-1-0c580467a11d@intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
In-Reply-To: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Cc: <stable@vger.kernel.org> # v6.12+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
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

