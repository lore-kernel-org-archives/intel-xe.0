Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C695606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 15:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qe488Sof
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18F8010F779;
	Mon, 14 Dec 2026 15:54:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E97E10F779
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 15:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797263639; x=1828799639;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5xQ1si/rLnwHAN9+BeBm54yE5a/B/jY4P2ySkBwWoaY=;
 b=Qe488Sofd8OmfDicVKeq9c9HbBMKsXl1UIN6i/80xZGF9t1kz6vmoB2s
 ULA4aLNyd/puu4Q58w1AxkYjIsqbf97klX9/a8Z5PjULmgVKS7QpbL3wm
 Viep4NG8uAVL7KX9vE2zxK6NHNstouLUCOZsSR4s0JtpS70bQBJwGi979
 rHGaB0WE6cpGUNIjwTFWBO/dcIkO0iiA/WFoKhecfzu0M20L9EN1fOSuF
 KR/nL2Uov2GBOymkc/dl39D2qtBS7aD2QhiwGRfeooqLU7UkuMhvNAzFA
 wkkP/0H/TjcfvWuO7spaYmpcrqcTA1xG53s8mIwfuEmOzqeQjqCIoa4Md Q==;
X-CSE-ConnectionGUID: 4ElIvVyMSu6JB11M/VVGMw==
X-CSE-MsgGUID: Zjghb13TSjO6DYRFNg2bUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6290805"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6290805"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 07:53:54 -0800
X-CSE-ConnectionGUID: ArKaBUKHTSmQ+bA/FZyctQ==
X-CSE-MsgGUID: 107nGRppTz2kJoMyRwrbAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16587759"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 07:53:52 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v9 1/2] drm/xe/ras: Wedge device if page offline list is full
 during offlining
Date: Mon, 14 Dec 2026 21:23:40 +0530
Message-ID: <20261214155338.284741-5-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214155338.284741-4-soham.purkait@intel.com>
References: <20261214155338.284741-4-soham.purkait@intel.com>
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

When a page offline request is sent to the firmware, it response with
INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
any more pages.

Wedge the device with an unknown recovery method in this case, as
manual intervention is required.

Signed-off-by: Soham Purkait <soham.purkait@intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
---
v1:
 - Add consistent dmesg. (Riana)
v2:
 - Rebased.
 - Use INSUFFICIENT_RESOURCES(0x05) as responce.
v3:
 - Handle Wedge in handle_device_memory_errors. (Rodrigo)
v4:
 - Use sw sigid (SYSCTRL).
---
 drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 1f41481274f8..372bbc3ec08f 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
 			    "Double-bit ECC error detected at sw address 0x%llx\n",
 			    info->sw_address);
+		/*
+		 * Wedge the device with UNKNOWN method in case of page offline list full.
+		 */
+		if (ret == -ENOSPC) {
+			xe_log_err(xe, SYSCTRL, ret, "page offline list is full\n");
+			xe_wedge_declare(xe, 0);
+			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
+		}
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
-- 
2.43.0

