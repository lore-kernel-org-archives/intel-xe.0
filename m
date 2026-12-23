Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0A1606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EuMwXkez
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61EAD10E801;
	Wed, 23 Dec 2026 11:22:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1130810E2E6
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024953; x=1829560953;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/ObdawinUZu+dm4ARI/e1v7fakraOPfkHeL5Qi/u4z8=;
 b=EuMwXkezPggt8Mj2Z/HDW46/h5E4Gswzcz8upZqSu0bgGL/BBtj/Qizr
 jef5RlVuKF27BFiaPGXBWfk4MVFMmKhUmFccnVds9d6hwFRucZ880jkSd
 VEzGvpN2oI2bnWyVAP4sA/zMkPSqfWsEGEnyznI0JfHS9+DE4HG4fPJDM
 +jmM6DAfU+BoRDf4TiguHtzY1xx9J+gWnd4ngfhkz87qSytO0TI2hMb5d
 6iEM6gYZEkduENAx4F7KyqCQ+Txc3/ruV4MPKb2Yr+Cmceg2kxk/3JUKV
 0WGqAyhtCQn/O0FhNgqvSYVXz0gIn8CrTk6xXZZKAF4SamJOe6RVzLUCW g==;
X-CSE-ConnectionGUID: lUr42d5DQmawjQUCBaa9yg==
X-CSE-MsgGUID: d4rpVaj/R6WQSvFkr13snA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179117"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179117"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:27 -0800
X-CSE-ConnectionGUID: BiXeP44XR56OHdOB+HIqpQ==
X-CSE-MsgGUID: JhP1/tSXRH6LLA1s/BpkOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215227"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:56 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 15/19] drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
Date: Wed, 23 Dec 2026 16:49:13 +0530
Message-ID: <20261223111900.1055181-36-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A VF retires the bad pages of its LMEM in its own VRAM manager, but only
the PF knows which pages are bad.

Handle VF2PF_QUERY_BAD_PAGES by returning the recorded VF PFNs for the
tile whose primary GuC relayed the request, in ascending order starting
from the requested VF PFN, in batches limited by the VF and the relay
message size, along with the number of pages above the last returned one.
Requests relayed by any other GuC are rejected.

If VRAM page offlining is not supported on the device, there are no bad
pages to report, so reply with no pages as required by the ABI.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c | 50 +++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index fba2d5e1e94c..fa3a7019de6d 100644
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
@@ -356,6 +358,51 @@ static int pf_process_runtime_query_msg(struct xe_gt *gt, u32 origin,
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
+	/* without page offlining there are no bad pages to report */
+	if (xe_device_has_vram_page_offline(xe))
+		ret = xe_gt_sriov_pf_config_query_lmem_bad_pages(gt, origin, start, limit,
+								 pfns, &remaining);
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
@@ -391,6 +438,9 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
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

