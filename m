Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9F9606A32E
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 10:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B0jKyH+i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 130A110E4D9;
	Thu, 17 Dec 2026 10:32:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C0CB10E4D9
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 10:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797503531; x=1829039531;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=T+ZScrAsIxErK+ZKTviD3q8V1TlirlUirgfGc49XaZM=;
 b=B0jKyH+i9ZMk7GZjIERAxvUaG9a7IaK/hlnY2/IM99IBk2Cpl5hN5jGq
 qwrKNIlfSJc0MsqGNM3HMYK/QcmH/xW4AbPSDj5ji9SNSOUNX0RJDMd18
 fRfNuDxp3nJjZU6OdsgsAcmG0VQQTxQWLMjvBWyiXtWTuVnAkYZVvtbDF
 OCedzlLme7fPNavwLzkRSIETD8btF7v7JyuSSUQavdKA1i26GmwHCQazr
 y7CP8hncRw+yXWa+id7GY5FZ6GPrZWSgm+g+uzA7BOy/H66UIcmT6BZPv
 s34IgEqdFWplev1F3bkSqopZ7ACqYfdb+VfSzHtTTYo5QEN41Zb2f0Pb7 w==;
X-CSE-ConnectionGUID: /FIjkDzmSBaIwZ9zUJgRwQ==
X-CSE-MsgGUID: SD8tcFosSseruM5F6w8HUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6542229"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6542229"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:32:10 -0800
X-CSE-ConnectionGUID: wkTgcTcXQwKi6AhvtzW1ng==
X-CSE-MsgGUID: 9Coa1+ovQcCS+eH0F/qDng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17498177"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa008.jf.intel.com with ESMTP; 17 Dec 2026 02:32:08 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1] drm/xe/ras: Drop duplicate retired pages registration
Date: Thu, 17 Dec 2026 16:01:59 +0530
Message-ID: <20261217103158.2591360-2-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_ras_init() calls xe_drm_ras_register_retired_pages() twice in a row.
The second call is redundant, so remove it.

Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index bfbe351bd8dc..b759fb11de6d 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -1604,8 +1604,6 @@ int xe_ras_init(struct xe_device *xe)
 
 	xe_drm_ras_register_retired_pages(xe);
 
-	xe_drm_ras_register_retired_pages(xe);
-
 	/*
 	 * During probe, process and log any errors detected by firmware while the driver was not
 	 * loaded. Critical errors such as Punit and CSC are reported through Pcode init failure,
-- 
2.48.1

