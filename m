Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA01606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kTPNaDqR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C1B010F0BD;
	Mon, 30 Nov 2026 14:08:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A30910F0BD
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 14:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796047706; x=1827583706;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oqIAg1qAJJQQfjmjsRsm2NqcIpWESstWvSZ12zSaKvA=;
 b=kTPNaDqR8PRarPaWXP3DUkWI3jEO+cztYSjCnGQwryezYkerpaGbb06i
 HrtZ2b/PAf2IT4D3xdCPKwEXlIDRGNsmii5aX2qdfOXI9hxmajZFD0fWK
 ludErpS/HHmEpbXUjc1IEBGkWKd+ub206GVU4OEbmbJR/wVwfKSxa/kjE
 vdicdCAMVLMHPumgx6PmewlvOsx2W8rzYxNkqulWBwmpig+RHZTrVIK6U
 UeRmX7EqoCawTKNm6WSXvnRnwZ9lpNuXwDV9tnJtLhh2g0fJV8gL7/GgO
 7bwkR3s+rJN14v8ROSc4JtaWwcPoLbaZ9dSZkI8ebHgLdKYuRNOp/O/gh g==;
X-CSE-ConnectionGUID: 2jy1F54kQ9qdIQl0A33M5A==
X-CSE-MsgGUID: Xxs1e4XeTRGV4UlNfcCctQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4781021"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4781021"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:08:24 -0800
X-CSE-ConnectionGUID: a6MBbEijQ/yaI95zGl5+fg==
X-CSE-MsgGUID: PySA9kH8QwCaCp8cE1o/Pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12976744"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 06:08:22 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 0/4] Add KUnit tests for CPER GUID mappings
Date: Mon, 30 Nov 2026 19:38:16 +0530
Message-ID: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The patch series adds KUnit coverage for the Xe CPER platform GUID table.
Tests check PCI ID and GUID sync, uniqueness, UUIDv5 format etc.

v2:
- Rebase.
- Select UEFI_CPER properly. (Sashiko)
- Update GUIDs for device IDs 6753-6756.

Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Mallesh Koujalagi (4):
  drm/xe/cper: Add KUnit tests for CPER GUID mappings
  drm/xe/cper: Add KUnit tests for GUID uniqueness
  drm/xe/cper: Validate platform GUIDs in KUnit tests
  drm/xe/cper: Add PCI ID to GUID mapping verification in KUnit

 drivers/gpu/drm/xe/Kconfig.debug         |   1 +
 drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 192 +++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_cper.c             |   4 +
 3 files changed, 197 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_cper_kunit.c

-- 
2.48.1

