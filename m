Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A72606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gd0vbVj9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0428B1128DA;
	Wed, 16 Dec 2026 13:34:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C98510E968
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428085; x=1828964085;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7GPMB0pbLksW+e7s4AuRVwI6NuafClPBqpq1Yz693dw=;
 b=Gd0vbVj9YwkYoK2FOi7gjHDkDIX2oPEXY0qtvsDV1K2ijFvHssOdZ0vL
 UV5oiqK0o2pDiHCU3wCL8YS7FPUC0/qMrW29prGwkS9hTcDX8446m8Avf
 A6+JO8E29SRiAGheAVL3VFc1qx6N56dunwgHVBFYrCN0nDDvkREhVycPX
 Aiyao9eJl8j4Iu1QSz+ngpyuduhv9leigISmveKpYcwqR1ETvdNnKqMxB
 /p3fAN6T8vR2gEggp2A7L6AnfkelG4ejq01mfrdAtxqYyLpPIM/S67cTQ
 00aboeCgZw6lgm8LcjNQUAQMwJvk5D5Fxd8JtCyxL+Qh+ANuQDgVeaaCh g==;
X-CSE-ConnectionGUID: t6SMKBTfQHC+0jt4Cqq/Iw==
X-CSE-MsgGUID: 4e5A7B0rSOaTt4S4YhLUUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418741"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418741"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:45 -0800
X-CSE-ConnectionGUID: Aw1y5tx2SYKb/Ol/0bbLAw==
X-CSE-MsgGUID: OGdqW8faSZ+8VgvnnhbUgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069342"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:43 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 05/15] drm/xe/pf: Add sysfs controls for VF GuC log access
Date: Wed, 16 Dec 2026 19:04:32 +0530
Message-ID: <20261216133426.526063-22-satyanarayana.k.v.p@intel.com>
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

Allow PF administrators to enable or disable GuC log access for
individual VFs or all VFs through sriov_admin sysfs.

The VF GuC log access can be configured with
echo <0/1> | sudo tee
/sys/class/drm/<card>/device/sriov_admin/<vf>/profile/vf_debug_log

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

---
V1 -> V2:
- New commit (Daniele).
---
 .../ABI/testing/sysfs-driver-intel-xe-sriov   | 28 ++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 54 +++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  4 +
 .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  2 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 89 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  4 +
 drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        |  6 ++
 7 files changed, 187 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
index 1d6eaff6882f..db23f00d4949 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
@@ -160,6 +160,34 @@ Description:
 			-EIO if FW refuses to change the provisioning.
 
 
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_log
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_log
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:
+		These attributes control whether a VF can access its own GuC log.
+		They are available only when all GTs support VF GuC logging
+		(GuC 70.85.0 or later). Access is disabled by default. This setting
+		does not enable debug state capture.
+
+		profile/vf_debug_log: (RW) bool
+			Enable or disable GuC log access for this VF. Reads return
+			0 or 1, or fail with -EUCLEAN if the GTs disagree.
+			This attribute is not available for the PF.
+
+		.bulk_profile/vf_debug_log: (WO) bool
+			Enable or disable GuC log access for all VFs.
+
+		Writes accept standard boolean values and may fail with:
+			-EINVAL if the value is malformed,
+			-EIO if FW refuses the change.
+
+		If a write fails, changes already applied to other GTs or VFs
+		are not rolled back. Releasing the VF configuration disables
+		log access.
+
+
 What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
 Date:		October 2025
 KernelVersion:	6.19
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 2a432e52ae5e..5058b22f3873 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -2879,6 +2879,59 @@ int xe_gt_sriov_pf_config_set_fair_sched_locked(struct xe_gt *gt, unsigned int n
 	return result;
 }
 
