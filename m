Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68C0606A685
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IOAg+ClY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AF6A112F53;
	Fri,  4 Dec 2026 19:42:23 +0000 (UTC)
X-Greylist: delayed 426 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 19:42:16 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E52310EC63
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796413337; x=1827949337;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=fpvIvIyxwJYPP18rUw4APu3OUeRHq5CIEsUxTTHn0qI=;
 b=IOAg+ClYUztBeUMckoruDSFEwgZSxc3rx/9FxgvyaKxMioYgK9Ibgx3w
 FHSqPC9wf5Vc3rQ/ioJaoOZAksKbQmL1eLFOELPvEWGpPBiBgZGnObg3i
 grBRjkhCyIbkPaBUnUa/xPl4kJKFTxDC+ELp7VBxRLZP2HPxB2OZKAGvq
 wDGEOzK1JJAaFXOt77GYbVJUKmEbTQqwR5eXw7ED5MB5S2qy792NDDkE8
 UC9nvFlg8oCNXUUQC6tTSJbmUy8Nq+j9TFoKS7ov87vTyeR2G/5j4t4vU
 3QMq3UhFK0upbHIDB15460kfZZuJraXlth6HF7bTkDVodQFVPmPXi1zgt g==;
X-CSE-ConnectionGUID: TeQNcRJMTV2Vua1QPAkXng==
X-CSE-MsgGUID: VUuxyQvGROyEx4yR6KX6Uw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="20199"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="20199"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:10 -0800
X-CSE-ConnectionGUID: qYCEHgWSQ8GfC7XYh86Ezg==
X-CSE-MsgGUID: K1aF01xHQkOpUFsWSJ7LZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13974328"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:10 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v3 0/6] Add support for WCL GSC FW
Date: Fri,  4 Dec 2026 19:34:57 +0000
Message-ID: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>

Daniele Ceraolo Spurio (6):
  drm/xe/pxp: Fix PTL GSC version check for PXP support
  drm/xe: Define WCL as a PTL subplatform
  drm/xe/uc: Add FW file fallback support
  drm/xe/uc: mark HuC and GSC as only available on the media GT
  drm/xe/uc: Support fetching different FW files per-subplatform
  drm/xe/gsc: define GSC for WCL

 drivers/gpu/drm/xe/xe_gsc.c            |   7 --
 drivers/gpu/drm/xe/xe_huc.c            |  11 ---
 drivers/gpu/drm/xe/xe_pci.c            |   6 ++
 drivers/gpu/drm/xe/xe_platform_types.h |   1 +
 drivers/gpu/drm/xe/xe_pxp.c            |  39 +++++++---
 drivers/gpu/drm/xe/xe_uc_fw.c          | 104 +++++++++++++++++++------
 drivers/gpu/drm/xe/xe_uc_fw_types.h    |   9 +++
 7 files changed, 125 insertions(+), 52 deletions(-)

-- 
2.53.0

