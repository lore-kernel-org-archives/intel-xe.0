Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4B9606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 18:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aXtPJMw3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E622910F33E;
	Mon, 30 Nov 2026 18:27:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 830DF10F33E
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 18:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796063272; x=1827599272;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=rJ/VjXQeXus7OK7TRjX06JC56V6WVPDYOTWbzeN6JT0=;
 b=aXtPJMw3l2u2BVjA/dt7Ws0ACcRsrwy051G7YC3/mXaLp9ssIYeEKXG0
 1MVP8sIh+76Vj4DCyzAfWKtjBfm10YLN5LUi9pPLVyfkC5A228WHJb7gc
 pi1/BxKAa6a4IBNB0sKD3Fp/RmZIGmcbZVciqB4Zt8YIlcMDJkucGVM+L
 zh6Iwe57uEP+BWaH78JSE6gVupAvjLgT+0/BdpXb+6xVg+kBN5Sh327h4
 vl9yTVB0GJQ53duQSy1kNYJav2F7o/8Usi+Uw/6zlsg1FsfmJwUJ118SF
 MtTcV18UO7AKQXSPdexydFYl+dpOzjjh6MY1f/SCIQJaz409dp02yUKap w==;
X-CSE-ConnectionGUID: cRDK9ZZkRi+hYBYYRQix7Q==
X-CSE-MsgGUID: x8jNP4fITqaf08Ph0HKkwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4814283"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4814283"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:27:51 -0800
X-CSE-ConnectionGUID: Mn7PdLuqQQChrDS61upGtg==
X-CSE-MsgGUID: tBbKZqXqQNCWkKsV6EJuVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13382929"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO
 vgovind2-mobl4.intel.com) ([10.245.244.142])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:27:50 -0800
From: Vinod Govindapillai <vinod.govindapillai@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinod.govindapillai@intel.com,
	jouni.hogander@intel.com
Subject: [PATCH] drm/xe/pm: update pme flag on GT C6 state poll failure on
 runtime suspend
Date: Mon, 30 Nov 2026 20:27:35 +0200
Message-ID: <20261130182735.208922-1-vinod.govindapillai@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo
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

During the runtime suspend, if the GT C6 state is not reached before D3
transition, the device is resumed without suspending. But the PME flag
is not updated in such a failure case. Fix it.

Fixes: 320662381ca2 ("drm/xe: Poll GT for C6 before D3")
Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
---
 drivers/gpu/drm/xe/xe_pci.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index ac04a45ab13e..a741eed070f3 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -1427,6 +1427,21 @@ static int xe_pci_resume(struct device *dev)
 	return 0;
 }
 
+static void xe_pci_runtime_disable_pme(struct device *dev, bool pme_enabled)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct xe_device *xe = pdev_to_xe_device(pdev);
+	unsigned int flags;
+
+	if (pme_enabled) {
+		flags = memalloc_noreclaim_save();
+		pci_enable_wake(pdev, PCI_D3hot, false);
+		memalloc_noreclaim_restore(flags);
+	}
+
+	xe_pm_update_pme_enabled(xe, false);
+}
+
 static int xe_pci_runtime_suspend(struct device *dev)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -1454,20 +1469,14 @@ static int xe_pci_runtime_suspend(struct device *dev)
 
 	err = xe_pm_runtime_suspend(xe);
 	if (err) {
-		if (pme_enabled) {
-			flags = memalloc_noreclaim_save();
-			pci_enable_wake(pdev, PCI_D3hot, false);
-			memalloc_noreclaim_restore(flags);
-
-			xe_pm_update_pme_enabled(xe, false);
-		}
-
+		xe_pci_runtime_disable_pme(dev, pme_enabled);
 		return err;
 	}
 
 	err = xe_pm_wait_all_c6(xe);
 	if (err) {
 		drm_dbg(&xe->drm, "Resuming - GT C6 check failed!");
+		xe_pci_runtime_disable_pme(dev, pme_enabled);
 		ret = xe_pm_runtime_resume(xe);
 		if (ret) {
 			drm_err(&xe->drm, "Resume failed after suspend was canceled");
-- 
2.43.0

