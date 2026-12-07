Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D10B606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 05:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I6FyJlE5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 100EF10EFD6;
	Mon,  7 Dec 2026 05:32:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D6D110EFD6
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 05:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796621573; x=1828157573;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=rzVKwq6dJr+dy43R9s0yZ/BjMCLh6JyLqr86Tf/OxNw=;
 b=I6FyJlE5LtkgW3qhoDpIbnAuxITdRbQ4e3g1HkZG3SivdMVoQ7pC/w3M
 TR3AUmQrmDlsa/w2aQWR8Jy8lUbsKwWC5JuTuEfUedKKwFZVD+x/sjq32
 ftn0VxlOjnHvw+C7Buzl0r3rO3Xnbtv3+M5003OUxybN1j8TyH/siot7O
 fhAjBrOUV75kc/ZiK0UM3yjJrrfemqKn3WY3oGky3/SiAxKFwAJXLUA1G
 dP3myKAag9UOSL1XCc1xAn+UPnkQ74kpeTzuQmpoinKPwbimh3fdQWgzK
 Qhlc2xGnEqJYaNGsoaILzgM6XN7W590SamSAdzj8wEu/0TsJKqhnLkui7 g==;
X-CSE-ConnectionGUID: bYFXOmQyQImuFzUbgDI3UA==
X-CSE-MsgGUID: 3ApcNB8PS4iR+H3TilhZ0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5533046"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5533046"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 21:32:52 -0800
X-CSE-ConnectionGUID: qL1Ldev8THaorVJQykoHkw==
X-CSE-MsgGUID: 9d1JuVDdQaKLioc5cileJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14943570"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 21:32:48 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: linux-pci@vger.kernel.org, helgaas@kernel.org, lukas@wunner.de,
 dave.jiang@intel.com
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, mattc@purestorage.com,
 sathyanarayanan.kuppuswamy@linux.intel.com, yurypm@arista.com,
 terry.bowman@amd.com, intel-xe@lists.freedesktop.org, raag.jadav@intel.com,
 badal.nilawar@intel.com, soham.purkait@intel.com
Subject: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
Date: Mon,  7 Dec 2026 11:02:37 +0530
Message-ID: <20261207053236.250114-2-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
driver could check whether the operating system owns AER.

After the rework in [1], the helper is a trivial wrapper around the
native_aer flag of the host bridge. There is now a use case outside of
CXL: Xe driver needs to check whether the OS owns AER before programming
the AER registers of a device directly [2].  Requiring such drivers to
import the CXL symbol namespace for a generic PCI check is not
appropriate.

As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
static inline bool function so that any driver can use it without a
namespaced export.

[1] https://lore.kernel.org/r/6a21637111397810d75679d1ca597766f3bf5605.1790531238.git.lukas@wunner.de/
[2] https://lore.kernel.org/intel-xe/20261203174452.1398280-5-soham.purkait@intel.com/

Suggested-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/pci/pcie/aer.c |  8 --------
 include/linux/aer.h    | 10 ++++++++--
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..28c2abc024e9 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -259,14 +259,6 @@ void pcie_ecrc_get_policy(char *str)
 }
 #endif	/* CONFIG_PCIE_ECRC */
 
-int pcie_aer_is_native(struct pci_dev *dev)
-{
-	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
-
-	return host->native_aer;
-}
-EXPORT_SYMBOL_NS_GPL(pcie_aer_is_native, "CXL");
-
 static int pci_enable_pcie_error_reporting(struct pci_dev *dev)
 {
 	int rc;
diff --git a/include/linux/aer.h b/include/linux/aer.h
index 043ee76b6f53..ae9c57706026 100644
--- a/include/linux/aer.h
+++ b/include/linux/aer.h
@@ -9,6 +9,7 @@
 #define _AER_H_
 
 #include <linux/errno.h>
+#include <linux/pci.h>
 #include <linux/types.h>
 
 #define AER_NONFATAL			0
@@ -62,14 +63,19 @@ struct aer_capability_regs {
 
 #if defined(CONFIG_PCIEAER)
 int pci_aer_clear_nonfatal_status(struct pci_dev *dev);
-int pcie_aer_is_native(struct pci_dev *dev);
+static inline bool pcie_aer_is_native(struct pci_dev *dev)
+{
+	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+
+	return host->native_aer;
+}
 void pci_aer_unmask_internal_errors(struct pci_dev *dev);
 #else
 static inline int pci_aer_clear_nonfatal_status(struct pci_dev *dev)
 {
 	return -EINVAL;
 }
-static inline int pcie_aer_is_native(struct pci_dev *dev) { return 0; }
+static inline bool pcie_aer_is_native(struct pci_dev *dev) { return false; }
 static inline void pci_aer_unmask_internal_errors(struct pci_dev *dev) { }
 #endif
 
-- 
2.47.1

