Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC1E606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 09:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UljgvJAN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DE4910FCBC;
	Tue, 15 Dec 2026 09:06:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B33D10E1B3
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 09:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797325602; x=1828861602;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=P51AuTRQj3yucs7Fovn1k8ZxFWvpYi4JqBbPXdbl6N4=;
 b=UljgvJANCafXSnvPKG+0+V8hcSYnVNl7nNt5BE1WxSLmlQxJXCEX8xdZ
 nHb7O6u7iBvFVpV1HVpsm3CQURn38bp0eIbNHmPLy5cWwxoQeGnwzO58s
 LMmb35rXpYW2gYlYxYel2OOAbgDqYuYGCc9DtSGUN8KNzsFlKCLe/oE62
 729r1fbDa3Mz0K+q/OcoLdwVd0QISK+hOTpe3KlDjEk/tu0RL+5NRiycQ
 avBD6ty7bbwRhKq2V7t8VqYBNugd5QMbo1lXLncOJGcdyuWCesjVmFwHe
 FL2S9tJcF6UZs8s3MDNIhITB9gABmIPNbzo7ghBshVBqv4QZelbp5GYUJ A==;
X-CSE-ConnectionGUID: 437BBUmzRxGdQDyS437XgQ==
X-CSE-MsgGUID: gbnKFPqlSrW+z1f3dB5dTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6246495"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6246495"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:06:41 -0800
X-CSE-ConnectionGUID: 9PxvUtJiRlCcwBcVwVNpNQ==
X-CSE-MsgGUID: WbSKtFFbRKeRrYQJTq18pQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18916135"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 01:06:38 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1] drm/xe/ras: Improve error log messages
Date: Tue, 15 Dec 2026 14:36:25 +0530
Message-ID: <20261215090625.2578950-2-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace generic "Unknown error" messages with more useful error
information for SoC internal and device memory errors.

Log the raw error value for SoC errors and the error category for
device memory errors to help with debugging.

No functional change.

Cc: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 4c0ac21a114a..b14fd223e3ba 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -664,7 +664,7 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
 	memcpy(&raw_source, source, sizeof(raw_source));
 	xe_log_comp(xe, ras_sev_to_cper_sev(arr->counter.common.severity), SOC_INTERNAL,
 		    &arr->counter, sizeof(arr->counter),
-		    "Unknown error detected: 0x%08x\n", raw_source);
+		    "error detected: 0x%08x\n", raw_source);
 	return XE_RAS_RECOVERY_ACTION_RESET;
 }
 
@@ -720,7 +720,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 		break;
 	default:
 		xe_log_comp(xe, cper_sev, DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
-			    "Unknown error detected\n");
+			    "error detected 0x%08x\n", info->category);
 		return XE_RAS_RECOVERY_ACTION_RESET;
 	}
 
-- 
2.48.1

