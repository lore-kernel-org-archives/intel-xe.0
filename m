Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A148606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 06:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5Dvj6dF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F89210E287;
	Tue, 15 Dec 2026 06:00:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EBDB10E287
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 06:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797314427; x=1828850427;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xs5HlIuWCfpq4pK3Z+g5XeOIaPHr6N5LzifcYOPHyaY=;
 b=F5Dvj6dFMf+FzbJGcAVoXt5qfSJei+YubDxhVtzrltFsX4zY9Onfei5l
 /BtXRSqkPieAQgslhPW3HYvZOiMaU80syTjbxvKMIggFoahhoqvDT2Pwt
 KUwru41VFJLifbCurLha9vkOQwnQU1cBZNYWXiOsiAkA4eDi5umIK1+UI
 79nX+8n2xr0Xja5OkKXbGhHAACSuaB6PMq0WL4JkW8z7V7O7z4bY325Zz
 XgiKbwciEg9Qc9YAJIWW9iIn3NLejEzUT2rOFmQTgDy40VJoFSns8nnb6
 aj3AOgKJhUnK8Ss5diOeuiRemMlx7DsNMO7FazeF7lm9BE5lHK2gfK3OB g==;
X-CSE-ConnectionGUID: KtEdSAnTR2K3Y4PBXD5+/A==
X-CSE-MsgGUID: 7hVyr1dGS76/msQBwmxoGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="137910"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="137910"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 22:00:27 -0800
X-CSE-ConnectionGUID: mjz/z9HrRfKz/BlZ40FGjA==
X-CSE-MsgGUID: Ha6JpkWBRtqIWg3Vx+NhsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16783414"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 22:00:24 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v10 1/2] drm/xe/ras: Wedge device if page offline list is full
 during offlining
Date: Tue, 15 Dec 2026 11:30:16 +0530
Message-ID: <20261215060014.534352-5-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215060014.534352-4-soham.purkait@intel.com>
References: <20261215060014.534352-4-soham.purkait@intel.com>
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

