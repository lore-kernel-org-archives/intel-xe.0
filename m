Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12E6606A32E
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d36m0KLR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B364B10E526;
	Wed,  2 Dec 2026 11:25:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7916112078
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796210702; x=1827746702;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6jMZZasnOz9I8P42WFw0IiKdiKnayTON43tRCmOfpXU=;
 b=d36m0KLRKYcFGuYtKttVV9RKdQbUedm8dhk/fxq+Ia9JL1aL5hHJJB1m
 0qlbkTqRkqnvDtVTSnvUhPnUH7uztA26LxF6Zwh/M/r14cqte9rbX0k8T
 NthLTPiWuuloh562U2Mu3Owi2RLMFfTxv4PbVaXLl2YKG+HBTJ0X3rFL0
 jiJOwAk2UsNTS6u+5DxYQEtoN38zybKQ23C9oizgMFYNdlKVsoNhEsKkx
 +UfDHY1l5nyNE8ab+SLSmXTY+8rSnw3APMzqlhmaq+ke5n63whhNA+S5j
 iiNzMFAXfCfQKsW43t73XAGsCFlSEIk+KRDTQZ5m9hUI8r2NP7XydPIZa g==;
X-CSE-ConnectionGUID: 8yad2V9wQw6Cn17Mero9gw==
X-CSE-MsgGUID: 5QymtFdtQvKY9vJROSJauQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5032276"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5032276"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:24:57 -0800
X-CSE-ConnectionGUID: o7vxScNMRj2lemdEDqJTzQ==
X-CSE-MsgGUID: VIJ5D3wwQFu7c40C8ixaDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13885077"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:18:30 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com, raag.jadav@intel.com,
 riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 aravind.iddamsetty@intel.com, heikki.krogerus@linux.intel.com,
 himal.prasad.ghimiray@intel.com
Subject: [PATCH v3 2/5] drm/xe: Request cold-reset recovery on AMC OOB request
 alert
Date: Wed,  2 Dec 2026 16:48:23 +0530
Message-ID: <20261202111820.1404257-9-badal.nilawar@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202111820.1404257-7-badal.nilawar@intel.com>
References: <20261202111820.1404257-7-badal.nilawar@intel.com>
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

AMC sends an OOB power-down request alert to KMD before powering down the
SoC. Notify userspace through a uevent to request cold-reset recovery.

Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>
---
 drivers/gpu/drm/xe/xe_amc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
index 1069ec365cda..3ae55461b9c6 100644
--- a/drivers/gpu/drm/xe/xe_amc.c
+++ b/drivers/gpu/drm/xe/xe_amc.c
@@ -164,12 +164,12 @@ static void xe_amc_work(struct work_struct *work)
 
 	switch (alert_reason) {
 	case AMC_ALERT_FW_DOWNLOAD:
-	case AMC_ALERT_OOB_REQUEST:
 	case AMC_ALERT_OOB_RESET:
 	case AMC_ALERT_CATERR:
 		alert_str = amc_alert[alert_reason];
 		recovery = DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET;
 		break;
+	case AMC_ALERT_OOB_REQUEST:
 	case AMC_ALERT_THERMAL_TRIP:
 		alert_str = amc_alert[alert_reason];
 		recovery = DRM_WEDGE_RECOVERY_COLD_RESET;
-- 
2.56.0

