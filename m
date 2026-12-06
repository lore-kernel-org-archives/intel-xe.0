Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F754606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UNqUQPAy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4603610E860;
	Sun,  6 Dec 2026 10:27:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B61E10E860
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796552827; x=1828088827;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ALevBolnc4n52gO0oR1sn7MtcwM4mnjNis1KXI3gG0k=;
 b=UNqUQPAydLnL1P7dOajQGxkAUuG+ABUnK9DZ452Cz0RRxbM1znFBJfib
 oUvx3mBWMDLeA+LLkaQt5PWGCTA1ChajByy3GTT2QtxRLijNA3AYN7c8T
 lxMsmmjTnGAx3dJ6/zo5SZr4jM25hRnIyl1YiJoMxRct+S+vwS5/QDu5f
 TR2V5YOUTJVi3NtqCtL6T/z4YU/qJ91XKN/mZmgfjVjhYh5mbVT+aRMen
 3RKhvhQhLTCaAntjDXSYhqXqBFdK+I+8AzxodXhw38dfz9sw++TsUCsWv
 gQqwYwdXPz7oVWOO2vsceNJOHNzM7mZhUCWemZ/MVsRYYm1GDKqiJaFZo A==;
X-CSE-ConnectionGUID: HzYD+fekRdO24p/cUVZkiw==
X-CSE-MsgGUID: NpD2pMmNTce6tzhQF+zu3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5483118"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5483118"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:07 -0800
X-CSE-ConnectionGUID: DkAXdkJGSbeVqUCCpQND+Q==
X-CSE-MsgGUID: GqyhNvprSoWT/cwxCHq9Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14665643"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:06 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 lukasz.laguna@intel.com
Subject: [RFC 5/6] drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
Date: Sun,  6 Dec 2026 15:56:51 +0530
Message-ID: <20261206102648.274371-13-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261206102648.274371-8-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Laguna <lukasz.laguna@intel.com>

---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c | 53 +++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index fba2d5e1e94c..8df1aade44a4 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
@@ -13,6 +13,7 @@
 #include "xe_assert.h"
 #include "xe_mmio.h"
 #include "xe_gt_sriov_printk.h"
+#include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_service.h"
 #include "xe_gt_sriov_pf_service_types.h"
 #include "xe_guc_ct.h"
@@ -356,6 +357,55 @@ static int pf_process_runtime_query_msg(struct xe_gt *gt, u32 origin,
 	return VF2PF_QUERY_RUNTIME_RESPONSE_MSG_MIN_LEN + ret * hxg_sizeof(struct reg_data);
 }
 
+/* Return: length of the response message or a negative error code on failure. */
+static int pf_process_bad_pages_query_msg(struct xe_gt *gt, u32 origin,
+					  const u32 *msg, u32 msg_len, u32 *response, u32 resp_size)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
+	u32 limit, start, tile_id, max_count;
+	u32 remaining = 0;
+	struct xe_tile *tile;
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
+	limit = FIELD_GET(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, msg[0]);
+	tile_id = FIELD_GET(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_TILE, msg[1]);
+	start = FIELD_GET(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, msg[1]);
+
+	if (unlikely(tile_id >= xe->info.tile_count))
+		return -EINVAL;
+
+	tile = &xe->tiles[tile_id];
+
+	resp_size = min_t(u32, resp_size, VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN);
+	max_count = resp_size - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
+	limit = limit == VF2PF_QUERY_BAD_PAGES_NO_LIMIT ? max_count : min_t(u32, max_count, limit);
+
+	if (IS_DGFX(xe))
+		ret = xe_gt_sriov_pf_config_query_lmem_bad_pages(tile->primary_gt, origin,
+								 start, limit, pfns, &remaining);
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
@@ -391,6 +441,9 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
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

