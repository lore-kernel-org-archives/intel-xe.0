Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D71B606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UZPyiCD/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 436901131D3;
	Thu, 17 Dec 2026 15:50:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3512B1131E8
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797522641; x=1829058641;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=3jX640A6D3hQ3jonXz/Dzt1Z4uv1xgWGgFS8C6fJ4n8=;
 b=UZPyiCD/ugNx/3Enn685zV9CKkgC//QEK1hVfcuaah9GQF+cV2mttiu6
 wZnU+8bXerAFRXaquIDNkVprfEPZeIbSsp02XrcxT98lvd/MHEOOjw8Tk
 07w08DHSJ/sMDE30Kx/qZAcICO1R4E2bH/+zTOQ7CWsBCKzkwe0uGa6HS
 dv0l4vXpU59ji1abITl0uFEVoT6ywObWwO27LcejfenZkQzETXtW1tRvA
 TJTpwTDS5/x8hvOBP1uCLTueHKy/cit5yO5Reu/KT+Hi7FvABP8ZRq2jY
 B0C579E+h0OePFa3av8RQZC9ddkIS4Pc/1xFkrPdO1xnZcFW9O9pn/iXH w==;
X-CSE-ConnectionGUID: uUZ8r5FyS+W9PhR7Lhk3CQ==
X-CSE-MsgGUID: PyxWz/vaRNCBwNvuD1RrjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6525842"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6525842"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:38 -0800
X-CSE-ConnectionGUID: urFluvXdQ6OzHP2GbDm/fg==
X-CSE-MsgGUID: XG/PCcdcTTy3r/5SYwq76g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17591789"
Received: from zzombora-mobl1 (HELO [192.168.0.182]) ([10.245.244.46])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:37 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Thu, 17 Dec 2026 15:49:37 +0000
Subject: [PATCH v3 6/6] drm/xe/vm: fix off-by-one in prefetch region assert
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drm-tip-v3-6-dba2e94b3d37@intel.com>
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

region is used as an index into region_to_mem_type[], so
op_lock_and_prep() should assert region < ARRAY_SIZE(region_to_mem_type)
rather than <=.

Fixes: 0a34c12449de ("drm/xe: Move migrate to prefetch to op_lock_and_prep function")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c2df8ad29f63..ff57c2ba757a 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -3481,7 +3481,7 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
 		if (!xe_vma_is_cpu_addr_mirror(vma)) {
 			region = op->prefetch.region;
 			xe_assert(vm->xe, region == DRM_XE_CONSULT_MEM_ADVISE_PREF_LOC ||
-				  region <= ARRAY_SIZE(region_to_mem_type));
+				  region < ARRAY_SIZE(region_to_mem_type));
 		}
 
 		/*

-- 
2.56.1

