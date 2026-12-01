Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E719D606A325
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NYRhztIj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B53F110F6A0;
	Tue,  1 Dec 2026 09:11:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 721E110E90E
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 09:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796116276; x=1827652276;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=sOumEgfp9cLDuNAgPR9ttp9AojvmlxpC/U3RwyH6Fok=;
 b=NYRhztIjZYHmzpQUTiatNB4twfd4v0gG21W4zFIcOgAiGXQypd+0qBZw
 F/R4IDAj9weCp7l6E7b0a1jBQC91DjLV6gbAvHEGdFgzGHLcn/N9YC9XT
 4s9KSwSxTMfMVlfgfWFRkA2SJDLGBiDFrl6IvyyBwjQlo8Kcx2FydgMif
 5MI8vjoRKEHlrehcTIPDryF89hIS5+f8FG08ZzbVTaIrBQp8JFFSh8xva
 o9lOls3FdSLN2nYTzTgIwbfohVQSz9wzn/WPFir4+DnbYQxcQN0qf54Ni
 Usexf6pkN2hnWg9ZmRdmRNI5t52nGZ2Rgqe/PgoFU13joqzivl0LJeLCz A==;
X-CSE-ConnectionGUID: ChzJf+6BTKKbGoMcxqT7qg==
X-CSE-MsgGUID: i1cdUYL4RESWTXGiXYIJ6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4889107"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4889107"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:11:16 -0800
X-CSE-ConnectionGUID: pKePJueWQqiqQQRoL0OIBg==
X-CSE-MsgGUID: +c2p4vP4SU2GZRE05Whazg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="14924016"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:11:14 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com, raag.jadav@intel.com,
 riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 aravind.iddamsetty@intel.com, heikki.krogerus@linux.intel.com,
 himal.prasad.ghimiray@intel.com
Subject: [PATCH v2 0/5] Process AMC alert
Date: Tue,  1 Dec 2026 14:41:10 +0530
Message-ID: <20261201091109.1343470-7-badal.nilawar@intel.com>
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

Badal Nilawar (5):
  drm/xe: Request cold-reset recovery on AMC thermal trip alert
  drm/xe: Request cold-reset recovery on AMC OOB request alert
  drm/xe: Request cold-reset recovery on AMC CATERR alert
  drm/xe/i2c: Expose AMC alert reason through sysfs
  drm/xe: Request vendor recovery for AMC firmware download alert

 .../ABI/testing/sysfs-driver-intel-xe-amc     |  24 ++++
 drivers/gpu/drm/xe/xe_amc.c                   | 103 +++++++++++++++---
 drivers/gpu/drm/xe/xe_wedge.c                 |  19 ++++
 3 files changed, 132 insertions(+), 14 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-intel-xe-amc

-- 
2.56.0

