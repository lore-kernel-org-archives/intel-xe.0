Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6101F606A683
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CsylXb2X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 246F410F0D4;
	Tue, 29 Dec 2026 11:28:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B65E310E236
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543699; x=1830079699;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=tzkEGQRb+mF6tUeLwGeaGAQp4SD9EA3/UImlKdUMBFc=;
 b=CsylXb2XsZgB6TVqUuIS1daONb9F2cwtVdmkr4cVWjfwWvF51jZ0EdC4
 muc6PJS0r6jsSJvDQIb/VM+vGqrl56FYfMy/4H0nF4CKaL8Xn3TIia5nM
 8+qbfgjwmm5s3yJzLXYhYMGKOJAWN1E1NRMZDc+Cuziv4RIi0CQjA5X0k
 QUwW44Raa1lx08SODOeoZ4uqDOH+8ug/f/UeWBFTpapJwgUiKHX3LRbHX
 riKelxilFsQ70iirz2EC7me8nj1riJu84d80GeiSPN9YA9x9Br0LpR8ZL
 Lw0USS7sr5vn6/4AL1SBsnJr5N4DojGgi4nKPKsZC1bEvJODerjXESp1o A==;
X-CSE-ConnectionGUID: Zz9IdJOoSeKojYGDlS/FEw==
X-CSE-MsgGUID: cssUCFXiQoC4jQQpfdrkpw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476602"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476602"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:17 -0800
X-CSE-ConnectionGUID: vaTZnbCUS/yxso8mVId9WA==
X-CSE-MsgGUID: jvR9GgsoSLC6OIBenzDufA==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392444"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:16 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC v3 11/11] drm/xe/pf: Enable GuC error state capture for
 auto-provisioned VFs
Date: Tue, 29 Dec 2026 16:57:57 +0530
Message-ID: <20261229112745.3342836-24-satyanarayana.k.v.p@intel.com>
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

During initialization, a VF queries the GuC for the size of its error
state capture buffer. If the PF has not enabled capture, the GuC returns
zero and the VF skips buffer allocation and registration.

Enable error state capture for auto-provisioned VFs if supported so that
VFs can collect error state capture.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
---
V2 -> V3:
- Fixed review comments (Sashiko).

V1 -> V2:
- New commit.
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  9 +++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 30 ++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index e85677c36ca6..8901f8da2755 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -3551,6 +3551,14 @@ static void pf_prepare_self_config(struct xe_gt *gt)
 	config->num_dbs = GUC_NUM_DOORBELLS;
 }
 
+static void pf_prepare_vf_default_config(struct xe_gt *gt)
+{
+	unsigned int n, total_vfs = xe_sriov_pf_get_totalvfs(gt_to_xe(gt));
+
+	for (n = 1; n <= total_vfs; n++)
+		gt->sriov.pf.vfs[n].config.engine_error_capture = true;
+}
+
 static int pf_push_self_config(struct xe_gt *gt)
 {
 	int err;
@@ -3595,6 +3603,7 @@ int xe_gt_sriov_pf_config_init(struct xe_gt *gt)
 
 	mutex_lock(xe_gt_sriov_pf_master_mutex(gt));
 	pf_prepare_self_config(gt);
+	pf_prepare_vf_default_config(gt);
 	err = pf_push_self_config(gt);
 	mutex_unlock(xe_gt_sriov_pf_master_mutex(gt));
 
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 43ac5fce3b3d..2f72f03709a6 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -8,7 +8,9 @@
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_gt_sriov_pf_config.h"
+#include "xe_gt_sriov_pf_helpers.h"
 #include "xe_gt_sriov_pf_policy.h"
+#include "xe_gt_sriov_printk.h"
 #include "xe_lmtt.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf.h"
@@ -54,6 +56,32 @@ static bool pf_profile_provisioning_mode(struct xe_device *xe)
 	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_PROFILE;
 }
 
+static int pf_set_error_capture_locked(struct xe_gt *gt, unsigned int num_vfs)
+{
+	unsigned int n;
+	int err = 0;
+
+	if (!xe_gt_sriov_pf_debug_log_supported(gt))
+		return 0;
+
+	for (n = 1; n <= num_vfs; n++) {
+		/*
+		 * If the error capture is disabled by admin do not enable it.
+		 */
+		if (!gt->sriov.pf.vfs[n].config.engine_error_capture)
+			continue;
+
+		err = xe_gt_sriov_pf_config_set_error_capture_locked(gt, n, true);
+
+		if (err) {
+			xe_gt_sriov_err(gt, "Error enabling error state capture to VF%d\n", n);
+			break;
+		}
+	}
+
+	return err;
+}
+
 static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 {
 	struct xe_gt *gt;
@@ -64,6 +92,8 @@ static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
 
 	for_each_gt(gt, xe, id) {
+		err = pf_set_error_capture_locked(gt, num_vfs);
+		result = result ?: err;
 		err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
 		result = result ?: err;
 		err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);
-- 
2.53.0

