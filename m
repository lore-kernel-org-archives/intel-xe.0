Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA7A606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fTcVNF6S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3333C112120;
	Wed,  2 Dec 2026 11:27:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58E1910E2BC
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796210873; x=1827746873;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Tmw5Zsv9SCfhpizTmClWVE+vuX+R3v+USVZfFwaKvZQ=;
 b=fTcVNF6SwXY1M3Of9UuWFEjPjoYIbhl3j9TL0Tibn5E5jIoze1VeeHOt
 RDCGx13KSg2EYxLpQYaD7jZZ3Q3XNKK0JYtjLq3HvWCrG9rVFEe/oeJNl
 bplanlI8ZcX1TiRJwP1UZJGZD4lMqI0wep2/4sQBFYALQkipLru2AcHtz
 SSVq8dZ8/iKU6OHKKgvzaQfDlSBMXhAZKXTvQ0q9awA7y1SmuQ1MxckkW
 LsVx6BdshbbCGhxuesBZapHIkyENlLb7xszq24NzZt6q9TrXQLYsp8g22
 f/3M0Rxkr1zgwehSaX1LiYj2X59hrHSuLeWWyAbPTn4lpy0vGQcacYhxi A==;
X-CSE-ConnectionGUID: xVChfpLTRSmaG8N35nOiUg==
X-CSE-MsgGUID: o6kWTh9QQdCSScxc9Ixe1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5201741"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5201741"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:27:52 -0800
X-CSE-ConnectionGUID: G0YbEEK8RgSATCtHQKw0iA==
X-CSE-MsgGUID: tkct/mFsQHuRwFH38wZc9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13885082"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:18:36 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com, raag.jadav@intel.com,
 riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 aravind.iddamsetty@intel.com, heikki.krogerus@linux.intel.com,
 himal.prasad.ghimiray@intel.com
