Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6657606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e6scTLbM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C4501120F7;
	Wed,  2 Dec 2026 11:25:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 015B41120F7
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796210697; x=1827746697;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=t47fcomqpMj2Ye/DIR/wGcTz+SjIdXiLI1zo6E0IDT4=;
 b=e6scTLbMsHLyE4nB/yXvefEPjAWajKiLzWdKE0Mw/8ptIcjRpOxgSyvT
 qfdN9cLrVKtm2ei5H7ppyPZVk+7nLHjnwHZke5LmCdaCDcY6AoY+IjuvA
 fRBJm07ML7E17Dt9bzp8oAdlIu+3RTyA8ptHUpYObr1yW5qtW3m8O1yYT
 B8ruk3wY/bWHaOc81Ddqqb/sbolN1Qgln8/Ha5Qqg4DVLiPcAV7uWE3/g
 urA0oAU2XZtasvmZYjRFHk2Sk+ELo/Pdwf5pbjaZqSzJKCja3OE7SIy3o
 /vOAeA6Ry4euQYF43JfyPe+ODp33criwIvD56RDJkUscpFTeg73Hw+SHs Q==;
X-CSE-ConnectionGUID: Ly3CZJ8rSDi0hqx0QcYDKg==
X-CSE-MsgGUID: o0TjIJUYTKOsrs8IVPwPSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5032274"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5032274"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:24:56 -0800
X-CSE-ConnectionGUID: x1NHTNdnTiSBjnbm+Mpm3g==
X-CSE-MsgGUID: 6WnJwFTgQLafxu6OA2sckQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13885071"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:18:25 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com, raag.jadav@intel.com,
 riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 aravind.iddamsetty@intel.com, heikki.krogerus@linux.intel.com,
 himal.prasad.ghimiray@intel.com
Subject: [PATCH v3 0/5] Process AMC alert
Date: Wed,  2 Dec 2026 16:48:21 +0530
Message-ID: <20261202111820.1404257-7-badal.nilawar@intel.com>
X-Mailer: git-send-email 2.56.0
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

This series exposes appropriate recovery mechanism for AMC alert.
Also creates the sysfs to expose AMC alert. 

Sysfs patch has fixes for review comments from https://patchwork.freedesktop.org/series/175359/

v2: 
  - Fix Sashiko warnings
  - Fix review comments
v3:
  - Address minor v2 review comments (Anshuman Gupta).

Badal Nilawar (5):
  drm/xe: Request cold-reset recovery on AMC thermal trip alert
  drm/xe: Request cold-reset recovery on AMC OOB request alert
  drm/xe: Request cold-reset recovery on AMC CATERR alert
  drm/xe/i2c: Expose AMC alert reason through sysfs
  drm/xe: Request vendor recovery for AMC firmware download alert

 .../ABI/testing/sysfs-driver-intel-xe-amc     | 24 +++++
 drivers/gpu/drm/xe/xe_amc.c                   | 91 +++++++++++++++++--
 drivers/gpu/drm/xe/xe_wedge.c                 | 19 ++++
 3 files changed, 126 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-intel-xe-amc

-- 
2.56.0

