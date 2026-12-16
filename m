Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEF4606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WvpmfRJ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64BA4112909;
	Wed, 16 Dec 2026 13:35:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6FEA10E19E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428105; x=1828964105;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pjUPfuQCBAsZllXmjtJPw8pYwhX/PJYJ7ZYX7TvvVi8=;
 b=WvpmfRJ2v9PSuDkNLIH+o7iWip3+PaI3SJz0UUowj9atZ189+OfjSbe9
 NdFMhE1Ic1lhBQRhU7MPH+LUVq4qOZkXqW3XZaFqK7xzYkueNnai27EFO
 pqelFt4HwLDBkE1ZyptLQ2L+TQfSYfDlM3fCMk+wg9lJESY5VCpjZ5MsU
 qoWJG5GA32mw7eMJ1HisbG5B+qIh8r1kK/uax6pV1w0ITWwO3YGT10qrV
 n7WO7Gi3k1GQEQHGK7xBAbLFuxF2Uz8W2lMc7dDa6wnaXwSpCX81MTG5i
 LBQMi5MWA2aNY9MhY3dj85x+/ygvyB/58v10ZozOC5V/B+x20d21wWTU2 A==;
X-CSE-ConnectionGUID: WU23wnoUQEyRyPNFbYgV6w==
X-CSE-MsgGUID: qk55mPHoTZ+7p0sxg/4Jbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418777"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418777"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:35:04 -0800
X-CSE-ConnectionGUID: 4IIgDu2+Tfa3D1Hy/8UonA==
X-CSE-MsgGUID: QuUHnZxKS/uYXNRSotEY/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069424"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:35:03 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 15/15] drm/xe/pf: Enable GuC error state capture for
 auto-provisioned VFs
Date: Wed, 16 Dec 2026 19:04:42 +0530
Message-ID: <20261216133426.526063-32-satyanarayana.k.v.p@intel.com>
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
V1 -> V2:
- New commit.
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 1dafa2988f0e..eeb4ed70682f 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -6,7 +6,9 @@
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_gt_sriov_pf_config.h"
+#include "xe_gt_sriov_pf_helpers.h"
 #include "xe_gt_sriov_pf_policy.h"
+#include "xe_gt_sriov_printk.h"
 #include "xe_lmtt.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf_helpers.h"
@@ -33,6 +35,26 @@ static bool pf_auto_provisioning_mode(struct xe_device *xe)
 	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_AUTO;
 }
 
+static int pf_set_error_capture_locked(struct xe_gt *gt, unsigned int num_vfs)
+{
+	int err;
+	unsigned int n;
+
+	if (!xe_gt_sriov_pf_debug_log_supported(gt))
+		return 0;
+
+	for (n = 1; n <= num_vfs; n++) {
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
@@ -43,6 +65,8 @@ static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
 
 	for_each_gt(gt, xe, id) {
+		err = pf_set_error_capture_locked(gt, num_vfs);
+		result = result ?: err;
 		err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
 		result = result ?: err;
 		err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);
-- 
2.53.0

