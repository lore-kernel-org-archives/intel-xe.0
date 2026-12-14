Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4776606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cIXoCf/a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72DE710F452;
	Mon, 14 Dec 2026 10:01:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F39F10F443;
 Mon, 14 Dec 2026 10:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242488; x=1828778488;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7Kie7zF55aAmqtvjuq6PixR6SIknquoNxAcPndW81CY=;
 b=cIXoCf/aSNg8hTwm4KpZzlEr9cCPk/t/4qAsKwy7YOxqeS2cqXwVSdmA
 EKeleuUpbTSYvGT2PqBGSYbp7M6BBn/NBLJdXG9wi60jsxZPdi0QHK0id
 ec/AIdIo0Q1ouJEw8bloq86f0liAFp1bLaLemzue00haur2k4j/xZGv8/
 iwfo93vP1dkdNZtST0403+5J8Y17asvlplpNzt+GREt4vhNefTGTm5HQp
 r6WWjs324415ThK84Awmkjm9JOj35vFkKU9XVSSVbwAbgIPaeHmmXrccz
 +vqmq+O97RfYq9pCTu9rqpxJb9YkhdqeiJDVkNGPsG7QokT14rv9Yp/w9 g==;
X-CSE-ConnectionGUID: JZ8ypYo6RhODWEFqE2aBKA==
X-CSE-MsgGUID: +kD2ePt9TWO4QhJp1u54iQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275695"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275695"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:27 -0800
X-CSE-ConnectionGUID: CKU3OJ/ETZWVN2iAaGg8zw==
X-CSE-MsgGUID: 1L61dAjjTJOf3Dpw5qd/Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193643"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:26 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 04/16] drm/xe/kunit: Build the MSA placement WA display
 tests
Date: Mon, 14 Dec 2026 15:08:15 +0530
Message-ID: <20261214093829.2227331-5-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hook the shared i915 display MSA placement WA KUnit tests into the xe
display test build.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/xe/display/tests/Makefile | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/display/tests/Makefile b/drivers/gpu/drm/xe/display/tests/Makefile
index c71686458072..924d5868b8db 100644
--- a/drivers/gpu/drm/xe/display/tests/Makefile
+++ b/drivers/gpu/drm/xe/display/tests/Makefile
@@ -10,4 +10,5 @@ $(obj)/i915-display/tests/%.o: $(srctree)/drivers/gpu/drm/i915/display/tests/%.c
 
 obj-$(CONFIG_DRM_XE_KUNIT_TEST) += xe_display_test.o
 xe_display_test-y = \
-		i915-display/tests/intel_dp_link_test.o
+		i915-display/tests/intel_dp_link_test.o \
+		i915-display/tests/intel_dp_msa_wa_test.o
-- 
2.50.1

