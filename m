Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F97606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAxqmHos
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 089BF10F32B;
	Sat, 19 Dec 2026 15:40:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6CE910F325
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797694828; x=1829230828;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=VPCs3Dvnmxe+0/0O+bwAkXlUKnrWR1qzDYNSMB4pMyQ=;
 b=WAxqmHosKCaVXS0ZfvX+roOh4mJ74feuEQUzhai778aOz2SZvcbMSdiR
 BCrT/ofrv/4OoVyzFVn2/liiaFb/id96T313rJqLKgwIslNrPcvvwIxbo
 7Z0FgagPMR7zBipqS27AYt0GnG5vMCVvMDdIoGOL4KjXWHbR/kJxbwohu
 gn4vKpMVpLtk3KbLXoAFCXNPN64y4Mg9Vca+6rmI3McyBY/7h++h36S3q
 5oBMnVYrtqY9bs09A4j5kRONp5uIr+o2j9xY6A6W3h44ZlSSekmX/HIvJ
 Uy8cc2hkHGAnxs+tq+sC4S/mG6CzJ/msgd2VOV6MV9n7KN6tRfDJ8UieB A==;
X-CSE-ConnectionGUID: ybHOR1a1R5yC9X1fH7W6Yw==
X-CSE-MsgGUID: dQKcVG83RZymPe4U2feyWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6881881"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6881881"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 07:40:28 -0800
X-CSE-ConnectionGUID: Cq9JgicQRAy4SFy47+tqtQ==
X-CSE-MsgGUID: iFJ8aROrSUe3cLMnvRuoog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; d="scan'208";a="18795373"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 07:40:26 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v3 05/13] drm/xe/vf: Document that page offlining configfs is
 ignored
Date: Sat, 19 Dec 2026 16:38:52 +0100
Message-ID: <20261219153903.359273-6-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219153903.359273-1-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On VFs, page offlining is controlled by the PF, which tracks the bad
pages and reports them to the VF. The enable_vram_page_offline and
bad_page_decay_secs configfs attributes are ignored there, but configfs
can't reliably hide them for VFs, as a VF assigned to a VM can't be
identified before probe.

Document that these attributes are ignored on VFs, and log it at VF
init.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs.c | 6 ++++--
 drivers/gpu/drm/xe/xe_sriov_vf.c | 9 +++++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 3a05e1cd9dda..f2267eb1a9b7 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -163,7 +163,8 @@
  *
  *      # echo 0 > /sys/kernel/config/xe/0000:03:00.0/enable_vram_page_offline
  *
- * This attribute can only be set on CRI before binding to the device.
+ * This attribute can only be set on CRI before binding to the device. It is
+ * ignored on VFs, where page offlining is controlled by the PF.
  *
  * Bad page decay:
  * ---------------
@@ -174,7 +175,8 @@
  *
  *      # echo 3600 > /sys/kernel/config/xe/0000:03:00.0/bad_page_decay_secs
  *
- * This attribute can only be set on CRI before binding to the device.
+ * This attribute can only be set on CRI before binding to the device. It is
+ * ignored on VFs, where page offlining is controlled by the PF.
  *
  * Allowed engines:
  * ----------------
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.c b/drivers/gpu/drm/xe/xe_sriov_vf.c
index 732378c35fb9..296c1cbae7c7 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_sriov_vf.c
@@ -234,6 +234,14 @@ static void vf_migration_init_early(struct xe_device *xe)
 
 }
 
+static void vf_page_offline_init_early(struct xe_device *xe)
+{
+	if (xe->info.platform != XE_CRESCENTISLAND)
+		return;
+
+	xe_sriov_dbg(xe, "page offlining is controlled by the PF, configfs policy is ignored\n");
+}
+
 /**
  * xe_sriov_vf_init_early - Initialize SR-IOV VF specific data.
  * @xe: the &xe_device to initialize
@@ -241,6 +249,7 @@ static void vf_migration_init_early(struct xe_device *xe)
 void xe_sriov_vf_init_early(struct xe_device *xe)
 {
 	vf_migration_init_early(xe);
+	vf_page_offline_init_early(xe);
 }
 
 static int vf_migration_init_late(struct xe_device *xe)
-- 
2.43.0

