Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E46E606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 12:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nxDFUi29
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E8ED10F2CF;
	Mon,  7 Dec 2026 12:16:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E341B10F2CF
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 12:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796645764; x=1828181764;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=eORpfl0WFnswdiCQ2zPo77hSvsXGl3H7JHEVLk4qmHY=;
 b=nxDFUi29iUHh5h1uInvcpCwxi5RKPBjOSfg659BV/A4JaPCQiw4uar3n
 rzvykI7iS77CkKWVlIOIF2AcvqxqgdtAN3EvWwv2CfIg5tRL72r3gO/1B
 B3Qt4vZ2SDKfP0OR37p0hnuYu4PQEEFRVxEBA/hmMtcjS15jwqtBZytim
 wnVk/D9ofjyokOmXGfeOciK6+yDL4VS8VMIvctVjKOy9pFscIE7TH/y/4
 ttSuDyZES7x6wF7JkoHtffwmH1Y+J0BGJdomJvwQDdsRdVgURV/xKiNqM
 Jxn4reqn7f6flH65qVTW1IqQA29PfXVqwzk08wBspDu/mXw4xhLDVx112 A==;
X-CSE-ConnectionGUID: HotteVG9S9K+Pm8lpojyKg==
X-CSE-MsgGUID: OKXIlvIWTAy8XSynM4Tapw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5465500"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5465500"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:16:03 -0800
X-CSE-ConnectionGUID: iF8Mq50DQbiqtHDUkfFOvA==
X-CSE-MsgGUID: LktjZ0S/T/6NtsxULVD2sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14802182"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:16:02 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v4 1/2] drm/xe/ras: Wedge device if page offline list is full
 during offlining
Date: Mon,  7 Dec 2026 17:45:52 +0530
Message-ID: <20261207121550.2274185-5-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207121550.2274185-4-soham.purkait@intel.com>
References: <20261207121550.2274185-4-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
---
v1:
 - Add consistent dmesg. (Riana)
v2:
 - Rebased.
 - Use INSUFFICIENT_RESOURCES(0x05) as responce.
v3:
 - Handle Wedge in handle_device_memory_errors. (Rodrigo)
---
 drivers/gpu/drm/xe/xe_ras.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index dfe6ff34126c..67a59604b845 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -292,6 +292,10 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 	if (ret) {
 		xe_err(xe, "sysctrl: page offline command failed with status %#x\n",
 		       response.status);
+		if (response.status == XE_RAS_STATUS_INSUFFICIENT_RESOURCES) {
+			xe_err(xe, "[RAS]: page offline list is full\n");
+			return -ENOSPC;
+		}
 		return ret;
 	}
 
@@ -692,6 +696,13 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
 			    "Double-bit ECC error detected at sw address 0x%llx\n",
 			    info->sw_address);
+		/*
+		 * Wedge the device with UNKNOWN method in case of page offline list full.
+		 */
+		if (ret == -ENOSPC) {
+			xe_wedge_declare(xe, 0);
+			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
+		}
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
-- 
2.43.0

