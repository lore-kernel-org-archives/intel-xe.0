Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B157606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LnJxHl6I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6556710E1BE;
	Wed,  2 Dec 2026 11:57:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 007D010E1BE
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796212655; x=1827748655;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=H5lFU1bzpoxYePV0m1ZnneEmq5g/2gv1ystrGewg6C0=;
 b=LnJxHl6IErBRxOj1CHYXggK2abPLX6JcKEDw3a+i/nVpc1tk2mryAGu2
 njpCMvSP4+YxAa0FitMeto4mjHGjRVlhnME5MXTM1f+xgT4BPvk6kxKnO
 hpHpCP4/T6m/NO25cORd1XGjCWJ6CK020KHY52KW/Gq8xsuXseaM5obxi
 YXwu8VzTMFsMa7AdUzfx5ha/ZVugv/aUM0cbBuNzj+X+vJf/H9fka3cZY
 TeNoYyqfqDXHU0/E8cRi2bzBnx1iRDPH9OdLFA4Jucfaj9wdJ94RuWdCr
 zgZWn0/rzu+lUSeUeafwnscgZ7d89wrWWrCvnwS1uDwohqHEkywCCrMnV g==;
X-CSE-ConnectionGUID: XOuJJdMFRDW6B4CCxVbv1g==
X-CSE-MsgGUID: uGfBbmwyS3iyiieyBOu8jA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5096810"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5096810"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:57:34 -0800
X-CSE-ConnectionGUID: IiO6f/rERRu4EEmuH9679w==
X-CSE-MsgGUID: L+DmtrEYSZqmiLGL5GRI9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13723568"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa003.fm.intel.com with ESMTP; 02 Dec 2026 03:57:31 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1 2/4] drm/xe/ras: Downgrade repeated page removal message to
 debug
Date: Wed,  2 Dec 2026 17:27:17 +0530
Message-ID: <20261202115714.2320298-8-mallesh.koujalagi@intel.com>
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

Repeated errors on pages already hard-offlined by firmware only trigger
removal from the offline queue. Log these events at debug level to
avoid unnecessary dmesg noise.

Keep info-level logging for other page removals.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 6bce682c32d0..fa23325fb691 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -307,6 +307,9 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 		if (ret)
 			xe_err(xe, "[RAS]: Failed to store offlined page 0x%llx: %d\n",
 			       page_address, ret);
+	} else if (page_is_hard_offlined(xe, page_address)) {
+		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
+		       page_address);
 	} else {
 		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
 	}
-- 
2.48.1

