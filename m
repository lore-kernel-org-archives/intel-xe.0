Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FBC606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 08:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UH6HmI1T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE40010E380;
	Tue, 15 Dec 2026 08:33:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAAB410E380
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 08:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797323596; x=1828859596;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=FWMxmdPXrT+PtNbCbxfG7oGx0k3XBT6hBS2QrQ2jxR4=;
 b=UH6HmI1TrWn4Ap/NQom/9fxdVFpwfjZlGoqyhUGiRTYpiPPZiwgXnN6Y
 5r07Pmw5/KWlQpKtHU/ur0O0JEwU/7TVlXkDlxYqoPJapA0pRIqdgZkgb
 QbSKmPJG+I6nk4qplheD6XxOdYlpO8MZsc4DlX3hQ1tv3UcNozpo6MTSt
 qlNlR08iQUCfaQzqYabgqCsaYHDe75fvOY6znUjd6A5OWpO3ZIUDavuN4
 CEA0oNOa1ot0LO6J5ytyDJOe3+zcBU+q3IyB9a5LT3apvtcH/uiLrS4mT
 aXeW726gqyhDU55O4Y4+fGMzukqIffUOucIVYfx0wjKAHaJ6b351XhwZV Q==;
X-CSE-ConnectionGUID: +oglR6qgSC+n+PHpb2Mp7A==
X-CSE-MsgGUID: FxOuWYGTQHyPTBTe3Iow+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6284205"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6284205"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:33:11 -0800
X-CSE-ConnectionGUID: diFFnf/BQ7CRkhCncC4+5w==
X-CSE-MsgGUID: xtRXxUfHSR+zyFKG8eZOyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16834894"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa006.jf.intel.com with ESMTP; 15 Dec 2026 00:33:08 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4 0/1] Add KUnit tests for CPER GUID mappings
Date: Tue, 15 Dec 2026 14:02:36 +0530
Message-ID: <20261215083235.2577669-3-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v3:
- Rebase.
- Use IS_BUILTIN. (Sashiko)

v4:
- Remove select from Kconfing.debug. (Badal)

Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Mallesh Koujalagi (1):
  drm/xe/cper: Add KUnit tests for CPER GUID mappings

 drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 76 ++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_cper.c             |  4 ++
 2 files changed, 80 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_cper_kunit.c

-- 
2.48.1

