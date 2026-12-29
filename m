Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1071C606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z9Igb9D9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C799810EFA9;
	Tue, 29 Dec 2026 11:28:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F13710E236
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543689; x=1830079689;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qNQwsECDw2QX3rMciyN6DqV5TiRyH16l87sCmWvRL8I=;
 b=Z9Igb9D9l3S4SNy5oUYvZGivI4qrcTBqJ/ovBLC+9CfZI/XQ2Ug7gRLi
 uZEX6FA+L0I0z8ysrpeXclysjwBCUEjK8TaOqEgs4rkGOKHHWjZOrEm1a
 mL48CaonKBj0mKPHskBvjVnPc9oE9JnLlPrpJvuwPLfBFuIp/tcqgFOmb
 3UUyFtwnoMsTNyc9OkmN2dqfhYt5Mgf5jbQel4KqUiEbWDnZEx1WdmA+Z
 0ijryt0enZr3SiY6ikrEUe1upelZm/+dm5t0w//odHL7MJV7iCpkip4hf
 XQ/7kC4XwVncCkaSaG4w7AkaA8DtxviiGEAsn/6Zh+BTnmUStvi5D7XPV w==;
X-CSE-ConnectionGUID: PYwDU9NcSmm2OtuCTDIuKA==
X-CSE-MsgGUID: xWCWY7oeSkS/zaDeDpmOfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476587"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476587"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:08 -0800
X-CSE-ConnectionGUID: fmEqh2x3RN+SdIEKFMwB/A==
X-CSE-MsgGUID: H29UXFaIQ7+kHPHKf6KeUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392427"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:07 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC v3 06/11] drm/xe/pf: Add sysfs controls for VF debug error
Date: Tue, 29 Dec 2026 16:57:52 +0530
Message-ID: <20261229112745.3342836-19-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
V2 -> V3:
- Fixed review comments (Daniele, Sashiko).
- Squashed 2 commits.

V1 -> V2:
- New commit (Daniele).
---
 .../ABI/testing/sysfs-driver-intel-xe-sriov   | 29 ++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 77 ++++++++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  3 +
 .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  5 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 93 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  6 ++
 drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        | 14 +++
 7 files changed, 226 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
index 6a5430d411d0..43568d68f2cc 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
@@ -194,6 +194,35 @@ Description:
 		log access.
 
 
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/error_capture
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/error_capture
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:
+		These attributes control whether a VF can access its own GuC debug
+		state capture. They are visible only when all GTs support VF engine
+		error capture.
+
+		profile/error_capture: (RW) unsigned integer
+			Enable or disable capture for this VF. Reads return 0 or 1,
+			or fail with -EUCLEAN if the GTs disagree. Non-zero inputs are
+			treated as enable. This attribute is not available for the PF.
+
+		.bulk_profile/error_capture: (WO) unsigned integer
+			Enable or disable capture for all VFs. Non-zero inputs are
+			treated as enable.
+
+		Writes accept unsigned integer values and may fail with:
+			-EACCES if VFs are already running,
+			-EINVAL if the value is malformed,
+			-EIO if FW refuses the change.
+
+		If a write fails, changes already applied to other GTs or VFs
+		are not rolled back. Releasing the VF configuration disables
+		engine error capture.
+
+
 What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
 Date:		October 2025
 KernelVersion:	6.19
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index bf9273bde93c..e85677c36ca6 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -375,6 +375,11 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg, const struct xe_gt_sriov_co
 			cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_GUC_LOG_ENABLE);
 			cfg[n++] = 1;
 		}
+
+		if (config->engine_error_capture) {
+			cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_DEBUG_STATE_CAPTURE_ENABLE);
+			cfg[n++] = 1;
+		}
 	}
 
 	return n;
@@ -2950,6 +2955,67 @@ static void pf_reset_debug_log(struct xe_gt *gt, unsigned int vfid)
 	pf_pick_vf_config(gt, vfid)->debug_log = false;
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
+	struct xe_device *xe = gt_to_xe(gt);
+	int err;
+
+	xe_gt_assert(gt, IS_SRIOV_PF(xe));
+
+	if (!xe_gt_sriov_pf_debug_log_supported(gt))
+		return -EOPNOTSUPP;
+
+	if (xe_sriov_pf_num_vfs(xe)) {
+		xe_gt_sriov_err(gt,
+				"VFs are already running. So, error capture can't be %s\n",
+				str_enabled_disabled(enable));
+		return -EACCES;
+	}
+
+	err = pf_push_vf_cfg_u32(gt, vfid,
+				 GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY,
+				 enable);
+	if (!err) {
+		config->engine_error_capture = enable;
+		xe_gt_sriov_notice(gt, "VF%u: engine error state capture %s\n", vfid,
+				   str_enabled_disabled(enable));
+	} else {
+		xe_gt_sriov_err(gt, "VF%u: Failed to %s engine error state capture\n", vfid,
+				str_enable_disable(enable));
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
+	return pf_pick_vf_config(gt, vfid)->engine_error_capture;
+}
+
+static void pf_reset_engine_error_capture(struct xe_gt *gt, unsigned int vfid)
+{
+	pf_pick_vf_config(gt, vfid)->engine_error_capture = false;
+}
+
 static int pf_provision_threshold(struct xe_gt *gt, unsigned int vfid,
 				  enum xe_guc_klv_threshold_index index, u32 value)
 {
@@ -3058,6 +3124,7 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
 	pf_reset_config_sched(gt, config);
 	pf_reset_config_thresholds(gt, config);
 	pf_reset_debug_log(gt, vfid);
+	pf_reset_engine_error_capture(gt, vfid);
 }
 
 /**
@@ -3247,7 +3314,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, unsigned int vfid)
 
 	/* also check optional EQ/PT/PRIO */
 	valid_any = valid_any || pf_non_default_sched(gt, vfid) ||
