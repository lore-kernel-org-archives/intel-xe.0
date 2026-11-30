Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFFF606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ePql9Ede
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBEFD10F0BF;
	Mon, 30 Nov 2026 15:03:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A935010F0BF
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 15:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796051028; x=1827587028;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=53taZy1T6UDKsrTSeG/lB2XvTxQU4oipXtKA8ZHzDYs=;
 b=ePql9EdeZe7ZQbM2OuYK9Zm/ueyE3pkRSm1aP4k8JpOMWy4WH/sX74EK
 KvQVpi4r66XXN/9LnPjL76LNbtH3xYbFRe/c/jRpAsg4FRdVMVDCMwjqG
 Fl1mWBDmj3GFWExZH7g6i5gfKvE9y3jaO84p3HjXFD7+p+Ls+rgPHmmi8
 TznNkFWAdFcMs9YEsVs/bcX1cHtVeCItWOC82sOqGLAUrAaoQm0zDXGBr
 9ChYmk/GOLF5MffGanwP0AZpqYSZc7dN4YqJ9B2TJ+2LbkMg3IaWAACb+
 4ZrI0tYGkpEcNYj6mC16dTvrBpg9HkAYfT4eJxK/3HQL57zlN5vhlbf4h A==;
X-CSE-ConnectionGUID: c3ZxU/S/QlayyIDWWZHM9A==
X-CSE-MsgGUID: kaX38d5sR/mMHBqez2phuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4765926"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4765926"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:48 -0800
X-CSE-ConnectionGUID: sqDAIAe8Qp6Y+tsaHk+tnQ==
X-CSE-MsgGUID: gUm7xzJZQ1eNNvBDK6jPYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12827871"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:46 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, satyanarayana.k.v.p@intel.com,
 tomasz.lis@intel.com, raag.jadav@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 4/5] drm/xe/pf: Preserve VF PCI config space across PF FLR
Date: Mon, 30 Nov 2026 16:03:14 +0100
Message-ID: <20261130150315.1954064-5-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130150315.1954064-1-lukasz.laguna@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On PF FLR, the PCI core doesn't preserve the config space of enabled
VFs, so it's lost. Save the VF PCI state before PF FLR and restore it
after the reset completes.

Add an SR-IOV pre-FLR step to the reset handler for saving the state,
and restore it in the SR-IOV post-FLR step.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_pci_error.c |  2 ++
 drivers/gpu/drm/xe/xe_pci_sriov.c | 38 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_pci_sriov.h | 10 ++++++++
 drivers/gpu/drm/xe/xe_sriov.c     | 17 ++++++++++++++
 drivers/gpu/drm/xe/xe_sriov.h     |  1 +
 5 files changed, 68 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pci_error.c b/drivers/gpu/drm/xe/xe_pci_error.c
index 9b54ae2d392f..ed3060071708 100644
--- a/drivers/gpu/drm/xe/xe_pci_error.c
+++ b/drivers/gpu/drm/xe/xe_pci_error.c
@@ -264,6 +264,8 @@ static void xe_pci_reset_prepare(struct pci_dev *pdev)
 		return;
 	}
 
+	xe_sriov_pre_flr(xe);
+
 	/*
 	 * The hardware could be in corrupted state and access unreliable, but we try to
 	 * update data structures and cleanup any pending work to avoid side effects during
diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pci_sriov.c
index b0cfa6e46d8b..85454ed6d882 100644
--- a/drivers/gpu/drm/xe/xe_pci_sriov.c
+++ b/drivers/gpu/drm/xe/xe_pci_sriov.c
@@ -307,3 +307,41 @@ struct pci_dev *xe_pci_sriov_get_vf_pdev(struct pci_dev *pdev, unsigned int vfid
 					   pdev->bus->number,
 					   pci_iov_virtfn_devfn(pdev, vfid - 1));
 }
+
+/**
+ * xe_pci_sriov_save_vfs_state() - Save PCI state of all enabled VFs.
+ * @pdev: the PF's &pci_dev
+ */
+void xe_pci_sriov_save_vfs_state(struct pci_dev *pdev)
+{
+	unsigned int num_vfs = pci_num_vf(pdev);
+	struct pci_dev *vf_pdev;
+	unsigned int n;
+
+	for (n = 1; n <= num_vfs; n++) {
+		vf_pdev = xe_pci_sriov_get_vf_pdev(pdev, n);
+		if (!vf_pdev)
+			continue;
+		pci_save_state(vf_pdev);
+		pci_dev_put(vf_pdev);
+	}
+}
+
+/**
+ * xe_pci_sriov_restore_vfs_state() - Restore PCI state of all enabled VFs.
+ * @pdev: the PF's &pci_dev
+ */
+void xe_pci_sriov_restore_vfs_state(struct pci_dev *pdev)
+{
+	unsigned int num_vfs = pci_num_vf(pdev);
+	struct pci_dev *vf_pdev;
+	unsigned int n;
+
+	for (n = 1; n <= num_vfs; n++) {
+		vf_pdev = xe_pci_sriov_get_vf_pdev(pdev, n);
+		if (!vf_pdev)
+			continue;
+		pci_restore_state(vf_pdev);
+		pci_dev_put(vf_pdev);
+	}
+}
diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.h b/drivers/gpu/drm/xe/xe_pci_sriov.h
index b9105d71dbb1..079edb0d220f 100644
--- a/drivers/gpu/drm/xe/xe_pci_sriov.h
+++ b/drivers/gpu/drm/xe/xe_pci_sriov.h
@@ -11,11 +11,21 @@ struct pci_dev;
 #ifdef CONFIG_PCI_IOV
 int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs);
 struct pci_dev *xe_pci_sriov_get_vf_pdev(struct pci_dev *pdev, unsigned int vfid);
