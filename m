Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1484A606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 18:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d0Y4/gLN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2BDB10F39D;
	Mon, 30 Nov 2026 18:49:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F04610E229
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 18:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796064573; x=1827600573;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=49/0Yk//j9M5WPGwTPhocPuDgTPrJPxbX1UNTFCwK1Y=;
 b=d0Y4/gLNY9usHTYEHDFRwlBV0lsITsjAEQT3ZbttbrrszdqGTrjQTPYn
 wbNQ90eALhn1ayT0RtN6e5ZMoM4TiRnJerPYPFfkI8VjY2yCKvLmYGUKm
 9IEPSnifBSB9Uo4lsdxRqaXMhGlbYXvp40ugbybaWsBjT0UDzdm9OGIgC
 TAmUWfIZjx+SpOGQCxfXjXRsMBoLVFWe6PUcOGlBX7Q2AT5WOwFTqkEmR
 GyIkGv/MkqOzBtCO0fdWSuTU9YmyDEyY9HG9vMmeUcX0eTGN8l0WmTNZr
 5phGDdBD+6iXqdvCuelyWKVUs4zA99QF7Zoi/334QgG6SUvfRIQ5jzfom Q==;
X-CSE-ConnectionGUID: tn751oERTTOk2qornNsBmA==
X-CSE-MsgGUID: FjicjoGWS9CF4mfZ5w0Uxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4814760"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4814760"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:49:33 -0800
X-CSE-ConnectionGUID: Z/eUzRjHTeCYWUUQ7p9jdg==
X-CSE-MsgGUID: PW++bXiNREynpyqrSpbOgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13330422"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:49:31 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, riana.tauro@intel.com, sk.anirban@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 ravi.kishore.koppuravuri@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v6 09/10] drm/xe: Expose tjmax_fan_control_enable device sysfs
Date: Tue,  1 Dec 2026 00:20:49 +0530
Message-Id: <20261130185050.36979-10-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130185050.36979-1-karthik.poosa@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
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

v2:
 - Use one wording for TjMax fan control in the commit message, ABI and
   DOC comment. (Soham)
 - Report only the enable bit. (Soham)
 - Do not expose the attribute on SR-IOV VFs, where pcode access is
   skipped. (sashiko)
 - Drop the probe-time read used for visibility; the command may only
   be supported after fan-control late binding. This also removes the
   uninitialized value passed to xe_pcode_read(). (sashiko)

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