-		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
+		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid) ||
+		xe_gt_sriov_pf_config_get_error_capture_locked(gt, vfid);
 
 	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
 }
@@ -3354,6 +3422,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *gt, unsigned int vfid,
 			return -EKEYREJECTED;
 		return xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, value[0]);
 
+	case GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY:
+		if (len != GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN || value[0] > 1)
+			return -EBADMSG;
+		if (!xe_gt_sriov_pf_debug_log_supported(gt))
+			return -EKEYREJECTED;
+		return xe_gt_sriov_pf_config_set_error_capture_locked(gt, vfid, value[0]);
+
 	/* auto-generate case statements */
 #define define_threshold_key_to_provision_case(TAG, NAME, VER...)			\
 	case MAKE_GUC_KLV_VF_CFG_THRESHOLD_KEY(TAG):					\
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
index 642a37d52084..383eaea99654 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
@@ -40,6 +40,11 @@ struct xe_gt_sriov_config {
 	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
 	/** @debug_log: Whether GuC log access is enabled for this VF. */
 	bool debug_log;
+	/**
+	 * @engine_error_capture: Whether GuC debug state capture
+	 * is enabled for this VF.
+	 */
+	bool engine_error_capture;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 90c38f8a2615..43ac5fce3b3d 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -978,3 +978,96 @@ int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe,
 
 	return count ? 0 : -ENODATA;
 }
+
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
+		err = pf_apply_vf_error_capture(xe, VFID(n), !!enable);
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
+	return pf_apply_vf_error_capture(xe, vfid, !!enable);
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
index 8e08c02caba3..36b0c6a12f8b 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -40,6 +40,12 @@ int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable)
 int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
 int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
 
+int xe_sriov_pf_provision_bulk_apply_error_capture(struct xe_device *xe, u32 enable);
+int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe, unsigned int vfid,
+						 u32 enable);
+int xe_sriov_pf_provision_query_vf_error_capture(struct xe_device *xe, unsigned int vfid,
+						 u32 *enable);
+
 /**
  * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
index 9494a5547907..65652f839962 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
@@ -44,6 +44,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  * ├── sriov_admin/
  *     ├── ...
  *     ├── .bulk_profile
+ *     │   ├── error_capture
  *     │   ├── exec_quantum_ms
  *     │   ├── preempt_timeout_us
  *     │   ├── sched_priority
@@ -61,6 +62,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  *     │   ├── device -> ../../../BDF.1
  *     │   ├── stop
  *     │   └── profile
+ *     │       ├── error_capture
  *     │       ├── exec_quantum_ms
  *     │       ├── preempt_timeout_us
  *     │       ├── sched_priority
@@ -140,6 +142,7 @@ DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
+DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(error_capture, error_capture, u32);
 
 static const char * const sched_priority_names[] = {
 	[GUC_SCHED_PRIORITY_LOW] = "low",
@@ -206,6 +209,7 @@ static struct attribute *bulk_profile_dev_attrs[] = {
 	&xe_sriov_dev_attr_sched_priority.attr,
 	&xe_sriov_dev_attr_vram_quota.attr,
 	&xe_sriov_dev_attr_vf_debug_log.attr,
+	&xe_sriov_dev_attr_error_capture.attr,
 	NULL
 };
 
@@ -222,6 +226,10 @@ static umode_t profile_dev_attr_is_visible(struct kobject *kobj,
 	    !vf_debug_log_supported(vkobj->xe))
 		return 0;
 
+	if (attr == &xe_sriov_dev_attr_error_capture.attr &&
+	    !vf_debug_log_supported(vkobj->xe))
+		return 0;
+
 	return attr->mode;
 }
 
@@ -272,6 +280,7 @@ DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
+DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(error_capture, error_capture, u32, "%u\n");
 
 static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
 						    char *buf)
@@ -320,6 +329,7 @@ static struct attribute *profile_vf_attrs[] = {
 	&xe_sriov_vf_attr_sched_priority.attr,
 	&xe_sriov_vf_attr_vram_quota.attr,
 	&xe_sriov_vf_attr_vf_debug_log.attr,
+	&xe_sriov_vf_attr_error_capture.attr,
 	NULL
 };
 
@@ -343,6 +353,10 @@ static umode_t profile_vf_attr_is_visible(struct kobject *kobj,
 	    (vkobj->vfid == PFID || !vf_debug_log_supported(vkobj->xe)))
 		return 0;
 
+	if (attr == &xe_sriov_vf_attr_error_capture.attr &&
+	    (vkobj->vfid == PFID || !vf_debug_log_supported(vkobj->xe)))
+		return 0;
+
 	return attr->mode;
 }
 
-- 
2.53.0

