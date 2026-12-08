Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F685606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 20:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+vy5ECL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA87F10FDE3;
	Tue,  8 Dec 2026 20:16:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56AEC10FDD8
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 20:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796760997; x=1828296997;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=DrYb9dvsDKvI9Ijn3Tmd0dlssIgKT1JFpEmk9z1psCk=;
 b=U+vy5ECLNJ7ds6RgDu1RCurdYR2XB8Uq83zue4vBx6fjp7BAGBlpveiD
 6a63rCwZoZl5jEBbYQgFt2uyxUtJ24Vs1zCba5PnpE2YpQiTAF3cL2r8q
 wN9nkVPkxVj5a4eJsPWeX0CW7O149uHY0+uCuK0fswKGqY4Pknx8Qe7V4
 019RzY7AvL+l9sp98zIKrhw3f6lV3W4B5LvBd27iraWnX5gH5kpJGbM7g
 Pw48jjdumHLZwhSLPIGk7VLeyXGzxaKou3/4Os1Ddw2QRjzms8csNfrRl
 29H4DLiecDp7YAZOfg5yxZVTzoU84P55RfkeTaRwv0U+oRFgXpr54kkIX w==;
X-CSE-ConnectionGUID: vPmpT2aCRvatb6MkheJ+4Q==
X-CSE-MsgGUID: UTwz496cR6+RDItxaOcYXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5739105"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5739105"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:16:36 -0800
X-CSE-ConnectionGUID: h+kUG6r3TyavEruHwpZ0Hw==
X-CSE-MsgGUID: sHTC6VzmTjC8rA9LAJWm3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14968404"
Received: from pallavi-cyp07.fm.intel.com ([10.36.54.237])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:16:35 -0800
From: Pallavi Mishra <pallavi.mishra@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: gustavo.sousa@intel.com
Subject: [PATCH v5 0/1] drm/xe: Store GMD_ID subunit during GT init
Date: Tue,  8 Dec 2026 12:16:18 -0800
Message-ID: <20261208201619.168159-1-pallavi.mishra@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GMD_ID is already read while probing IP versions.
Keep that raw value and copy it into gt->info.gmdid when the GT is
created. Callers that need the subunit decode it with REG_FIELD_GET().

This is v5 of:

https://patchwork.freedesktop.org/series/176997/

v2:(Gustavo)
- Store GMD_ID in struct xe_gmdid instead of a u32 plus a separate subip field.
- Initialize the struct from xe_probed_info in xe_info_init() instead of reading GMD_ID again during GT init.

v3:
- Rebase.

v4:
- Rebase.

v5:(Gustavo)
- Drop struct xe_gmdid and keep gt->info.gmdid as a u32.
- Read GMD_ID only once during IP version probing and copy that value into the GT.
- Decode the subunit with REG_FIELD_GET() from the stored value.

Pallavi Mishra (1):
  drm/xe: Read GMD_ID only once

 drivers/gpu/drm/xe/xe_gt.c  |  6 ------
 drivers/gpu/drm/xe/xe_guc.c |  6 +++---
 drivers/gpu/drm/xe/xe_pci.c | 35 +++++++++++++++++++++++++----------
 3 files changed, 28 insertions(+), 19 deletions(-)


base-commit: d52bbaad80e189ccef72ab1af00dd7187078d48b
-- 
2.43.0

