Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F32E606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 08:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fvB/HmwY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DC8210E330;
	Tue,  8 Dec 2026 08:22:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB49A10E330
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 08:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796718139; x=1828254139;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=aKbojw2zl7R1DtdIc3D8lxxwrSCMa8BpMh40Y0fEFgg=;
 b=fvB/HmwYaEMQwkXz4g1r6sf6906YPmi8Y54O/N/Qbj8W98lgi80stHJ4
 9GG2SMHa+bGN7cE+joaC6w59K+5jblxj/WnXDyE0ndgz7IgKhxDPidjeT
 LX0vDxpjbG5xag/Omip89Eb4q/A4liTOEzE8ToJUEzxML7DMYicSucdtK
 ZZI9bydPz1KEM9ZUue4RTco6TYT48g/hXlBDFz3N48s69TH5ANwGO3Uii
 dbsPFMUpfewlkcjlCCX5rAfSX8copa/FHQE331NFARts0V29EVZqJERpX
 hfucLH8FasXXbXEr04+wi2JKWBjlVS3CpkJd1hxR3OcNFWajdOBhvLgEa g==;
X-CSE-ConnectionGUID: EdVU+/JkRLmbH1Jq4BIuCA==
X-CSE-MsgGUID: p/fTaJSCSraAyNmR6WqILA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5631966"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5631966"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:22:18 -0800
X-CSE-ConnectionGUID: LBovbkdaTkSo9GkiyFMF0A==
X-CSE-MsgGUID: /aDci4EoSd2RHzYQNmeVYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15056272"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:22:16 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v5] drm/xe/ras: Wedge device if page offline list is full
 during offlining
Date: Tue,  8 Dec 2026 13:52:09 +0530
Message-ID: <20261208082208.2312206-2-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a page offline request is sent to the firmware, it response with
INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
any more pages.

Wedge the device with an unknown recovery method incase of
INSUFFICIENT_RESOURCES in runtime, as manual intervention is
required and report page offline list is full if total pages
is equal to max pages at probe.

Signed-off-by: Soham Purkait <soham.purkait@intel.com>
---
v1:
 - Add consistent dmesg. (Riana)
v2:
 - Only report if page offline list
   is full at probe. (Rodrigo)
 - Use INSUFFICIENT_RESOURCES(0x05) as responce.
v3:
 - Handle Wedge in handle_device_memory_errors. (Rodrigo)
v4:
 - Add CPER logs. (Riana)
---
 drivers/gpu/drm/xe/xe_ras.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index dfe6ff34126c..04b54f88c8a7 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -469,6 +469,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 			return;
 		}
 	} while (common->additional_data);
+
+	if (list_req && state->max_pages && total_pages >= state->max_pages)
+		xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
 }
 
 /*
@@ -692,6 +695,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
 			    "Double-bit ECC error detected at sw address 0x%llx\n",
 			    info->sw_address);
+		/*
+		 * Wedge the device with UNKNOWN method in case of page offline list full.
+		 */
+		if (ret == -ENOSPC) {
+			xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
+			xe_wedge_declare(xe, 0);
+			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
+		}
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
-- 
2.43.0

