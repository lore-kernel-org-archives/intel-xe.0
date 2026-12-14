Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCAA606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 09:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRITn6z4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A1EB10E1F3;
	Mon, 14 Dec 2026 09:02:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B94F010F3B2
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 09:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797238936; x=1828774936;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=S2wIVf/ycyMx05135PiEQ0rZTuFk3/Vp70TbB3QwiBA=;
 b=NRITn6z4S4OxS1X5Xzw0Mpb6amsFpzKfSXdRXDlTY9Me/nB0UeKLOewx
 cfRDisUxAzhjJv5cYcbshH5rGhRGYtdzYSxqyFmAQkEd2qGQU8+babDoE
 ckN93S+PlXgoCqdOMIIPqFO1QleW4zaOQWh58dA0qOaonnLrP2zdONYK0
 Qn9ALSNMGKYtkhHxhJtpgoAmOiYFTCQwA0W14Qp/5pO7f1y45mFyEcZ3n
 uR+38zlEKP7Rd8XivWHEjCanMIG7prdxLWp6Xncv9/71jwhHU0ZVSXNyC
 TdiETRgXGE0oWOib8OGy+5B/qieGriwTZe9WgDlYRuk/hB3h7/AGowzL3 g==;
X-CSE-ConnectionGUID: suk+nEgwRAeK3lOQ+UxLWQ==
X-CSE-MsgGUID: 8wGKLkZmR2aZKCLBCg0soA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6324740"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6324740"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:02:15 -0800
X-CSE-ConnectionGUID: JEisMjSuQbizCZp7n5QLDg==
X-CSE-MsgGUID: 8c5WLNchQ+GFvI3bqxDyug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16521935"
Received: from nuc7i7bnh.iind.intel.com ([10.190.216.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:02:13 -0800
From: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 karthik.poosa@intel.com, raag.jadav@intel.com, soham.purkait@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com, rodrigo.vivi@intel.com,
 Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
Subject: [PATCH v2] drm/xe/sysctrl: Add debugfs to read OCODE status
Date: Mon, 14 Dec 2026 14:23:09 +0530
Message-Id: <20261214085309.953789-1-hiresh.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a read-only debugfs file, sc/ocode_status, that reports whether the
OCODE firmware is running on the System Controller.

The file queries the application status through
xe_sysctrl_oobmsm_fw_status() under a runtime PM reference and prints
the state from enum xe_sysctrl_fw_status: Invalid, Not Loaded, Booted,
Initialized or Comm Failure. A mailbox failure can then be told apart
from OCODE not being loaded or booted yet. The file lives next to the
other sysctrl debugfs entries, so it is only created on platforms with
a System Controller, and it is readable by the owner only.

This lets tests check the OCODE state after probe, resume, or a forced
load, without parsing the kernel log.

v2:
- Print the state from existing enum. (Rodrigo)
- Limit the file permission to owner. (Anirban)

Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_sysctrl.c         | 15 +++++++++++
 drivers/gpu/drm/xe/xe_sysctrl.h         |  1 +
 drivers/gpu/drm/xe/xe_sysctrl_debugfs.c | 35 +++++++++++++++++++++++++
 3 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysctrl.c
index d362e8156fca..7b10f4f2767f 100644
--- a/drivers/gpu/drm/xe/xe_sysctrl.c
+++ b/drivers/gpu/drm/xe/xe_sysctrl.c
@@ -200,6 +200,21 @@ bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe)
 	       XE_SYSCTRL_FIRMWARE_APP_INITIALIZED;
 }
 
+/**
+ * xe_sysctrl_oobmsm_fw_status() - Get oCode firmware lifecycle state
+ * @xe: xe device instance
+ *
+ * Callers must only invoke this on platforms where System Controller is
+ * present (xe->info.has_sysctrl).
+ *
+ * Return: oCode firmware state, %XE_SYSCTRL_FIRMWARE_COMM_FAILURE if the
+ * System Controller could not be queried
+ */
+enum xe_sysctrl_fw_status xe_sysctrl_oobmsm_fw_status(struct xe_device *xe)
+{
+	return xe_sysctrl_check_app_status(xe, XE_SYSCTRL_APP_OCODE);
+}
+
 /**
  * xe_sysctrl_is_diag_fw_ready() - Check if diag firmware is fully initialized
  * @xe: xe device instance
diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h b/drivers/gpu/drm/xe/xe_sysctrl.h
index c0b6d4330c88..b1c75ae279d8 100644
--- a/drivers/gpu/drm/xe/xe_sysctrl.h
+++ b/drivers/gpu/drm/xe/xe_sysctrl.h
@@ -21,6 +21,7 @@ int xe_sysctrl_init(struct xe_device *xe);
 void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
 void xe_sysctrl_pm_resume(struct xe_device *xe);
 bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
+enum xe_sysctrl_fw_status xe_sysctrl_oobmsm_fw_status(struct xe_device *xe);
 bool xe_sysctrl_is_diag_fw_ready(struct xe_device *xe);
 int xe_sysctrl_sdk_api_version(struct xe_device *xe, u16 *version);
 
diff --git a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
index e0db099ef0ad..c73af77d3c3a 100644
--- a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
@@ -472,6 +472,38 @@ static const struct file_operations xe_sysctrl_mailbox_fops = {
 	.release = single_release,
 };
 
+static const char *xe_sysctrl_fw_status_str(enum xe_sysctrl_fw_status status)
+{
+	switch (status) {
+	case XE_SYSCTRL_FIRMWARE_APP_INVALID:
+		return "Invalid";
+	case XE_SYSCTRL_FIRMWARE_APP_NOT_LOADED:
+		return "Not Loaded";
+	case XE_SYSCTRL_FIRMWARE_APP_BOOTED:
+		return "Booted";
+	case XE_SYSCTRL_FIRMWARE_APP_INITIALIZED:
+		return "Initialized";
+	case XE_SYSCTRL_FIRMWARE_COMM_FAILURE:
+		return "Comm Failure";
+	default:
+		return "Unknown Error";
+	}
+}
+
+static int xe_sysctrl_ocode_status_show(struct seq_file *m, void *data)
+{
+	struct xe_device *xe = m->private;
+	enum xe_sysctrl_fw_status status;
+
+	scoped_guard(xe_pm_runtime, xe)
+		status = xe_sysctrl_oobmsm_fw_status(xe);
+
+	seq_printf(m, "status: %s\n", xe_sysctrl_fw_status_str(status));
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(xe_sysctrl_ocode_status);
+
 /**
  * xe_sysctrl_debugfs_register - Register debugfs entries for System Controller
  * @sc: xe_sysctrl instance
@@ -497,4 +529,7 @@ void xe_sysctrl_debugfs_register(struct xe_sysctrl *sc, struct dentry *parent)
 
 	xe_sysctrl_register_entry(root, &sc->debugfs.mailbox, sc, "mailbox", 0, 0,
 				  &xe_sysctrl_mailbox_fops);
+
+	debugfs_create_file("ocode_status", 0400, root, sc_to_xe(sc),
+			    &xe_sysctrl_ocode_status_fops);
 }
-- 
2.34.1

