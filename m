Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CDD606A6A7
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qw+E5EES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00FED10EC78;
	Fri,  4 Dec 2026 19:42:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FD7E10EC80
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796413341; x=1827949341;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ze3wO/iq7GPzA6cDsVQ6bS0O2uAWu/HJFIJu0tme+9Y=;
 b=Qw+E5EESo1adpIRV8BINBd6/T2JqnnF7wZ/Q4MDq9nlPzUWFwU+nvbFv
 GYOhGQiwd6bLbM1hH+EqPrms1lnfsBFZBcQ5vERitoMCsEQ2E/R/zPJvg
 c5GJfsEImqBBEIJUrBgb4mr06ijpQUnGtpm2pqDkjQtF6JDTlfrR7bakR
 NcCGknEX6YDgU+83OWJVvaG0ALfpOSG2n3T3AOrb2oCacHJ97j89+5TpS
 04+woTSC6xZVKSReG5lbdZq/BYJrInT/fqEuV4rNgBb9d6iiRszGpEXQD
 tchcHRECH2rCC1KOsTAHDviki8tynL9JkaOZ62EWHGJQdzfNj0mAjZ8iW A==;
X-CSE-ConnectionGUID: 635bQIh0S7ebmOV6rxY2jg==
X-CSE-MsgGUID: sTZjSq5rRhWLq8BMDlBEcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="20202"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="20202"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:12 -0800
X-CSE-ConnectionGUID: 5pVhbrDnSXGSLrvCNVS61g==
X-CSE-MsgGUID: dAP0oE/tRn6ygowP0TK8rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13974339"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:12 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>
Subject: [PATCH v3 2/6] drm/xe: Define WCL as a PTL subplatform
Date: Fri,  4 Dec 2026 19:34:59 +0000
Message-ID: <20261204193456.1035581-10-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
References: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WCL will support a different GSC binary than PTL, so we need to be able
to distinguish the two platforms.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Reviewed-by: Alan Previn <alan.previn.teres.alexis@intel.com>
---
 drivers/gpu/drm/xe/xe_pci.c            | 6 ++++++
 drivers/gpu/drm/xe/xe_platform_types.h | 1 +
 2 files changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index ac04a45ab13e..4b4cf03f92cd 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -450,6 +450,8 @@ static const struct xe_device_desc bmg_desc = {
 	.vm_max_level = 4,
 };
 
+static const u16 wcl_ids[] = { INTEL_WCL_IDS(NOP), 0 };
+
 static const struct xe_device_desc ptl_desc = {
 	PLATFORM(PANTHERLAKE),
 	.dma_mask_size = 46,
@@ -462,6 +464,10 @@ static const struct xe_device_desc ptl_desc = {
 	MULTI_LRC_MASK,
 	.needs_scratch = true,
 	.needs_shared_vf_gt_wq = true,
+	.subplatforms = (const struct xe_subplatform_desc[]) {
+		{ XE_SUBPLATFORM_WILDCATLAKE, "WCL", wcl_ids },
+		{ }
+	},
 	.va_bits = 48,
 	.vm_max_level = 4,
 };
diff --git a/drivers/gpu/drm/xe/xe_platform_types.h b/drivers/gpu/drm/xe/xe_platform_types.h
index 3447848b74e3..9399198278a0 100644
--- a/drivers/gpu/drm/xe/xe_platform_types.h
+++ b/drivers/gpu/drm/xe/xe_platform_types.h
@@ -38,6 +38,7 @@ enum xe_subplatform {
 	XE_SUBPLATFORM_DG2_G11,
 	XE_SUBPLATFORM_DG2_G12,
 	XE_SUBPLATFORM_BATTLEMAGE_G21,
+	XE_SUBPLATFORM_WILDCATLAKE,
 };
 
 #endif
-- 
2.53.0

