Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31DE606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BWgtLdaA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62AB610EE20;
	Tue, 29 Dec 2026 11:28:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3186210EE20
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543684; x=1830079684;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QQpiiaPjyRTlf7ao0bcSKp9gL8Q0Ncf1U5huSGu0AP4=;
 b=BWgtLdaAh+aLz2H/LM/lhuchFqC5jPasZnnMknllufAw/EKERNPc+taX
 br/6zfzAIIf9SvLGYaK9HgaTrQ2hZ0UTo+4d0GgJ88SSqeQiM9YVf1nc6
 Hu1vMg6i1qJyJzAZ4YFVYDkfJoD2PwgJNTv2dfaKWWMeLP9QcbKtrrhA9
 gbTqnwVuBbRbIKZGRWW1HOboBe9sAbrM2+sI0smmscyvEhjI0+t63UIA6
 bseePUJhX4y5hMHTXptVI/SgZ8+m+uMaTAY3NYlP0SO+by6gXU+hgZ0a+
 358CbyzrR1UFhhNU/dMA7d4zZK8b3dEibZrGL0BU8jnglXIgPnVYGDNHK w==;
X-CSE-ConnectionGUID: o9wwVN4URi+tGWdAeZ1ttA==
X-CSE-MsgGUID: vq7CzX9jSZWFqx0EICQVSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476581"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476581"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:03 -0800
X-CSE-ConnectionGUID: wBXhxE4oQI+ePJPZM04xkQ==
X-CSE-MsgGUID: ZBxr0bWqTFWu3l9G6QlsPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392417"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:02 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC v3 03/11] drm/xe/pf: Add sysfs controls for VF GuC log access
Date: Tue, 29 Dec 2026 16:57:49 +0530
Message-ID: <20261229112745.3342836-16-satyanarayana.k.v.p@intel.com>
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
V2 -> V3:
- Squashed 3 commits (Daniele, Sashiko)
- Fixed review comments (Daniele, Sashiko).

V1 -> V2:
- Simplied helper function.
---
 .../ABI/testing/sysfs-driver-intel-xe-sriov   | 34 +++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 75 ++++++++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  4 +
 .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  2 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h   |  7 ++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 92 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  4 +
 drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        | 30 ++++++
 8 files changed, 247 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
index 1d6eaff6882f..6a5430d411d0 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
@@ -160,6 +160,40 @@ Description:
 			-EIO if FW refuses to change the provisioning.
 
 
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_log
+What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_log
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:
+		These attributes control whether a VF can access its own GuC log.
+		They are visible only when all GTs support VF GuC logging.
+
+		This could give a VF access to information about other VFs and that
+		it should therefore only be used in controlled environments. Access
+		is disabled by default. This setting does not enable debug state
+		capture.
+
+		profile/vf_debug_log: (RW) unsigned integer
+			Enable or disable GuC log access for this VF. Reads return
+			0 or 1, or fail with -EUCLEAN if the GTs disagree. Non-zero
+			inputs are treated as enable. This attribute is not available
+			for the PF.
+
+		.bulk_profile/vf_debug_log: (WO) unsigned integer
+			Enable or disable GuC log access for all VFs. Non-zero inputs
+			are treated as enable.
+
+		Writes accept unsigned integer values and may fail with:
+			-EACCES if VFs are already running.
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
index 2841fb96ecfb..bf9273bde93c 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -370,6 +370,13 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg, const struct xe_gt_sriov_co
 	MAKE_XE_GUC_KLV_THRESHOLDS_SET(encode_threshold_config);
 #undef encode_threshold_config
 
+	if (xe_gt_sriov_pf_debug_log_supported(gt)) {
+		if (config->debug_log) {
+			cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_GUC_LOG_ENABLE);
+			cfg[n++] = 1;
+		}
+	}
+
 	return n;
 }
 
@@ -2886,6 +2893,63 @@ int xe_gt_sriov_pf_config_set_fair_sched_locked(struct xe_gt *gt, unsigned int n
 	return result;
 }
 
+/**
+ * xe_gt_sriov_pf_config_set_debug_log_locked - Set GuC log access for a VF.
+ * @gt: the PF GT, with the master mutex held
+ * @vfid: the VF identifier (not PFID)
+ * @enable: whether to allow access
+ *
+ * If VFs are already enabled, debug_log can't be enabled or disabled.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable)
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
+		xe_gt_sriov_err(gt, "VFs are already running. So, debug log can't be %s\n",
+				str_enabled_disabled(enable));
+		return -EACCES;
+	}
+
+	err = pf_push_vf_cfg_u32(gt, vfid, GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY, enable);
+	if (!err) {
+		config->debug_log = enable;
+		xe_gt_sriov_notice(gt, "VF%u: debug guc log feature %s\n", vfid,
+				   str_enabled_disabled(enable));
+	} else {
+		xe_gt_sriov_err(gt, "VF%u: Failed to %s the debug GuC log feature\n", vfid,
+				str_enable_disable(enable));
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
+static void pf_reset_debug_log(struct xe_gt *gt, unsigned int vfid)
+{
+	pf_pick_vf_config(gt, vfid)->debug_log = false;
+}
+
 static int pf_provision_threshold(struct xe_gt *gt, unsigned int vfid,
 				  enum xe_guc_klv_threshold_index index, u32 value)
 {
@@ -2993,6 +3057,7 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
 	pf_release_config_dbs(gt, config);
 	pf_reset_config_sched(gt, config);
 	pf_reset_config_thresholds(gt, config);
+	pf_reset_debug_log(gt, vfid);
 }
 
 /**
@@ -3181,7 +3246,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, unsigned int vfid)
 	}
 
 	/* also check optional EQ/PT/PRIO */
