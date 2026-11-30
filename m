Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6CC606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S19WNoFU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 515D610E806;
	Mon, 30 Nov 2026 04:56:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A11010E51D;
 Mon, 30 Nov 2026 04:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014565; x=1827550565;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yiVqufbU4H4PEwgIrI64GXsL8IF9r3EyoNXlzS1Z3jg=;
 b=S19WNoFUAvX2+TClW3Hsesnm85NqlJrC8K6kqsfIMKOTcA+uLdjbVzTB
 PbkUNMDdaDMTEwzbu6+TqQotP5pBLlznNHRjazYsPT01o0LlGgF+Dq8A1
 ZWq17FON/pUPQwZqcju0kyQWl2lc8bHCXUtCY4Iogm/0x580cHkGs8kGR
 V/dvy4dL81QCgCAPOrtRc+kkpr13tloxDSf/i6MniuXjP0B2jg7EvFXo8
 VfDUqSzX353KrQLGrlO4itZMULc4pvRZZrZiVtNUutO8o+K/bD8wZg/Fi
 Sxc4ixUVAAfIbTuLZqDpmYDf6yFIW7ZbceHAaZEKTTcNGURzJD3MJ2eBR A==;
X-CSE-ConnectionGUID: iLiSAp/OQAuPEsKKYC23hQ==
X-CSE-MsgGUID: t/jQFLRLThSX74sAaWcaqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829598"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829598"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:04 -0800
X-CSE-ConnectionGUID: PqQeHGbhTG+yOEQEcg/4XA==
X-CSE-MsgGUID: mOMZZzilRpyNnBTGyr+fVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839530"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:03 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 04/14] drm/xe/kunit: Build the MSA placement WA display tests
Date: Mon, 30 Nov 2026 10:02:37 +0530
Message-ID: <20261130043253.2165877-5-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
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

