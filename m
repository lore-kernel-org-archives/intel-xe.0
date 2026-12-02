Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF8E606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 12:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l86HeC8W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA5731121AE;
	Wed,  2 Dec 2026 12:55:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F2FC1121AE
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 12:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216114; x=1827752114;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KyO9K105cH+As4zabvgkpePUcpdJB0O2JlBd3nU4M6k=;
 b=l86HeC8WcFDtk03I9baIj8cCyNAs5e7gne0o2NTmuD1UwtdRgMPlYgwq
 JjO5pMdLYDu7kVoI/12OboL/F6/eaEomaPCq5pBSk3oTdgKfb2BYwNE6H
 3ZJ9Lot/YYNTdNSMpHK7mXpxjmXi3xGnKyZOjP4EfcV/tsQU607OiWjuq
 r+Or+TwA8OlmzCwV6GDRmmqLFndHuhncP2DLutmePdSOOsnnhr6WOaIl9
 u6qr0y+lU81CwvkAVYQAqcx0U0HNv5Bv41BgBEfPZsAh8GHlvfr0jM9uK
 N/cM7yfa54IwoSPoql+EqYPsdouOWecHuP9sPckiD2nFs5J+abWP1EBLq w==;
X-CSE-ConnectionGUID: kj2ChPjGQQee09wEayMX7w==
X-CSE-MsgGUID: mN+7N6EtTviMWaT1tyRwSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5141327"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5141327"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:55:13 -0800
X-CSE-ConnectionGUID: ImRMdwGUSBOrXL9QjN8jNA==
X-CSE-MsgGUID: EWRaaT1lReixCQ8eu4Ifpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13334232"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:55:11 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, riana.tauro@intel.com, sk.anirban@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 ravi.kishore.koppuravuri@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v7 07/10] drm/xe: Expose tjmax_fan_control_enable device sysfs
Date: Wed,  2 Dec 2026 18:26:34 +0530
Message-Id: <20261202125637.1581881-8-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202125637.1581881-1-karthik.poosa@intel.com>
References: <20261202125637.1581881-1-karthik.poosa@intel.com>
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

Add a device attribute to read and configure firmware TjMax fan control,
which forces maximum fan PWM as SoC temperature approaches TjMax or
GDDR/VR temperature approaches its thermal maximum.

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 .../ABI/testing/sysfs-driver-intel-xe-gpu     | 20 ++++++
 drivers/gpu/drm/xe/xe_device_sysfs.c          | 62 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_pcode_api.h             |  3 +
 3 files changed, 85 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
index b563b7e8a9d9..85091d44df9b 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
@@ -21,6 +21,26 @@ Description:
 		This sysfs file is present only on Crescent Island devices.
 		It is readable by all users.
 
+What:		/sys/bus/pci/drivers/xe/.../tjmax_fan_control_enable
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:
+		RW. Firmware TjMax fan control.
+
+		Write 1 to enable or 0 to disable firmware TjMax fan control,
+		which forces maximum fan PWM as SoC temperature approaches
+		TjMax or GDDR/VR temperature approaches its thermal maximum.
+		Reads return 1 if enabled and 0 otherwise.
+
+		This mode is applied by firmware on top of the hwmon
+		pwm[1-3]_enable selection; hwmon pwm[1-3] and
+		pwm[1-3]_enable do not reflect the override.
+
+		This sysfs file is present only on devices with fan control
+		support, except SR-IOV VFs. Accesses fail with the firmware
+		error if the command is not supported.
+
 What:		/sys/bus/pci/drivers/xe/.../tile<N>/memory/max_freq
 Date:		October 2026
 KernelVersion:	7.5
diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
index 9b734aeefd33..87ee91f51977 100644
--- a/drivers/gpu/drm/xe/xe_device_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
@@ -35,6 +35,11 @@
  * lb_voltage_regulator_version - Voltage regulator version provisioned by late
  * binding. Exposed only if supported by the device.
  *
+ * tjmax_fan_control_enable - Report/change firmware TjMax fan control, which
+ * forces maximum fan PWM as SoC temperature approaches TjMax or GDDR/VR
+ * temperature approaches its thermal maximum. Exposed on devices with fan
+ * control support, except SR-IOV VFs.
+ *
  * shrinker_non_purgeable_seeks - Report/change the cost, relative to
  * purgeable buffer objects, of recreating non-purgeable buffer objects
  * reclaimed by the shrinker. Higher values reduce reclaim pressure on
@@ -209,6 +214,57 @@ static const struct attribute_group late_bind_attr_group = {
 	.is_visible = late_bind_attr_is_visible,
 };
 
+static ssize_t
+tjmax_fan_control_enable_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	u32 val = 0;
+	int ret;
+
+	guard(xe_pm_runtime)(xe);
+	ret = xe_pcode_read(xe_device_get_root_tile(xe),
+			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
+			    &val, NULL);
+	drm_dbg(&xe->drm, "pcode READ_TJMAX_FAN_CONTROL_MODE: val %#x, ret %d\n",
+		ret ? 0 : val, ret);
+
+	return ret ?: sysfs_emit(buf, "%u\n", !!(val & TJMAX_FAN_CONTROL_ENABLE));
+}
+
+static ssize_t
+tjmax_fan_control_enable_store(struct device *dev, struct device_attribute *attr,
+			       const char *buf, size_t count)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	u32 val;
+	int ret;
+
+	ret = kstrtou32(buf, 0, &val);
+	if (ret)
+		return ret;
+	if (val > 1)
+		return -EINVAL;
+
+	guard(xe_pm_runtime)(xe);
+	ret = xe_pcode_write(xe_device_get_root_tile(xe),
+			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
+			     val);
+	drm_dbg(&xe->drm, "pcode WRITE_TJMAX_FAN_CONTROL_MODE: val %u, ret %d\n", val, ret);
+
+	return ret ?: count;
+}
+static DEVICE_ATTR_RW(tjmax_fan_control_enable);
+
+static struct attribute *fan_control_attrs[] = {
+	&dev_attr_tjmax_fan_control_enable.attr,
+	NULL
+};
+
+/* Not probed: the command may only be supported after fan-control late binding. */
+static const struct attribute_group fan_control_attr_group = {
+	.attrs = fan_control_attrs,
+};
+
 /**
  * DOC: PCIe Gen5 Limitations
  *
@@ -463,5 +519,11 @@ int xe_device_sysfs_init(struct xe_device *xe)
 			return ret;
 	}
 
+	if (xe->info.has_fan_control && !IS_SRIOV_VF(xe)) {
+		ret = devm_device_add_group(dev, &fan_control_attr_group);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
index bf321ed19251..a217256f9e9d 100644
--- a/drivers/gpu/drm/xe/xe_pcode_api.h
+++ b/drivers/gpu/drm/xe/xe_pcode_api.h
@@ -95,6 +95,9 @@
 #define     FSC_READ_FAN_TABLE			0x7
 #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
 #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
+#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
+#define     FSC_READ_TJMAX_FAN_CONTROL_MODE	0x9
+#define       TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
 
 #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
 /* PCODE_SCRATCH0 */
-- 
2.34.1

