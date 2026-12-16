Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FF4606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ism7vg46
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCD9910E972;
	Wed, 16 Dec 2026 13:34:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C8F91128E2
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428079; x=1828964079;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Em2eqZ5tAF+HWRE24I1vYOn6gHqWoht3iubQK4Gcg10=;
 b=ism7vg46n74y/C9zQh6ELlFHVKsKRzinsfWrpXkPHOAv1ZSYe7a4D1IR
 UumIbe2Ut65kBL3baOdItpxihky5JOVsTIwGXdigYIO9JPUei6uO6HmZp
 YN+TYqstgKmL4eQUXsxF9cnGs4dn56tmay/zZtlbBYsMQ4WaPdCwFIRVO
 POVR9tsV5tlZIuzRKaUsRtanqFqX+5SCOyZMbGWUdkwjgDo4iJFeI6I8L
 Pd7Hm9aHzvczu/yAX+j5De/4Z8OH/KDk5aDou32uxVO1Tc7Kbb6hA7IJO
 hygr+GIk48Na+MolLcxljYYwGhFIhx09NhKOiOD5mik9uzvuMyf4GXmQX Q==;
X-CSE-ConnectionGUID: kbo17VxCRKuBvKJ6IYNFIg==
X-CSE-MsgGUID: rTxI+LsHSRyZsP+D1J3zBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418729"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418729"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:39 -0800
X-CSE-ConnectionGUID: d3RLzdE2QCWbNN3z0WOowg==
X-CSE-MsgGUID: NKsx7HoIRn2cfk8QCNaxHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069269"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:37 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 02/15] drm/xe/vf: Enable VF debug logging only on supported GUC
 versions
Date: Wed, 16 Dec 2026 19:04:29 +0530
Message-ID: <20261216133426.526063-19-satyanarayana.k.v.p@intel.com>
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

VF debug logging is supported starting with GuC 70.85.0 (compatibility
version 1.48.0). Gate the feature on the GuC firmware version and keep it
disabled on older or unsupported versions.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

---
V1 -> V2:
- Moved xe_sriov_vf_debug_log_supported() to gt level from device level
(Daniele).
- Updated xe_gt_sriov_vf_debug_log_supported() function (Daniele).
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 18 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  2 ++
 drivers/gpu/drm/xe/xe_guc.c         |  4 ++++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index f28af714e784..1f816e33ac14 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -1694,3 +1694,21 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt)
 
 	return atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
 }
+
+/**
+ * xe_gt_sriov_vf_debug_log_supported - Check if debug logging is supported for VF
+ * @gt: the &xe_gt instance to check
+ *
+ * VF debug log support is available starting from GuC compatible version 1.48.0.
+ *
+ * Return: true if debug logging is supported, false otherwise.
+ */
+bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
+{
+	struct xe_uc_fw_version guc_version;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
+	return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
index 89226420884a..1f4518858678 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
@@ -44,4 +44,6 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, struct drm_printer *p);
 int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
 int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
 
+bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 220103877413..43076e9c5f89 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -835,6 +835,10 @@ int xe_guc_init(struct xe_guc *guc)
 		ret = xe_guc_ct_init(&guc->ct);
 		if (ret)
 			goto out;
+
+		if (!xe_gt_sriov_vf_debug_log_supported(gt))
+			xe_gt_warn(gt, "VF debug logging is only supported >= 1.48.0 compatibility version\n");
+
 		return 0;
 	}
 
-- 
2.53.0

