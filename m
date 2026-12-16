Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23090606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CnPR0Dwe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D82EA10E1A4;
	Wed, 16 Dec 2026 06:46:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DCD410E34D
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797403612; x=1828939612;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=JBZO8kBTbg8DZFtYVUu6dGlA/D0TIZp5f9mj6GPVwA8=;
 b=CnPR0DwefF+Z5EVfh1PlR67KZ2ecrt6H7delRT248aBuucfE1U7bG7xM
 47xchGlmBNDNHh+7LXJa6H45MosFr9V5KWmaeUUIbAWg2WDiXhNPui2KR
 J5b2zsLRRLjBMg58ufxaPuODUZXA+50DES9xTU6CndbjEKZcFcOmcNrnp
 YlXfmN6eCC5VVu/mHXypcZ9WLcAZmjQs3+xDxrfWquqTtnOT1tFqPYG5i
 Ywdop6uweLUmYRMcVSrBXT1smPfZvZDye4UrN7zLwRyZT1WcBWcdhEVsY
 XYhUAZh3BxTtbfLTK7u9iHTCI/2EMX99ykjdo8NC4M8nJ/IC25mS0Zs6P w==;
X-CSE-ConnectionGUID: O8wjq10gT4ukYv+kV3AFGA==
X-CSE-MsgGUID: SAOzdnrsSIaH7EZjIpQIUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6449570"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6449570"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:45:38 -0800
X-CSE-ConnectionGUID: ybVA86nfSzCmeAIrBa1BzQ==
X-CSE-MsgGUID: wpPlnkHoTy6q8qF5gGArtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17162906"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:45:35 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, rodrigo.vivi@intel.com,
 soham.purkait@intel.com, helgaas@kernel.org, lukas@wunner.de
Subject: [PATCH v2] drm/xe/ras: Use firmware RAS config to downgrade USP AER
 uncorrectable internal error
Date: Wed, 16 Dec 2026 12:14:53 +0530
Message-ID: <20261216064452.2313944-2-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the firmware RAS configuration command, which gets or sets
firmware owned RAS settings. Use it to request the firmware to downgrade
the USP AER uncorrectable internal error severity to non-fatal and unmask
the error, instead of writing the USP AER registers from the driver.
This also works when the OS does not have native control of AER

Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c                   | 91 ++++++++++++-------
 drivers/gpu/drm/xe/xe_ras_types.h             | 58 ++++++++++++
 drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  2 +
 3 files changed, 120 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 4c0ac21a114a..a3936fecc375 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -506,49 +506,78 @@ static void get_offline_list(struct xe_device *xe)
 			      &response, sizeof(response), &response.common, false);
 }
 
+static inline const char *action_to_str(enum xe_ras_config_action action)
+{
+	return action == XE_RAS_CONFIG_ACTION_GET ? "get" : "set";
+}
+
+static int ras_config(struct xe_device *xe, enum xe_ras_config config,
+		      enum xe_ras_config_action action)
+{
+	struct xe_sysctrl_mailbox_command command = {0};
+	struct xe_ras_config_response response = {0};
+	struct xe_ras_config_request request = {0};
+	size_t len;
+	int ret;
+
+	request.config = config;
+	request.action = action;
+
+	xe_sysctrl_create_command(&command, XE_SYSCTRL_GROUP_GFSP, XE_SYSCTRL_CMD_RAS_CONFIG,
+				  &request, sizeof(request), &response, sizeof(response));
+
+	guard(xe_pm_runtime)(xe);
+	ret = xe_sysctrl_send_command(&xe->sc, &command, &len);
+	if (ret) {
+		xe_err(xe, "sysctrl: failed to %s config %u: %d\n", action_to_str(action), config,
+		       ret);
+		return ret;
+	}
+
+	if (len != sizeof(response)) {
+		xe_err(xe, "sysctrl: unexpected %s config response length %zu (expected %zu)\n",
+		       action_to_str(action), len, sizeof(response));
+		return -EIO;
+	}
+
+	ret = ras_status_to_errno(response.status);
+	if (ret) {
+		xe_err(xe, "sysctrl: %s config command failed with status %#x\n",
+		       action_to_str(action), response.status);
+		return ret;
+	}
+
+	if (response.size)
+		xe_dbg(xe, "[RAS]: %s config %u, data (%u bytes): %*ph\n",
+		       action_to_str(response.action), response.config, response.size,
+		       (int)min_t(size_t, response.size, sizeof(response.data)), response.data);
+
+	return 0;
+}
+
 static void ras_usp_aer_init(struct xe_device *xe)
 {
 	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
+	enum xe_ras_config config;
 	struct pci_dev *usp;
-	u16 aer_cap;
-	u32 status;
+	int ret;
 
 	usp = xe_pci_get_usp_dev(pdev);
 	if (!usp)
 		return;
 
-	aer_cap = pci_find_ext_capability(usp, PCI_EXT_CAP_ID_ERR);
-	if (!aer_cap) {
-		dev_warn(&usp->dev, "AER capability unavailable\n");
-		return;
-	}
-
-	/*
-	 * Clear any stale Uncorrectable Internal Error Status event in Uncorrectable Error
-	 * Status Register.
-	 */
-	pci_read_config_dword(usp, aer_cap + PCI_ERR_UNCOR_STATUS, &status);
-	if (status & PCI_ERR_UNC_INTN)
-		pci_write_config_dword(usp, aer_cap + PCI_ERR_UNCOR_STATUS, PCI_ERR_UNC_INTN);
+	config = XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL;
 
-	/*
-	 * All errors are steered to USP which is a PCIe AER Compliant device.
-	 * Downgrade all the errors to non-fatal to prevent PCIe bus driver
-	 * from triggering a Secondary Bus Reset (SBR). This allows error
-	 * detection, containment and recovery in the driver.
-	 *
-	 * The Uncorrectable Error Severity Register has the 'Uncorrectable
-	 * Internal Error Severity' set to fatal by default. Set this to
-	 * non-fatal and unmask the error.
-	 */
-
-	/* Downgrade Uncorrectable Internal Error to non-fatal */
-	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_SEVER, PCI_ERR_UNC_INTN, 0);
+	/* Downgrade and unmask AER uncorrectable internal non-fatal errors of USP */
+	ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_SET);
+	if (ret)
+		return;
 
