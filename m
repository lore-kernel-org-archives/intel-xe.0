Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72B5606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdB1Wp86
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67C0110E4A8;
	Thu, 10 Dec 2026 10:49:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BAF310E4A8
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796899790; x=1828435790;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=gTWcZfVCIZN8V+Qq9jPVv1RuuxybDCWAUpWdZvoPCtQ=;
 b=VdB1Wp869jVHIL/Gx3jBM1zNT8ekzYXZX55I9Elg443UA3Bz4xuh5HhA
 HCAGY5E4FSRKWMOBA0zuNKjJvD0o1y+EHlNv0kNhqAZhD0DiJGsGf0qp5
 OBxQudPawxD+zmeuw/4KhPRUAySp8SoIW6sGqU+ExXQ4NVkn9luFJ8OHT
 MlNLpno3N+H53T5sKrUbNeUT1jIRKCfl+RA3Pn2TUMqHL/biNcf34Ia/V
 t/3DtQj3TYev3e4WFevkzCHX7AZ4UR9YXQoGBGN9RAmiwH1tsLJ9+Np4A
 c81su6j+bopnKQgTuOIdioDJzWK3HF7eiLIpeJcphjfe6FHfbXYYQ5tVA Q==;
X-CSE-ConnectionGUID: PFbMfx0ZTGWexdJHOiQJUw==
X-CSE-MsgGUID: ZhlmCsmzStyrmZ9z2ftB9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5801995"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801995"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:49:50 -0800
X-CSE-ConnectionGUID: BTkVQSLLTQ62tdAdKnl5vA==
X-CSE-MsgGUID: u1JSjnXMSLWCG5/EGgvubg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15577601"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:49:48 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v7 1/2] drm/xe/ras: Wedge device if page offline list is full
 during offlining
Date: Thu, 10 Dec 2026 16:19:35 +0530
Message-ID: <20261210104933.2728172-5-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210104933.2728172-4-soham.purkait@intel.com>
References: <20261210104933.2728172-4-soham.purkait@intel.com>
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
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
---
v1:
 - Add consistent dmesg. (Riana)
v2:
 - Rebased.
 - Use INSUFFICIENT_RESOURCES(0x05) as responce.
v3:
 - Handle Wedge in handle_device_memory_errors. (Rodrigo)
---
 drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 1f41481274f8..6c93b757a3c2 100644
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
+			xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
+			xe_wedge_declare(xe, 0);
+			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
+		}
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
-- 
2.43.0

