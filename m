Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CD3606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nSN31xxS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B9781128DF;
	Wed, 16 Dec 2026 13:35:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 758B110E19E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428093; x=1828964093;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=bpG/jtj5QW21MOYSe3utOMsrUf7PcDOxsNj27Rw9izk=;
 b=nSN31xxSLgTX42bjnN0voepH50RQh+OvJPPF7ZKjD9Ppzqo8MKGZF+uJ
 Rz0jWrQPSVQQMdp+yVPAagKIRxJd0PA3zYu8Zh8IAVKNH/oWI9FrzuKnz
 qiREemMAWZbWvYZ+D93C3e1yI5anTH0YfNub7LYLKRgS0QA1hk60drxcJ
 bCw5f7heBQG7a+Spmof4jK5cOnncL66d+uZZRWFNcCDdaxs0QSQQ2cLAl
 HhNXYmffMbidiApkS6mf3b9dk9dJXY/aHpZCuQgCrbJk8kXfRtrpjuXfy
 KJ0VTKxDGJwjHukWNnWkYT5NNhBHNi0g2ADaI0v5oUpA05Tc8n4YUw727 g==;
X-CSE-ConnectionGUID: nE2ylJN9SeqDRptFfiCRcg==
X-CSE-MsgGUID: kWXuRGbUQfGrzWrVV9W/Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418752"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418752"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:53 -0800
X-CSE-ConnectionGUID: mYKuqgruS/S8fI/U0RVyKA==
X-CSE-MsgGUID: qs0rGWgpQ52anZtw9X5Kkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069378"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:51 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 09/15] drm/xe/pf: Add sysfs controls for VF debug error capture
Date: Wed, 16 Dec 2026 19:04:36 +0530
Message-ID: <20261216133426.526063-26-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Allow PF administrators to enable or disable debug error state capture
for individual VFs or all VFs through sriov_admin sysfs.

The VF debug error state capture can be configured with
echo <0/1> | sudo tee
/sys/class/drm/<card>/device/sriov_admin/<vf>/profile/error_capture

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

---
V1 -> V2:
- New commit (Daniele).
---
 .../ABI/testing/sysfs-driver-intel-xe-sriov   | 23 +++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 48 ++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  3 +
 .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  5 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 92 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  6 ++
 drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        |  6 ++
 7 files changed, 183 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
index db23f00d4949..b81979e64852 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
@@ -187,6 +187,29 @@ Description:
 		are not rolled back. Releasing the VF configuration disables
 		log access.
 
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_error_capture
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_error_capture
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:
+		These attributes control whether a VF can access its own GuC debug
+		state capture. They are available when all GTs run GuC 70.85.0 or
+		later. Capture is enabled by default. Changing capture does not change
+		GuC log access.
+
+		profile/vf_debug_error_capture: (RW) bool
+			Enable or disable capture for this VF. Reads return 0 or 1,
+			or fail with -EUCLEAN if the GTs disagree. This attribute is
+			not available for the PF.
+
+		.bulk_profile/vf_debug_error_capture: (WO) bool
+			Enable or disable capture for all VFs.
+
+		If a write fails, changes already applied to other GTs or VFs
+                are not rolled back. Releasing the VF configuration disables
+                log access.
+
 
 What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
 Date:		October 2025
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 7b32cd01430d..b4ac5b145465 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -2927,6 +2927,54 @@ bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int v
 	return pf_pick_vf_config(gt, vfid)->debug_log;
 }
 
+/**
+ * xe_gt_sriov_pf_config_set_error_capture_locked - Set GuC debug state
+ * capture for a VF.
+ * @gt: the PF GT, with the master mutex held
+ * @vfid: the VF identifier (not PFID)
+ * @enable: whether to enable capture
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_config_set_error_capture_locked(struct xe_gt *gt,
+						   unsigned int vfid, bool enable)
+{
+	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
+	int err;
+
+	xe_gt_assert(gt, vfid != PFID);
+
+	if (!xe_gt_sriov_pf_debug_log_supported(gt))
+		return -EOPNOTSUPP;
+
+	err = pf_push_vf_cfg_u32(gt, vfid,
+				 GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY,
+				 enable);
+	if (!err) {
+		config->debug_error_capture = enable;
+		xe_gt_notice(gt, "VF%d: error state capture %s\n", vfid,
+			     enable ? "enabled" : "disabled");
+	} else {
+		xe_gt_err(gt, "VF%d:  Error in %s error state capture\n", vfid,
+			  enable ? "enabling" : "disabling");
+	}
+
+	return err;
+}
+
+/**
+ * xe_gt_sriov_pf_config_get_error_capture_locked - Get provisioned GuC
+ * debug state capture.
+ * @gt: the PF GT, with the master mutex held
+ * @vfid: the VF identifier (not PFID)
+ *
+ * Return: true if capture is enabled for this VF on this GT.
+ */
+bool xe_gt_sriov_pf_config_get_error_capture_locked(struct xe_gt *gt, unsigned int vfid)
+{
+	return pf_pick_vf_config(gt, vfid)->debug_error_capture;
+}
+
 static int pf_release_debug_log(struct xe_gt *gt, unsigned int vfid)
 {
 	int err;
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index c037aaf79531..4aec86bdfd5c 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -90,6 +90,9 @@ int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned i
 
 int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable);
 bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid);