-	valid_any = valid_any || pf_non_default_sched(gt, vfid);
+	valid_any = valid_any || pf_non_default_sched(gt, vfid) ||
+		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
 
 	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
 }
@@ -3281,6 +3347,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *gt, unsigned int vfid,
 			return -EBADMSG;
 		return pf_provision_preempt_timeout(gt, vfid, value[0]);
 
+	case GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY:
+		if (len != GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN || value[0] > 1)
+			return -EBADMSG;
+		if (!xe_gt_sriov_pf_debug_log_supported(gt))
+			return -EKEYREJECTED;
+		return xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, value[0]);
+
 	/* auto-generate case statements */
 #define define_threshold_key_to_provision_case(TAG, NAME, VER...)			\
 	case MAKE_GUC_KLV_VF_CFG_THRESHOLD_KEY(TAG):					\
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
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
index 6af219d93c3b..b705465e6c0c 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
@@ -7,6 +7,7 @@
 #define _XE_GT_SRIOV_PF_HELPERS_H_
 
 #include "xe_gt_types.h"
+#include "xe_guc.h"
 #include "xe_sriov_pf_helpers.h"
 
 /**
@@ -32,4 +33,10 @@ static inline struct mutex *xe_gt_sriov_pf_master_mutex(struct xe_gt *gt)
 	return xe_sriov_pf_master_mutex(gt_to_xe(gt));
 }
 
+static inline bool xe_gt_sriov_pf_debug_log_supported(struct xe_gt *gt)
+{
+	return GRAPHICS_VER(gt_to_xe(gt)) >= 35 &&
+		GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 85, 0);
+}
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index f83a428d0480..90c38f8a2615 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -886,3 +886,95 @@ int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid,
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
+		err = pf_apply_vf_debug_log(xe, VFID(n), !!enable);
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
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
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
+	xe_assert(xe, IS_SRIOV_PF(xe));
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
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
index 5d59d2740454..8e08c02caba3 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -36,6 +36,10 @@ int xe_sriov_pf_reprovision_default(struct xe_device *xe);
 int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode);
 int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active);
 
+int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable);
+int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
+int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
+
 /**
  * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
index ffc3447fc8d7..9494a5547907 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
@@ -10,6 +10,7 @@
 
 #include "xe_assert.h"
 #include "xe_device.h"
+#include "xe_gt_sriov_pf_helpers.h"
 #include "xe_pci_sriov.h"
 #include "xe_pm.h"
 #include "xe_sriov.h"
@@ -46,6 +47,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  *     │   ├── exec_quantum_ms
  *     │   ├── preempt_timeout_us
  *     │   ├── sched_priority
+ *     │   ├── vf_debug_log
  *     │   └── vram_quota
  *     ├── pf/
  *     │   ├── ...
@@ -62,6 +64,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
  *     │       ├── exec_quantum_ms
  *     │       ├── preempt_timeout_us
  *     │       ├── sched_priority
+ *     │       ├── vf_debug_log
  *     │       └── vram_quota
  *     ├── vf2/
  *     :
@@ -136,6 +139,7 @@ static XE_SRIOV_DEV_ATTR_WO(NAME)
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
 DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
+DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
 
 static const char * const sched_priority_names[] = {
 	[GUC_SCHED_PRIORITY_LOW] = "low",
@@ -181,11 +185,27 @@ static ssize_t xe_sriov_dev_attr_sched_priority_store(struct xe_device *xe,
 
 static XE_SRIOV_DEV_ATTR_WO(sched_priority);
 
+static bool vf_debug_log_supported(struct xe_device *xe)
+{
+	struct xe_gt *gt;
+	unsigned int id;
+	bool found = false;
+
+	for_each_gt(gt, xe, id) {
+		if (!xe_gt_sriov_pf_debug_log_supported(gt))
+			return false;
+		found = true;
+	}
+
+	return found;
+}
+
 static struct attribute *bulk_profile_dev_attrs[] = {
 	&xe_sriov_dev_attr_exec_quantum_ms.attr,
 	&xe_sriov_dev_attr_preempt_timeout_us.attr,
 	&xe_sriov_dev_attr_sched_priority.attr,
 	&xe_sriov_dev_attr_vram_quota.attr,
+	&xe_sriov_dev_attr_vf_debug_log.attr,
 	NULL
 };
 
@@ -198,6 +218,10 @@ static umode_t profile_dev_attr_is_visible(struct kobject *kobj,
 	    !xe_device_has_lmtt(vkobj->xe))
 		return 0;
 
+	if (attr == &xe_sriov_dev_attr_vf_debug_log.attr &&
+	    !vf_debug_log_supported(vkobj->xe))
+		return 0;
+
 	return attr->mode;
 }
 
@@ -247,6 +271,7 @@ static XE_SRIOV_VF_ATTR(NAME)
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
 DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
+DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
 
 static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
 						    char *buf)
@@ -294,6 +319,7 @@ static struct attribute *profile_vf_attrs[] = {
 	&xe_sriov_vf_attr_preempt_timeout_us.attr,
 	&xe_sriov_vf_attr_sched_priority.attr,
 	&xe_sriov_vf_attr_vram_quota.attr,
+	&xe_sriov_vf_attr_vf_debug_log.attr,
 	NULL
 };
 
@@ -313,6 +339,10 @@ static umode_t profile_vf_attr_is_visible(struct kobject *kobj,
 			return attr->mode & 0444;
 	}
 
+	if (attr == &xe_sriov_vf_attr_vf_debug_log.attr &&
+	    (vkobj->vfid == PFID || !vf_debug_log_supported(vkobj->xe)))
+		return 0;
+
 	return attr->mode;
 }
 
-- 
2.53.0