+void xe_pci_sriov_save_vfs_state(struct pci_dev *pdev);
+void xe_pci_sriov_restore_vfs_state(struct pci_dev *pdev);
 #else
 static inline int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
 {
 	return 0;
 }
+
+static inline void xe_pci_sriov_save_vfs_state(struct pci_dev *pdev)
+{
+}
+
+static inline void xe_pci_sriov_restore_vfs_state(struct pci_dev *pdev)
+{
+}
 #endif
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_sriov.c b/drivers/gpu/drm/xe/xe_sriov.c
index 51b683abdb4a..af94f785f394 100644
--- a/drivers/gpu/drm/xe/xe_sriov.c
+++ b/drivers/gpu/drm/xe/xe_sriov.c
@@ -13,8 +13,10 @@
 #include "xe_device.h"
 #include "xe_gt_sriov_vf.h"
 #include "xe_mmio.h"
+#include "xe_pci_sriov.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf.h"
+#include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_vf.h"
 #include "xe_sriov_vf_ccs.h"
 
@@ -176,6 +178,18 @@ int xe_sriov_init_late(struct xe_device *xe)
 	return 0;
 }
 
+/**
+ * xe_sriov_pre_flr() - Perform SR-IOV specific pre-FLR actions.
+ * @xe: the &xe_device
+ *
+ * This function should be called before PCIe FLR.
+ */
+void xe_sriov_pre_flr(struct xe_device *xe)
+{
+	if (IS_SRIOV_PF(xe) && xe_sriov_pf_num_vfs(xe))
+		xe_pci_sriov_save_vfs_state(to_pci_dev(xe->drm.dev));
+}
+
 /**
  * xe_sriov_post_flr() - Perform SR-IOV specific post-FLR actions.
  * @xe: the &xe_device
@@ -191,6 +205,9 @@ int xe_sriov_post_flr(struct xe_device *xe)
 	int err;
 	u8 id;
 
+	if (IS_SRIOV_PF(xe) && xe_sriov_pf_num_vfs(xe))
+		xe_pci_sriov_restore_vfs_state(to_pci_dev(xe->drm.dev));
+
 	if (IS_SRIOV_VF(xe)) {
 		/*
 		 * Wait for GuC to accept the VF state reset. This indicates that PF
diff --git a/drivers/gpu/drm/xe/xe_sriov.h b/drivers/gpu/drm/xe/xe_sriov.h
index 444d1ad74926..609794a8cf9b 100644
--- a/drivers/gpu/drm/xe/xe_sriov.h
+++ b/drivers/gpu/drm/xe/xe_sriov.h
@@ -19,6 +19,7 @@ void xe_sriov_probe_early(struct xe_device *xe);
 void xe_sriov_print_info(struct xe_device *xe, struct drm_printer *p);
 int xe_sriov_init(struct xe_device *xe);
 int xe_sriov_init_late(struct xe_device *xe);
+void xe_sriov_pre_flr(struct xe_device *xe);
 int xe_sriov_post_flr(struct xe_device *xe);
 
 static inline enum xe_sriov_mode xe_device_sriov_mode(const struct xe_device *xe)
-- 
2.43.0