-	/* Unmask Uncorrectable Internal Error */
-	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_MASK, PCI_ERR_UNC_INTN, 0);
+	/* Read the configuration */
+	ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_GET);
+	if (ret)
+		return;
 
-	pci_save_state(usp);
 	dev_dbg(&usp->dev, "Uncorrectable Internal Errors downgraded and unmasked\n");
 }
 
diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
index 6bfce23f0288..efdd2c657e9f 100644
--- a/drivers/gpu/drm/xe/xe_ras_types.h
+++ b/drivers/gpu/drm/xe/xe_ras_types.h
@@ -62,6 +62,30 @@ enum xe_ras_recovery_action {
 	XE_RAS_RECOVERY_ACTION_MAX
 };
 
+/**
+ * enum xe_ras_config_action - Action requested for a config
+ *
+ * @XE_RAS_CONFIG_ACTION_GET: Get the current state of the config
+ * @XE_RAS_CONFIG_ACTION_SET: Set the config
+ * @XE_RAS_CONFIG_ACTION_MAX: Max action value
+ */
+enum xe_ras_config_action {
+	XE_RAS_CONFIG_ACTION_GET = 0,
+	XE_RAS_CONFIG_ACTION_SET,
+	XE_RAS_CONFIG_ACTION_MAX
+};
+
+/**
+ * enum xe_ras_config - RAS configuration options
+ *
+ * @XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL: Downgrade USP AER Uncorrectable Internal Error
+ * @XE_RAS_CONFIG_MAX: Max config value
+ */
+enum xe_ras_config {
+	XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL = 0x01,
+	XE_RAS_CONFIG_MAX
+};
+
 /**
  * struct xe_ras_error_common - Error fields that are common across all products
  */
@@ -528,6 +552,40 @@ struct xe_ras_set_health_response {
 	u32 reserved1[2];
 } __packed;
 
+/**
+ * struct xe_ras_config_request - Request structure for RAS configuration
+ */
+struct xe_ras_config_request {
+	/** @config: Config id, see &enum xe_ras_config */
+	u16 config;
+	/** @action: Action to perform, see &enum xe_ras_config_action */
+	u8 action;
+	/** @reserved: Reserved for future use */
+	u8 reserved;
+	/** @size: Bytes valid in the payload */
+	u32 size;
+	/** @data: Payload */
+	u32 data[16];
+} __packed;
+
+/**
+ * struct xe_ras_config_response - Response structure for RAS configuration
+ */
+struct xe_ras_config_response {
+	/** @status: Status of config operation */
+	u32 status;
+	/** @config: Config id from request, see &enum xe_ras_config */
+	u16 config;
+	/** @action: Action that was performed, see &enum xe_ras_config_action */
+	u8 action;
+	/** @reserved: Reserved for future use */
+	u8 reserved;
+	/** @size: Bytes valid in the payload */
+	u32 size;
+	/** @data: Payload */
+	u32 data[16];
+} __packed;
+
 /* Device structures */
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
index 50b1d9abaf1f..cf75c21fffa1 100644
--- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
+++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
@@ -38,6 +38,7 @@ enum xe_sysctrl_group {
  * @XE_SYSCTRL_CMD_GET_HEALTH: Retrieve gpu health
  * @XE_SYSCTRL_CMD_SET_HEALTH: Set gpu health
  * @XE_SYSCTRL_CMD_GET_INFO_QUEUE: Retrieve a chunk of info queue data
+ * @XE_SYSCTRL_CMD_RAS_CONFIG: Get or set FW RAS configuration
  */
 enum xe_sysctrl_gfsp_cmd {
 	XE_SYSCTRL_CMD_GET_SOC_ERROR		= 0x01,
@@ -52,6 +53,7 @@ enum xe_sysctrl_gfsp_cmd {
 	XE_SYSCTRL_CMD_GET_HEALTH		= 0x0B,
 	XE_SYSCTRL_CMD_SET_HEALTH		= 0x0C,
 	XE_SYSCTRL_CMD_GET_INFO_QUEUE		= 0x0D,
+	XE_SYSCTRL_CMD_RAS_CONFIG		= 0x0E,
 };
 
 /**
-- 
2.47.1