+int xe_gt_sriov_pf_config_set_error_capture_locked(struct xe_gt *gt,
+						   unsigned int vfid, bool enable);
+bool xe_gt_sriov_pf_config_get_error_capture_locked(struct xe_gt *gt, unsigned int vfid);
 
 void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority);
 
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
index 642a37d52084..ba86edb143e6 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
@@ -40,6 +40,11 @@ struct xe_gt_sriov_config {
 	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
 	/** @debug_log: Whether GuC log access is enabled for this VF. */
 	bool debug_log;
+	/**
+	 * @debug_error_capture: Whether GuC debug state capture
+	 * is enabled for this VF.
+	 */
+	bool debug_error_capture;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 22e808d61abc..1dafa2988f0e 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -700,3 +700,95 @@ int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe,
 	return count ? 0 : -ENODATA;
 }
 
+static int pf_apply_vf_error_capture(struct xe_device *xe,
+				     unsigned int vfid, bool enable)
+{
+	struct xe_gt *gt;
+	unsigned int id;
+	int result = 0;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	for_each_gt(gt, xe, id) {
+		int err = xe_gt_sriov_pf_config_set_error_capture_locked(gt, vfid, enable);
+
+		result = result ?: err;
+	}
+
+	return result;
+}
+
+/**
+ * xe_sriov_pf_provision_bulk_apply_error_capture() - Set GuC debug state
+ * capture for all VFs.
+ * @xe: the PF device
+ * @enable: whether to enable capture
+ *
+ * Return: 0 on success or the first error, without rolling back earlier
+ * changes.
+ */
+int xe_sriov_pf_provision_bulk_apply_error_capture(struct xe_device *xe,
+						   u32 enable)
+{
+	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
+	unsigned int n;
+	int err;
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	for (n = 1; n <= totalvfs; n++) {
+		err = pf_apply_vf_error_capture(xe, VFID(n), enable);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
+/**
+ * xe_sriov_pf_provision_apply_vf_error_capture() - Set a VF's debug state
+ * capture on all GTs.
+ * @xe: the PF device
+ * @vfid: the VF identifier (not PFID)
+ * @enable: whether to enable capture
+ *
+ * Return: 0 on success or the first GT error.
+ */
+int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe,
+						 unsigned int vfid, u32 enable)
+{
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	return pf_apply_vf_error_capture(xe, vfid, enable);
+}
+
+/**
+ * xe_sriov_pf_provision_query_vf_error_capture() - Query a VF's provisioned
+ * debug state capture.
+ * @xe: the PF device
+ * @vfid: the VF identifier (not PFID)
+ * @enable: returns the setting shared by all GTs
+ *
+ * Return: 0 on success, -EUCLEAN if GTs disagree, or -ENODATA if there are
+ * no GTs.
+ */
+int xe_sriov_pf_provision_query_vf_error_capture(struct xe_device *xe,
+						 unsigned int vfid, u32 *enable)
+{
+	struct xe_gt *gt;
+	unsigned int id;
+	int count = 0;
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	for_each_gt(gt, xe, id) {
+		bool value = xe_gt_sriov_pf_config_get_error_capture_locked(gt, vfid);
+
+		if (!count++)
+			*enable = value;
+		else if (value != *enable)
+			return pf_report_unclean(gt, vfid, "debug error capture", value, *enable);
+	}
+
+	return count ? 0 : -ENODATA;
+}
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
index 76f50bc4e7cd..be23d7c6f15d 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -32,6 +32,12 @@ int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable)
 int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
 int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
 
+int xe_sriov_pf_provision_bulk_apply_error_capture(struct xe_device *xe, u32 enable);
+int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe, unsigned int vfid,
+						 u32 enable);
+int xe_sriov_pf_provision_query_vf_error_capture(struct xe_device *xe, unsigned int vfid,
+						 u32 *enable);
+
 int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_reprovision_default(struct xe_device *xe);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
index 1a93a9b95779..ad4a67cdabc5 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
@@ -43,6 +43,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  * ├── sriov_admin/
  *     ├── ...
  *     ├── .bulk_profile
+ *     │   ├── error_capture
  *     │   ├── exec_quantum_ms
  *     │   ├── preempt_timeout_us
  *     │   ├── sched_priority
@@ -60,6 +61,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  *     │   ├── device -> ../../../BDF.1
  *     │   ├── stop
  *     │   └── profile
+ *     │       ├── error_capture
  *     │       ├── exec_quantum_ms
  *     │       ├── preempt_timeout_us
  *     │       ├── sched_priority
@@ -139,6 +141,7 @@ DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
+DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(error_capture, error_capture, u32);
 
 static const char * const sched_priority_names[] = {
 	[GUC_SCHED_PRIORITY_LOW] = "low",
@@ -190,6 +193,7 @@ static struct attribute *bulk_profile_dev_attrs[] = {
 	&xe_sriov_dev_attr_sched_priority.attr,
 	&xe_sriov_dev_attr_vram_quota.attr,
 	&xe_sriov_dev_attr_vf_debug_log.attr,
+	&xe_sriov_dev_attr_error_capture.attr,
 	NULL
 };
 
@@ -252,6 +256,7 @@ DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
+DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(error_capture, error_capture, u32, "%u\n");
 
 static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
 						    char *buf)
@@ -300,6 +305,7 @@ static struct attribute *profile_vf_attrs[] = {
 	&xe_sriov_vf_attr_sched_priority.attr,
 	&xe_sriov_vf_attr_vram_quota.attr,
 	&xe_sriov_vf_attr_vf_debug_log.attr,
+	&xe_sriov_vf_attr_error_capture.attr,
 	NULL
 };
 
-- 
2.53.0

