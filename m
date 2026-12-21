Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517A5606A339
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k6xe3OmD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18C6310E8CF;
	Mon, 21 Dec 2026 09:45:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 012C510E8CF
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846310; x=1829382310;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=j3rsNgdcFr96/nWf0QsZxBZia7jtEkJ/1aoBt0TykXk=;
 b=k6xe3OmDfXXKEPBN1hbVuqMZ1x3TEOx/yB6VFrECKSbbPvbWG1d8aEd7
 rHsVvCENL7CzuQn/pw1G57b89IsjKJiXkyHE2E+tu8SS0yI6muvEHAQHl
 Gks9Sc+gSth+fvfqmP8sLxjrS607FkRRwBRtZRPT2Le7ypcTKAtbzknNb
 ENfIHgOIuyA3Njjb1KQGNqNcgqf+q0DP7bNh6Ee27SHn7c/dHOpAnUw/u
 NYDdIEAyPGmgYuoALliRJT3Zkpra9eU7LjtIaWVJuEqQM6wWT/1CF09GQ
 bi6mDcgZ2mmRpNglbP5rbRGi9ZG6atU6kIY90ObC6DqxJcYbU3fO09Nyv w==;
X-CSE-ConnectionGUID: GFqpNfqXQgG0/VbODFh0MQ==
X-CSE-MsgGUID: iKbEho57QHeTOCasArulIw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6950807"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6950807"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:45:09 -0800
X-CSE-ConnectionGUID: A7hdEzUGQCSJadiRCQsjPw==
X-CSE-MsgGUID: ZWw5b/FOSCGh+AOJ6h7nTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18778842"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:45:08 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com, rodrigo.vivi@intel.com,
 soham.purkait@intel.com
Subject: [PATCH 4/4] drm/xe/cper: Add fw_id to Intel CPER header
Date: Mon, 21 Dec 2026 15:14:44 +0530
Message-ID: <20261221094440.3418509-10-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261221094440.3418509-6-riana.tauro@intel.com>
References: <20261221094440.3418509-6-riana.tauro@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a fw_id field to the Intel CPER header and fill it with the IFWI
firmware code and data versions on supported platforms.

Cc: Badal Nilawar <badal.nilawar@intel.com>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/xe_cper.c       | 6 ++++++
 drivers/gpu/drm/xe/xe_cper_types.h | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_cper.c b/drivers/gpu/drm/xe/xe_cper.c
index 3dcbceb04c46..4ed3ce8441d5 100644
--- a/drivers/gpu/drm/xe/xe_cper.c
+++ b/drivers/gpu/drm/xe/xe_cper.c
@@ -133,6 +133,12 @@ static void cper_init_intel_hdr(struct xe_device *xe, const union xe_cper_error_
 		ihdr->validation_bits |= XE_CPER_VALID_DRV_VERSION;
 	}
 #endif
+
+	if (xe->info.has_fw_ver) {
+		snprintf(ihdr->fw_id, sizeof(ihdr->fw_id), "%016llx-%08x",
+			 xe->fw_code_ver, xe->fw_data_ver);
+		ihdr->validation_bits |= XE_CPER_VALID_FW_ID;
+	}
 }
 
 static void cper_init_record_hdr(struct xe_device *xe, u8 severity,
diff --git a/drivers/gpu/drm/xe/xe_cper_types.h b/drivers/gpu/drm/xe/xe_cper_types.h
index 5cfa32c75764..6da32d6dbf8a 100644
--- a/drivers/gpu/drm/xe/xe_cper_types.h
+++ b/drivers/gpu/drm/xe/xe_cper_types.h
@@ -27,6 +27,7 @@
 #define XE_CPER_VALID_SIG_ID		0x0004
 #define XE_CPER_VALID_PCI_BDF		0x0008
 #define XE_CPER_VALID_DRV_VERSION	0x0010
+#define XE_CPER_VALID_FW_ID		0x0020
 
 /*
  * Intel CPER GUID Namespace — RFC 9562 UUIDv5 (SHA-1 name-based)
@@ -103,8 +104,10 @@ struct xe_cper_intel_hdr {
 	char pci_bdf[16];
 	/** @drv_version: Driver source version string (THIS_MODULE->srcversion) */
 	char drv_version[25];
+	/** @fw_id: IFWI version string */
+	char fw_id[256];
 	/** @reserved: Reserved for future use, must be zero */
-	u8 reserved[258];
+	u16 reserved;
 	/** @einfo_size: Size of xe_cper_intel_info */
 	u16 einfo_size;
 	/** @reserved1: Reserved for future use, must be zero */
-- 
2.47.1

