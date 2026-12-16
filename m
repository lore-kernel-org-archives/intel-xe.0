Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9CF606A32C
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uc6c1yfM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44A0D10E9F8;
	Wed, 16 Dec 2026 21:46:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31AAF892D2
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797457607; x=1828993607;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=W6zqbnE7QK/8mUREF+nudHOWG/dbVjgeOU6LjnrArcs=;
 b=Uc6c1yfMHSQv4vokZ7wceCfWTn7JmGzX2A3/FS05j8Usn40U88pj2t4s
 bjq9NPJcQ3JbNSy7yOmPCxYiClmjx5c7DzrH4coqWQtZI48P3AeBe2QV7
 DroiuSaBi9U4ctNh6R5D6VsDYEz5TpPxyORf+qpLiuSJ+/NJO/YHVN13l
 hfmFdgb/To0BaZg2TX/5DV4IX87ei749UoKiKdus4re0RnufhlaytleZy
 RrS7+LY7NmlT+V0mTYhRKwuwRgTG39ERuaUvAHrHi622IU4wNKbeN0Qo2
 JT9PAmkyZ3xFg975CC6dHgd02uJmKydJkKN+FpG9+izpm0WKotJBtIWVg g==;
X-CSE-ConnectionGUID: 4uA5NUIpQ0eqYwNqbwXhYg==
X-CSE-MsgGUID: MSZBeMDSTG2MYew/s6BJWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6489152"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6489152"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:44 -0800
X-CSE-ConnectionGUID: A4DCiAsMS2uB6UDOGVx+Kg==
X-CSE-MsgGUID: Ccwea71XRai9LjZCvNDKIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17343893"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.146])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:43 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Wed, 16 Dec 2026 21:44:19 +0000
Subject: [PATCH 6/6] drm/xe/vm: fix off-by-one in prefetch region assert
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-drm-tip-v1-6-0c580467a11d@intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
In-Reply-To: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matthew Auld <matthew.auld@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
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

region is used as an index into region_to_mem_type[], so
op_lock_and_prep() should assert region < ARRAY_SIZE(region_to_mem_type)
rather than <=.

Fixes: 0a34c12449de ("drm/xe: Move migrate to prefetch to op_lock_and_prep function")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 01f61bd86336..c1fa5484992e 100644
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

