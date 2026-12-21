Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB11606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lhdSQ50h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C238810E8F8;
	Mon, 21 Dec 2026 10:00:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C6A910E8C5
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847228; x=1829383228;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6jPAXbn/6/Ugt2oR92sjg6cbaoAXautskO9GwoEnolc=;
 b=lhdSQ50hPOJtjqblUZXsJxTttwpsbf6fc0KUAB0I3tOJTSUI7vmgIusl
 zM9BjIvAfuKkBnIOA7FFlH0qMnSegQslR9Tzm+m/8nH/xFxtfvLVj7Ufl
 wZ4EIGEn9NnBv4cLbGl1rnw1/bWxqCV/dXZ1kvl4X6ggNdaealnofnEBc
 g47H20EYbnaFbGNOWXERdCPbCPpaT1OyKBt2JOBYJlJSpqhBPSttHKXLH
 gU/gOu5NzyayNEsMp31xuGdUUiyCQKrTghLz65/aK3pek4CVTtg4tVXzh
 6TxJfMVz1XdXadHQVLNkfDeDDTQftpjywB6M3HK3ACRzSsEWyW7kxiTW8 Q==;
X-CSE-ConnectionGUID: lElR5IogSMCcC7qIGZWhIg==
X-CSE-MsgGUID: laQiwancRkSelWUPjbD4qA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932295"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932295"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:28 -0800
X-CSE-ConnectionGUID: 7DtayZ25QB6/tcSjpDXZXw==
X-CSE-MsgGUID: sjsD9NpfQfudr9Es/PdHZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18595067"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:26 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 2/6] drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
Date: Mon, 21 Dec 2026 15:30:07 +0530
Message-ID: <20261221100005.980988-10-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261221100005.980988-8-tejas.upadhyay@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A VF retires the bad pages of its LMEM in its own VRAM manager, but only
the PF knows which pages are bad.

Handle VF2PF_QUERY_BAD_PAGES by returning the recorded VF PFNs for the
tile whose primary GuC relayed the request, in batches limited by the VF
and the relay message size, along with the number of entries left for
the next request. Requests relayed by any other GuC are rejected.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index fba2d5e1e94c..f9e9ffd3e7b5 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
@@ -11,8 +11,10 @@
 #include "regs/xe_guc_regs.h"
 
 #include "xe_assert.h"
+#include "xe_gt.h"
 #include "xe_mmio.h"
 #include "xe_gt_sriov_printk.h"
+#include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_service.h"
 #include "xe_gt_sriov_pf_service_types.h"
 #include "xe_guc_ct.h"
@@ -356,6 +358,52 @@ static int pf_process_runtime_query_msg(struct xe_gt *gt, u32 origin,
 	return VF2PF_QUERY_RUNTIME_RESPONSE_MSG_MIN_LEN + ret * hxg_sizeof(struct reg_data);
 }
 
+/* Return: length of the response message or a negative error code on failure. */
+static int pf_process_bad_pages_query_msg(struct xe_gt *gt, u32 origin,
+					  const u32 *msg, u32 msg_len, u32 *response, u32 resp_size)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
+	u32 limit, start, max_count;
+	u32 remaining = 0;
+	int ret = 0;
+
+	/* this action is available from ABI 1.1 */
+	if (!xe_sriov_pf_service_is_negotiated(xe, origin, 1, 1))
+		return -EACCES;
+
+	if (unlikely(msg_len > VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN))
+		return -EMSGSIZE;
+	if (unlikely(msg_len < VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN))
+		return -EPROTO;
+	if (unlikely(resp_size < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
+		return -EINVAL;
+
+	/* the query shall be relayed by the primary GuC of the tile */
+	if (unlikely(!xe_gt_is_main_type(gt)))
+		return -EPROTO;
+
+	limit = FIELD_GET(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, msg[0]);
+	start = FIELD_GET(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, msg[1]);
+
+	resp_size = min_t(u32, resp_size, VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN);
+	max_count = resp_size - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
+	limit = limit == VF2PF_QUERY_BAD_PAGES_NO_LIMIT ? max_count : min_t(u32, max_count, limit);
+
+	if (IS_DGFX(xe))
+		ret = xe_gt_sriov_pf_config_query_lmem_bad_pages(gt, origin, start, limit,
+								 pfns, &remaining);
+	if (ret < 0)
+		return ret;
+
+	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
+		      FIELD_PREP(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, ret);
+	response[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, remaining);
+
+	return VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + ret;
+}
+
 /**
  * xe_gt_sriov_pf_service_process_request - Service GT level SR-IOV request message from the VF.
  * @gt: the &xe_gt that provides the service
@@ -391,6 +439,9 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
 	case GUC_RELAY_ACTION_VF2PF_QUERY_RUNTIME:
 		ret = pf_process_runtime_query_msg(gt, origin, msg, msg_len, response, resp_size);
 		break;
+	case GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES:
+		ret = pf_process_bad_pages_query_msg(gt, origin, msg, msg_len, response, resp_size);
+		break;
 	default:
 		ret = -EOPNOTSUPP;
 		break;
-- 
2.52.0

