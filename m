Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3EC606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A4z2kczW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29B5810EF89;
	Sat, 12 Dec 2026 00:12:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57F8810EAF0
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797034346; x=1828570346;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=yb8cEnHU6La18K5whtsSn1NFPAg2q5DMMj1cdMjAoVQ=;
 b=A4z2kczWex+0YTL8Iikuw09Qgg5Ex0tKP1DJwR6uiMQ9w998QDOOCoQL
 khYFUcSiiH6Z5aKzFFr6HG+c9JXjRrKJp643HQaFiNmQ61tC4aR4ejsEl
 SLxtd10c/ZbLrsm0W31VZxAs954BcWmubDHCUhKJrIGY04A7im710g5eR
 bPEuhwL5ZSaSKOEaKvb9ObXJ5vBJxvqj/4eXMiWwXok8ehLDr67bH1NTH
 xdksYz6UJ6h22z8nL6dDihRHn6DFbFJtEqCN2Sr2iuiOhnp5xMPQFZCpF
 DM0sLGFWLEVUe9tLU4tQMNXVqpyzPgqyjxhK2VddGcFMpQ06is86sHu93 A==;
X-CSE-ConnectionGUID: cQ43zPLURc+23iRv5hhm0Q==
X-CSE-MsgGUID: yntdaVl6R/GzM/+J+PDBvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6012566"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6012566"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:26 -0800
X-CSE-ConnectionGUID: aTxYkKI9T965QeU7uMKTmA==
X-CSE-MsgGUID: sFheHtX5S3OJE03X9EkDrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16199400"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:26 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v4 0/7] Add support for WCL GSC FW
Date: Sat, 12 Dec 2026 00:12:17 +0000
Message-ID: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/xe/xe_uc_fw.c          | 122 ++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_uc_fw_types.h    |   9 ++
 6 files changed, 142 insertions(+), 42 deletions(-)

-- 
2.53.0

