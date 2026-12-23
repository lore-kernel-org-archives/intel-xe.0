Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08154606A33B
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 23:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eOu0la9Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7DEF10E32B;
	Wed, 23 Dec 2026 23:04:26 +0000 (UTC)
Received: from mgamail.intel.com (unknown [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED01F10E32B
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 23:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798067060; x=1829603060;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=iUrMSkEJ/0axGT5vKjofFxzp2gFuaSeZaiI4w/413WM=;
 b=eOu0la9Zi66UJZjC7OKQ29XzC3QLAkFPsiEHs5p+6KsQ0FWH6c246k8s
 gs5shWfJubckF28iChKUIKAzK0noi5O5QwEocsW5cBMdCYinoypbLPnEe
 QREEKBQNGc7fnhMDGRb25Lro9O9hlbx9vhJRoWYisykzKVLMmjTImXVvQ
 +t5XQkYEMsr+VQgV4tw2Y6JDLtarTFoqv03GkCjOJqleovyVQQZQ3ntrZ
 EKhalPiDNGTFPfxV24E4+Q4f3d5Umt2S3iNlxrfuQILgWKmeQOum13AiV
 MXZ/e8SDsxqaNFIJA/wto3ZbUkgoJSJbSgUCNzGYWbpIPWSOsp24razZ2 Q==;
X-CSE-ConnectionGUID: C/9hxQqTRBSWwj0okh0P2A==
X-CSE-MsgGUID: qgQGmUt2Ru2kwby2X9KRmg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181846"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7181846"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:02 -0800
X-CSE-ConnectionGUID: 6Cv7hSXpSkuvgFlYFoJjWA==
X-CSE-MsgGUID: t8GNbqMTSGSfXKUeLk/BFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="21057906"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:01 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v5 0/7] Add support for WCL GSC FW
Date: Wed, 23 Dec 2026 23:03:45 +0000
Message-ID: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GSC FW team has decided to fork the PTL FW and have a dedicated
build for WCL. The PTL FW will keep working on WCL, but the newer WCL
FW image is recommended; the WCL FW will not work on PTL.
To support a different FW just for WCL, we need to be able to
distinguish WCL from PTL and be able to fall back to the PTL FW
on WCL if the WCL FW is not found.
We also need to expland the existing check for PXP support to chech
the other version numbers and not just the build one, because the
WCL GSC build number starts back at the beginning (with a new minor).

v2: rebase
v3: add PXP fix, rename series, make WCL GSC def patch official
v4: address Sashiko issues, minor cleanups
v5: more Sashiko fixes

Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>

Daniele Ceraolo Spurio (7):
  drm/xe/pxp: Fix PTL GSC version check for PXP support
  drm/xe: Define WCL as a PTL subplatform
  drm/xe/uc: Add FW file fallback support
  drm/xe/uc: mark GSC as only available on the media GT
  drm/xe/uc: Drop gsc uc name from definition table
  drm/xe/uc: Support fetching different FW files per-subplatform
  drm/xe/gsc: define GSC for WCL

 drivers/gpu/drm/xe/xe_gsc.c            |   7 --
 drivers/gpu/drm/xe/xe_pci.c            |   6 ++
 drivers/gpu/drm/xe/xe_platform_types.h |   1 +
 drivers/gpu/drm/xe/xe_pxp.c            |  39 ++++++--
 drivers/gpu/drm/xe/xe_uc_fw.c          | 127 ++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_uc_fw_types.h    |   9 ++
 6 files changed, 146 insertions(+), 43 deletions(-)

-- 
2.53.0

