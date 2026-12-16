Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2234606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ypzvdx2Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64C9711290A;
	Wed, 16 Dec 2026 13:35:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D2851125A0
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428095; x=1828964095;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LgNuttRUBJvFrtQ2Ee375XRslSXrT3liRS7o06+FULg=;
 b=Ypzvdx2YDLjRFj9lmMoNdYFQLjwTUlTo6kV4hCe3g+MkAwX9ZmJ0Z3il
 7Y9tQf3J+ssAb/lGwiwFzhW/4sqagUL/lHyxj6opxKvN2Sic1K0r27l5x
 3vk12czCUCzP6chQFvQMQtgOjTdDLEQdpXO+pIkH8kR+uDG2xgTqv4biW
 Ue5SP3a4xxhYfD168Do2JO+fLGMNF5GuRlbcm8YM1NujUUH1DOnCLvXaz
 WONhmEho80rSvGFNMeiDSnV1mz3Xg/7mH0J0ymWOMbjq6IxDslyqTWn+0
 GWj4kigwG5GrKk+v/uPZbIvF3pAYUz98j9gjg48xLFUXawvDywoVVdTeW A==;
X-CSE-ConnectionGUID: rtqi1XiaTSC7+BoBxPnuwQ==
X-CSE-MsgGUID: WhPHgNlvR/yO0gJI0JI5Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418756"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418756"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:55 -0800
X-CSE-ConnectionGUID: jW+7uw1hRXG96N3CT4jxNQ==
X-CSE-MsgGUID: gYp21cP4Sl2S19tXPq9/Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069384"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:53 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 10/15] drm/xe/pf: Handle VF debug error state capture during
 save/restore
Date: Wed, 16 Dec 2026 19:04:37 +0530
Message-ID: <20261216133426.526063-27-satyanarayana.k.v.p@intel.com>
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

Include the per-VF debug error state capture setting in the VF
provisioning state that is saved and restored. The KLV is emitted
by default when VFs are provisioned so blobs saved without it keep
restoring with error capture disabled.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>

---
V1 -> V2:
- New commit.
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 34 +++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index b4ac5b145465..7bf1f288f74f 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -375,9 +375,30 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg, const struct xe_gt_sriov_co
 		cfg[n++] = 1;
 	}
 
+	cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_DEBUG_STATE_CAPTURE_ENABLE);
+	cfg[n++] = config->debug_error_capture;
+
 	return n;
 }
 
+static u32 pf_push_vf_debug_error_capture(struct xe_gt *gt, u32 *cfg, u32 num_dwords)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	int n;
+
+	xe_gt_assert(gt, IS_SRIOV_PF(xe));
+
+	if (!xe_gt_sriov_pf_debug_log_supported(gt))
+		return num_dwords;
+
+	for (n = 1; n <= xe_sriov_pf_get_totalvfs(xe); n++) {
+		cfg[num_dwords++] = PREP_GUC_KLV_TAG(VF_CFG_DEBUG_STATE_CAPTURE_ENABLE);
+		cfg[num_dwords++] = true;
+	}
+
+	return num_dwords;
+}
+
 static int pf_push_full_vf_config(struct xe_gt *gt, unsigned int vfid)
 {
 	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
@@ -416,6 +437,9 @@ static int pf_push_full_vf_config(struct xe_gt *gt, unsigned int vfid)
 
 		/* fake PF GGTT config covers full GGTT range except reserved WOPCM */
 		num_dwords += encode_ggtt(cfg + num_dwords, ggtt_start, ggtt_size, true);
+
+		/* Enable debug error state capture for all VFs */
+		pf_push_vf_debug_error_capture(gt, cfg, num_dwords);
 	}
 
 	num_klvs = xe_guc_klv_count(cfg, num_dwords);
@@ -3282,7 +3306,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, unsigned int vfid)
 
 	/* also check optional EQ/PT/PRIO */
 	valid_any = valid_any || pf_non_default_sched(gt, vfid) ||
-		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
+		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid) ||
+		xe_gt_sriov_pf_config_get_error_capture_locked(gt, vfid);
 
 	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
 }
@@ -3389,6 +3414,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *gt, unsigned int vfid,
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
-- 
2.53.0