+/**
+ * xe_gt_sriov_pf_config_set_debug_log_locked() - Set GuC log access for a VF.
+ * @gt: the PF GT, with the master mutex held
+ * @vfid: the VF identifier (not PFID)
+ * @enable: whether to allow access
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable)
+{
+	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
+	int err;
+
+	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
+
+	if (!xe_gt_sriov_pf_debug_log_supported(gt))
+		return 0;
+
+	err = pf_push_vf_cfg_u32(gt, vfid, GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY, enable);
+	if (!err) {
+		config->debug_log = enable;
+		xe_gt_notice(gt, "VF%d: debug guc log feature %s\n", vfid,
+			     enable ? "enabled" : "disabled");
+	} else {
+		xe_gt_err(gt, "VF%d:  Error in %s debug guc log feature\n", vfid,
+			  enable ? "enabling" : "disabling");
+	}
+
+	return err;
+}
+
+/**
+ * xe_gt_sriov_pf_config_get_debug_log_locked() - Get provisioned GuC log access for a VF.
+ * @gt: the PF GT, with the master mutex held
+ * @vfid: the VF identifier (not PFID)
+ *
+ * Return: true if GuC log access is enabled.
+ */
+bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid)
+{
+	return pf_pick_vf_config(gt, vfid)->debug_log;
+}
+
+static int pf_release_debug_log(struct xe_gt *gt, unsigned int vfid)
+{
+	int err;
+
+	err = xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, false);
+	pf_pick_vf_config(gt, vfid)->debug_log = 0;
+
+	return err;
+}
+
 static int pf_provision_threshold(struct xe_gt *gt, unsigned int vfid,
 				  enum xe_guc_klv_threshold_index index, u32 value)
 {
@@ -2986,6 +3039,7 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
 	pf_release_config_dbs(gt, config);
 	pf_reset_config_sched(gt, config);
 	pf_reset_config_thresholds(gt, config);
+	pf_release_debug_log(gt, vfid);
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 1e9d8c65531b..c037aaf79531 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -87,6 +87,10 @@ u32 xe_gt_sriov_pf_config_get_sched_priority(struct xe_gt *gt, unsigned int vfid
 int xe_gt_sriov_pf_config_set_sched_priority(struct xe_gt *gt, unsigned int vfid, u32 priority);
 int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned int vfid,
 						    u32 priority);
+
+int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable);
+bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid);
+
 void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority);
 
 u32 xe_gt_sriov_pf_config_get_threshold(struct xe_gt *gt, unsigned int vfid,
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
index 75a48d0fa859..642a37d52084 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
@@ -38,6 +38,8 @@ struct xe_gt_sriov_config {
 	u32 sched_priority;
 	/** @thresholds: GuC thresholds for adverse events notifications. */
 	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
+	/** @debug_log: Whether GuC log access is enabled for this VF. */
+	bool debug_log;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 0ad1b51142f6..22e808d61abc 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -611,3 +611,92 @@ int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid,
 	*size = total;
 	return 0;
 }
+
+static int pf_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, bool enable)
+{
+	struct xe_gt *gt;
+	unsigned int id;
+	int result = 0;
+	int err;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	for_each_gt(gt, xe, id) {
+		err = xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, enable);
+		result = result ?: err;
+	}
+
+	return result;
+}
+
+/**
+ * xe_sriov_pf_provision_bulk_apply_debug_log() - Set GuC log access for all VFs.
+ * @xe: the PF device
+ * @enable: whether to allow access
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable)
+{
+	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
+	unsigned int n;
+	int err;
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	for (n = 1; n <= totalvfs; n++) {
+		err = pf_apply_vf_debug_log(xe, VFID(n), enable);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
+/**
+ * xe_sriov_pf_provision_apply_vf_debug_log() - Set GuC log access for one VF.
+ * @xe: the PF device
+ * @vfid: the VF identifier
+ * @enable: whether to allow access
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe,
+					     unsigned int vfid, u32 enable)
+{
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	return pf_apply_vf_debug_log(xe, vfid, enable);
+}
+
+/**
+ * xe_sriov_pf_provision_query_vf_debug_log() - Query a VF's provisioned
+ * GuC log access.
+ * @xe: the PF device
+ * @vfid: the VF identifier
+ * @enable: returns whether access is allowed on all GTs
+ *
+ * Return: 0 on success, -EUCLEAN if GTs disagree, or -ENODATA if there
+ * are no GTs.
+ */
+int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe,
+					     unsigned int vfid, u32 *enable)
+{
+	struct xe_gt *gt;
+	unsigned int id;
+	int count = 0;
+	bool value;
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	for_each_gt(gt, xe, id) {
+		value = xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
+		if (!count++)
+			*enable = value;
+		else if (value != *enable)
+			return pf_report_unclean(gt, vfid, "GuC log access", value, *enable);
+	}
+
+	return count ? 0 : -ENODATA;
+}
+
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
index b15e4d7ad940..76f50bc4e7cd 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -28,6 +28,10 @@ int xe_sriov_pf_provision_bulk_apply_vram(struct xe_device *xe, u64 size);
 int xe_sriov_pf_provision_apply_vf_vram(struct xe_device *xe, unsigned int vfid, u64 size);
 int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid, u64 *size);
 
+int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable);
+int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
+int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
+
 int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_reprovision_default(struct xe_device *xe);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
index ffc3447fc8d7..1a93a9b95779 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
@@ -46,6 +46,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  *     │   ├── exec_quantum_ms
  *     │   ├── preempt_timeout_us
  *     │   ├── sched_priority
+ *     │   ├── vf_debug_log
  *     │   └── vram_quota
  *     ├── pf/
  *     │   ├── ...
@@ -62,6 +63,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  *     │       ├── exec_quantum_ms
  *     │       ├── preempt_timeout_us
  *     │       ├── sched_priority
+ *     │       ├── vf_debug_log
  *     │       └── vram_quota
  *     ├── vf2/
  *     :
@@ -136,6 +138,7 @@ static XE_SRIOV_DEV_ATTR_WO(NAME)
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
+DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
 
 static const char * const sched_priority_names[] = {
 	[GUC_SCHED_PRIORITY_LOW] = "low",
@@ -186,6 +189,7 @@ static struct attribute *bulk_profile_dev_attrs[] = {
 	&xe_sriov_dev_attr_preempt_timeout_us.attr,
 	&xe_sriov_dev_attr_sched_priority.attr,
 	&xe_sriov_dev_attr_vram_quota.attr,
+	&xe_sriov_dev_attr_vf_debug_log.attr,
 	NULL
 };
 
@@ -247,6 +251,7 @@ static XE_SRIOV_VF_ATTR(NAME)
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
+DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
 
 static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
 						    char *buf)
@@ -294,6 +299,7 @@ static struct attribute *profile_vf_attrs[] = {
 	&xe_sriov_vf_attr_preempt_timeout_us.attr,
 	&xe_sriov_vf_attr_sched_priority.attr,
 	&xe_sriov_vf_attr_vram_quota.attr,
+	&xe_sriov_vf_attr_vf_debug_log.attr,
 	NULL
 };
 
-- 
2.53.0

