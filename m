Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96066606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hGCPOf/S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5ECB410E399;
	Wed, 16 Dec 2026 06:37:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6099710E361
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797403065; x=1828939065;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=UBXTLlU9bo7WPHH8VM5epXLhajuu5wSIBwkqa/WxaTw=;
 b=hGCPOf/SYpADNAWbgEbjpTEu70muGI1cC6T9UJWhhK7fnLi+QADcNdhz
 qqTsGqmgg7IEk/WldeYiPQgSVfX/pN5InLwN6gRd4DjHfEUckIbCPtSX5
 uw/cb+4ORhhWe8TshnYL5V1iIMVgjTeIjGlVnbz0i4ei0gjElGCD3ENNe
 jGN9FPBVUKbGJhLetV5bfIDS2BpwMOt4Jkf8uxWntO/pGn/uNZCCHoodl
 YP1cRu51wKJ0KdgMqHss7Ql3qcjwEkUeMEZHkCWm3P255Ks5d3S12stbq
 +u4avounwYmxImTKDZKmlHSySF0w2lKdK41IEIB/inwe0nenftdx/dDeo g==;
X-CSE-ConnectionGUID: yrWgbmEfSY2xojiHpCkcbg==
X-CSE-MsgGUID: HJRYT0QvTEu5kgJ+uuh4Wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6355454"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6355454"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:44 -0800
X-CSE-ConnectionGUID: YMfo/RwgSY29dnTxNbOehA==
X-CSE-MsgGUID: BGjcEioMR6WYXk6GNPFUfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17735562"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:43 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v11 1/3] drm/xe/ras: Wedge device if page offline list is full
 during offlining
Date: Wed, 16 Dec 2026 12:07:34 +0530
Message-ID: <20261216063732.922450-6-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216063732.922450-5-soham.purkait@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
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
index 4c0ac21a114a..9568c41b0a69 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -709,6 +709,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 		}
 
 		ret = handle_page_offline(xe, info->sw_address, true, &arr->counter);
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

