Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD32606A339
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gv8JQ3Xp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1757510E9B0;
	Wed,  2 Dec 2026 11:57:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 273F610E1BE
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796212649; x=1827748649;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=cpTo17Vwi6sYRclpa5thg74byIUxJ+fzq+GpB+u7N+k=;
 b=Gv8JQ3XpD+PBHvwgGqikmcQ3dExh9j1+szBAGVcStq/zN+KcE3wj6oYl
 lVX7/1YEv7D056Q/nmrTx20Ae1+7KiUh35xMeNojV6kHuqVO0qLfJtxXP
 no2bdV03G4G8Y/EvPMCz0BlOX1K2cE5yTVBMasiFc9A3bGv7h+kzum/Y1
 v74+codyeSDQJwhSJ1292Qq+PfXYgbMDuHGnkCNdveYgS73ssVvqMzxOO
 Yia+2KC/Uayaxty4+rnAQYnN9wQhadvi3Mqs26urMPMbOF5qQR+JFmrgp
 1OE7qg9tW5zKPkr/Ep3QLeq9V0uOPGtJE/CmBjmgiyXrUpOoNkDn4K9jA g==;
X-CSE-ConnectionGUID: AAxZ5s6sRoaG1ZwifheDyA==
X-CSE-MsgGUID: FmrxZLVIQv6hocIGOLdotQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5096799"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5096799"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:57:28 -0800
X-CSE-ConnectionGUID: sSxlBKxgRLezYAeb68E1JA==
X-CSE-MsgGUID: cuNZBgRURryLTkiP8Q3u8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13723538"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa003.fm.intel.com with ESMTP; 02 Dec 2026 03:57:25 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1 0/4] drm/xe/ras: Suppress repeated DB-ECC reports
Date: Wed,  2 Dec 2026 17:27:15 +0530
Message-ID: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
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

Firmware can repeatedly report DB-ECC errors for pages that have already
been hard-offlined. These reports are not actionable, but they still
generate logs, events, and CPER records.

The patch series suppresses the duplicate reporting while keeping the
existing page offline handling unchanged.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>

Aravind Iddamsetty (1):
  drm/xe/ras: Add helper to check hard-offlined pages

Mallesh Koujalagi (3):
  drm/xe/ras: Downgrade repeated page removal message to debug
  drm/xe/ras: Skip reports for repeated DB-ECC errors
  drm/xe/ras: Avoid duplicate logging for recurrent DB-ECC errors

 drivers/gpu/drm/xe/xe_ras.c | 52 ++++++++++++++++++++++++++++---------
 1 file changed, 40 insertions(+), 12 deletions(-)

-- 
2.48.1

