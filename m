Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19350606A332
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=alXKqjdK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC98610F4C0;
	Mon, 21 Dec 2026 09:45:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24C9E10F4C0
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846299; x=1829382299;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Aqh774m8pBBkYYO28tGh86VFdnxYIwPxqT2iN1spCcE=;
 b=alXKqjdKhCy5U0M4EZ+aQcUCBgnuN9MBUAdoHhMTcE87ipphIJrQ/aFu
 COD/sgAAIBXXDQAAZlub5TSm5o/tmvQi4u3ojHhqh7FRnSoUh3K+E3GjV
 J5q4NoNBmXAoh731M+VCPcQD/eVcpipLWnH3HC74t7NU2Ivf6JPM6ETM7
 ZKxK3QVlGZ2ytLrgdYCh1/VXmudSVskd24uWExCAtT5DEzapO3ik5PuN4
 OliLyGF4Y0owbtk+tjD1NowHrGGWdBwS+6B7ctcCBWrDfHjGfebcy/Bik
 dIstdtWYCShM4WFKqzCGDKUi/FmCQ2GBo76p9DPSlSRnmUhHUVd5BATBA g==;
X-CSE-ConnectionGUID: n+YaRj+HQ+il8Xr6N3vP+Q==
X-CSE-MsgGUID: ALr7yS1XSAmVyQXdWOtvKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6950786"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6950786"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:44:58 -0800
X-CSE-ConnectionGUID: lBOT/1NoTcqqPVfUzHyC1w==
X-CSE-MsgGUID: Ky8CoLX/TPW6hDbgsjFXxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18778752"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:44:56 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com, rodrigo.vivi@intel.com,
 soham.purkait@intel.com, Anoop Vijay <anoop.c.vijay@intel.com>,
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Subject: [PATCH 1/4] drm/xe: Move sysctrl feature flag disablement to VF
 device info setup
Date: Mon, 21 Dec 2026 15:14:41 +0530
Message-ID: <20261221094440.3418509-7-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261221094440.3418509-6-riana.tauro@intel.com>
References: <20261221094440.3418509-6-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The sysctrl and SoC remapper feature flags are set in early probe but
only cleared for VFs later in probe. Clear them together with the other
VF-specific device info.

Cc: Anoop Vijay <anoop.c.vijay@intel.com>
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/xe_device.c | 3 +++
 drivers/gpu/drm/xe/xe_pci.c    | 6 ------
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d1a6ed2d1500..6a2d00212b6c 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -694,6 +694,9 @@ static void vf_update_device_info(struct xe_device *xe)
 	xe->info.skip_pcode = 1;
 	xe->info.has_drm_ras = false;
 	xe->info.has_device_uid = false;
+	xe->info.has_sysctrl = 0;
+	xe->info.has_soc_remapper_sysctrl = 0;
+	xe->info.has_soc_remapper_telem = 0;
 }
 
 static int xe_device_vram_alloc(struct xe_device *xe)
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 2af9258f74b1..8ca68dbf9af3 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -1098,12 +1098,6 @@ static int xe_info_init(struct xe_device *xe,
 	xe->info.has_64bit_timestamp = graphics_desc->has_64bit_timestamp;
 	xe->info.has_mem_copy_instr = GRAPHICS_VER(xe) >= 20;
 
-	if (IS_SRIOV_VF(xe)) {
-		xe->info.has_sysctrl = 0;
-		xe->info.has_soc_remapper_sysctrl = 0;
-		xe->info.has_soc_remapper_telem = 0;
-	}
-
 	for_each_remote_tile(tile, xe, id) {
 		int err;
 
-- 
2.47.1