Subject: [PATCH v3 4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
Date: Wed,  2 Dec 2026 16:48:25 +0530
Message-ID: <20261202111820.1404257-11-badal.nilawar@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202111820.1404257-7-badal.nilawar@intel.com>
References: <20261202111820.1404257-7-badal.nilawar@intel.com>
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

AMC raises an SMBus alert before a power-removal or power-cycle
operation. The xe driver uses the alert reason to select a recovery
method.

Expose the reason in a read-only sysfs attribute so userspace can
identify the appropriate recovery action.

Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>
Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
v1:
  - Clear i2c->amc after freeing it to avoid leaving a dangling pointer (Sashiko)
v2:
  - Correct the documented sysfs attribute name (Sashiko)
  - Ensure the alert reason is visible before publishing the
    alert-seen state (Sashiko)
---
 .../ABI/testing/sysfs-driver-intel-xe-amc     | 24 +++++++
 drivers/gpu/drm/xe/xe_amc.c                   | 67 ++++++++++++++++++-
 2 files changed, 89 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-intel-xe-amc

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-amc b/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
new file mode 100644
index 000000000000..385b6519a1ca
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
@@ -0,0 +1,24 @@
+What:		/sys/bus/pci/drivers/xe/.../amc_alert_reason
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:
+		This file exposes the reason for the most recent Add-In
+		Management Controller (AMC) alert on supported Intel Xe platforms.
+
+		An AMC alert is delivered via an SMBus interrupt. The device may
+		be wedged; the required recovery method depends on the alert.
+		The attribute is read-only and available to all users.
+
+		Read returns a single line containing one of the following
+		alert reasons:
+
+			"none"
+				No AMC alert has been received
+			"unknown"
+				AMC alert received but with unknown reason
+			"Firmware Download"
+			"Thermal Trip"
+			"OOB Request"
+			"OOB Reset"
+			"Catastrophic"
diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
index 15c269d37d3f..db6bc1215f89 100644
--- a/drivers/gpu/drm/xe/xe_amc.c
+++ b/drivers/gpu/drm/xe/xe_amc.c
@@ -50,6 +50,7 @@ enum xe_amc_alert {
 };
 
 static const char * const amc_alert[] = {
+	[AMC_ALERT_UNKNOWN]		= "unknown",
 	[AMC_ALERT_FW_DOWNLOAD]		= "Firmware Download",
 	[AMC_ALERT_THERMAL_TRIP]	= "Thermal Trip",
 	[AMC_ALERT_OOB_REQUEST]		= "OOB Request",
@@ -60,6 +61,8 @@ static const char * const amc_alert[] = {
 struct xe_amc {
 	struct xe_i2c *i2c;
 	struct work_struct work;
+	enum xe_amc_alert alert_reason;
+	bool alert_seen;
 };
 
 struct amc_header {
@@ -108,6 +111,51 @@ static const struct amc_request amc_get_alert_reason = {
 	},
 };
 
+/**
+ * DOC: AMC Alert Reason
+ *
+ * Expose the most recent AMC alert reason through device sysfs.
+ *
+ * See Documentation/ABI/testing/sysfs-driver-intel-xe-amc for the ABI
+ * specification.
+ */
+
+static enum xe_amc_alert amc_alert_reason(struct xe_amc *amc)
+{
+	return READ_ONCE(amc->alert_reason);
+}
+
+static ssize_t amc_alert_reason_show(struct device *dev,
+				     struct device_attribute *attr, char *buf)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	struct xe_amc *amc = xe->i2c->amc;
+	enum xe_amc_alert alert_reason;
+
+	/* Pairs with smp_store_release() to make alert_reason visible. */
+	if (!smp_load_acquire(&amc->alert_seen))
+		return sysfs_emit(buf, "none\n");
+
+	alert_reason = amc_alert_reason(amc);
+
+	return sysfs_emit(buf, "%s\n", amc_alert[alert_reason]);
+}
+static DEVICE_ATTR_RO(amc_alert_reason);
+
+static void amc_remove_alert_sysfs(struct xe_i2c *i2c)
+{
+	struct device *dev = i2c->drm_dev;
+
+	device_remove_file(dev, &dev_attr_amc_alert_reason);
+}
+
+static int amc_create_alert_sysfs(struct xe_i2c *i2c)
+{
+	struct device *dev = i2c->drm_dev;
+
+	return device_create_file(dev, &dev_attr_amc_alert_reason);
+}
+
 static void xe_amc_work(struct work_struct *work)
 {
 	const struct amc_request *request = &amc_get_alert_reason;
@@ -162,6 +210,11 @@ static void xe_amc_work(struct work_struct *work)
 out_reassert_interrupt:
 	xe_mmio_rmw32(amc->i2c->mmio, I2C_CONFIG_CMD, PCI_COMMAND_INTX_DISABLE, 0);
 
+	WRITE_ONCE(amc->alert_reason, alert_reason < ARRAY_SIZE(amc_alert) ?
+		   alert_reason : AMC_ALERT_UNKNOWN);
+	/* Publish alert_reason to readers using smp_load_acquire(). */
+	smp_store_release(&amc->alert_seen, true);
+
 	switch (alert_reason) {
 	case AMC_ALERT_FW_DOWNLOAD:
 	case AMC_ALERT_OOB_RESET:
@@ -175,11 +228,12 @@ static void xe_amc_work(struct work_struct *work)
 		recovery = DRM_WEDGE_RECOVERY_COLD_RESET;
 		break;
 	default:
-		alert_str = "unknown";
+		alert_str = amc_alert[AMC_ALERT_UNKNOWN];
 		break;
 	}
 
 	drm_warn(&xe->drm, "AMC Alert: %s (%u)\n", alert_str, alert_reason);
+
 	if (recovery)
 		xe_wedge_declare(xe, recovery);
 
@@ -194,6 +248,7 @@ void xe_amc_handle_alert(struct xe_i2c *i2c)
 int xe_amc_init(struct xe_i2c *i2c)
 {
 	struct xe_amc *amc;
+	int ret;
 
 	amc = kzalloc_obj(*amc);
 	if (!amc)
@@ -203,13 +258,21 @@ int xe_amc_init(struct xe_i2c *i2c)
 	i2c->amc = amc;
 	amc->i2c = i2c;
 
-	return 0;
+	ret = amc_create_alert_sysfs(i2c);
+	if (ret) {
+		kfree(i2c->amc);
+		i2c->amc = NULL;
+	}
+
+	return ret;
 }
 
 void xe_amc_exit(struct xe_i2c *i2c)
 {
 	if (i2c->amc) {
+		amc_remove_alert_sysfs(i2c);
 		cancel_work_sync(&i2c->amc->work);
 		kfree(i2c->amc);
+		i2c->amc = NULL;
 	}
 }
-- 
2.56.0

