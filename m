Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2575B606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDrB3t4l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D61D71128D3;
	Wed, 16 Dec 2026 13:34:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D5DE10E19E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428087; x=1828964087;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=r88M09+PyoKo2aUH7eLOb/pqaGiAFYCu6AhwBe25ZA4=;
 b=iDrB3t4l9iHFpeTEFYvZoTrjoZtYF3bMbOjvvU6AbBNSEkWl7fXziRr9
 GMVqRskJe5NMZm2tNkfuJ1LK4tsnrJwHCGf0OC0m4G3RM5WI7fv3GJ9Zz
 5abzizMqL8/onFSrUp/BOZjpiTZC8kTkR8M2VZwOcznENespNdlUNeiNP
 igbbAM7JMZHRWuheiuS3FjYfUSWzeNUJVHsrcJsiAz9/qXbUhrL9VwNI8
 ZC8gLaKEfGuQUXldoIFgV/O+uTXPqoqXj+c0pKlr1y2sLlDPGemVMtrYy
 eofynocGDVHNcTHUM/WSsKfXMF9YNuuYs1VRfBTiGKlefyZtVxPiYU6+q w==;
X-CSE-ConnectionGUID: OIbFk7GCTiKWuetXNoygEQ==
X-CSE-MsgGUID: +tTvZ4hnSLOYhjwYdtctDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418742"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418742"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:47 -0800
X-CSE-ConnectionGUID: RKZ+xwuBRRyVgXpI86cRJA==
X-CSE-MsgGUID: e+SJ+JG+QsGrn+zS4uCfBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069351"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:45 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 06/15] drm/xe/pf: Handle VF GuC debug log feature during
 save/restore
Date: Wed, 16 Dec 2026 19:04:33 +0530
Message-ID: <20261216133426.526063-23-satyanarayana.k.v.p@intel.com>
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

Include the per-VF GuC log access setting in the VF provisioning
state that is saved and restored. The KLV is only emitted when the
feature is enabled, so blobs saved without it keep restoring with
debug logging disabled.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>

---
V1 -> V2:
- New commit.
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 5058b22f3873..7b32cd01430d 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -370,6 +370,11 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg, const struct xe_gt_sriov_co
 	MAKE_XE_GUC_KLV_THRESHOLDS_SET(encode_threshold_config);
 #undef encode_threshold_config
 
+	if (config->debug_log) {
+		cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_GUC_LOG_ENABLE);
+		cfg[n++] = 1;
+	}
+
 	return n;
 }
 
@@ -3228,7 +3233,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, unsigned int vfid)
 	}
 
 	/* also check optional EQ/PT/PRIO */
-	valid_any = valid_any || pf_non_default_sched(gt, vfid);
+	valid_any = valid_any || pf_non_default_sched(gt, vfid) ||
+		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
 
 	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
 }
@@ -3328,6 +3334,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *gt, unsigned int vfid,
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
-- 
2.53.0

