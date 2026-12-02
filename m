Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A9A606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kf4PmgwY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F26B10EA05;
	Wed,  2 Dec 2026 11:57:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91954112157
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796212661; x=1827748661;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Y4IzkYggPHJ7TWX9898jz2Ls3naG4fdtgPx7x/vjRHs=;
 b=Kf4PmgwYegRowOE2djh/tqfj+V5Qzo+pPthg+J7v+CkbHpax9caa2bXz
 CyKsR8bnCD3WOLzzfz1PXuqhUFsUIaWA8aVhNZxG6cjKBTd7hNWCAyWy8
 6KRIreXAV4eJZ+z86JiR9SiMWaDpi3nKLhwAyYeZwUpc7CStyN8ta6kHy
 HJ/NlGHoAeFlT6I2hrHyuJRgQXx7gd6uU2IKae9h7zas8DKh82fz/twPl
 RXITQ3+zHDPm7bj2IxgVrzajsjrRAnb+KIpAGfeqt92/ax6sM5H3ejlfB
 gi4Sv552LOMwe4LEXiTx74M+tgtjXhAtzQXm9+pBMleZ1ixDN1P1fpThF Q==;
X-CSE-ConnectionGUID: C57dqTq2Syq+7vNtv8L0/w==
X-CSE-MsgGUID: daJdYp+NSgqc6ck0eK9u4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5096828"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5096828"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:57:41 -0800
X-CSE-ConnectionGUID: kEKmcxriS763Y27Jg/6FeQ==
X-CSE-MsgGUID: GJgB+2KFSZazB9bDGCfKFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13723594"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa003.fm.intel.com with ESMTP; 02 Dec 2026 03:57:38 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1 4/4] drm/xe/ras: Avoid duplicate logging for recurrent
 DB-ECC errors
Date: Wed,  2 Dec 2026 17:27:19 +0530
Message-ID: <20261202115714.2320298-10-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Repeated DB-ECC errors on already hard-offlined pages can generate the
same log message and CPER record multiple times even though no new
action is required.

Suppress log and CPER emission when the repeated error is handled
successfully. Continue to report failures as before.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index b92295539499..a36d3ca95fbd 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -655,6 +655,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 {
 	struct xe_ras_memory_error *info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
+	bool recurrent;
 	int ret;
 
 	/*
@@ -691,11 +692,13 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			break;
 		}
 
+		recurrent = is_recurrent_db_ecc(xe, arr);
 		ret = handle_page_offline(xe, info->sw_address, true);
-		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
-			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
-			    "Double-bit ECC error detected at sw address 0x%llx\n",
-			    info->sw_address);
+		if (ret || !recurrent)
+			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
+				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
+				    "Double-bit ECC error detected at sw address 0x%llx\n",
+				    info->sw_address);
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
-- 
2.48.1

