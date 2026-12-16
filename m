Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A554606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fnCZbzpp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F9C71128F1;
	Wed, 16 Dec 2026 13:35:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E4AA10E972
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428103; x=1828964103;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yE3EQJYLs3Pwn0sTYmSMgv7JKlNk3DcgIAykzK9b6h4=;
 b=fnCZbzppJ7nl3wQsXdjha5cIUbPlEu9a/D4eY196MDvlSvmacBwi29kA
 MzHtFi7a/Y+1p9dk7jyxUJJBw/ZvnghEw2/DOVs3JSjlkT6a0DwWjFeJ/
 JsaznvIunKVtn1TZCxwFiaQ5QwkZYQmvHMMgCRr//5POVjwheFNJ+TSST
 BNjBYfIbFlWNprFnQ5STQVWkCRAksEvtBMFw1xQ5RDGFywEVcFRM2GEue
 RpqYEYwjchP0IU7vSvIvUuklpdJdFXuE2ykMqmWj30b4i2olcrQNpz+Tp
 JlBXoAQa+bEHMfki/9lt5h0hmxVnxOojH+gEJH+Fk7GbEq7dRPneeA9AZ A==;
X-CSE-ConnectionGUID: FeJSwjleT3q1rSMJQM6S+A==
X-CSE-MsgGUID: ArTwroKOQdi9icL7QfMmdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418774"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418774"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:35:03 -0800
X-CSE-ConnectionGUID: pqcD8L//ROCO2HlGVOjw1A==
X-CSE-MsgGUID: B+X3akkOQzC2ybUgZyFygw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069404"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:35:01 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 14/15] drm/xe/guc: Allow VF to process error state from captured
 list
Date: Wed, 16 Dec 2026 19:04:41 +0530
Message-ID: <20261216133426.526063-31-satyanarayana.k.v.p@intel.com>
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

Starting with GuC 70.85.0 (VF compatibility version 1.48.0), a VF can
be given access to its own debug state capture buffers. Allow VF to
process the captured data and show MMIO data in the devcoredump.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>

---
V1 -> V2:
- New commit.
---
 drivers/gpu/drm/xe/xe_guc_capture.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index ea47aa3ee35c..80c3cb3ef482 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -2073,9 +2073,6 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
 	if (!xe_device_uc_enabled(xe))
 		return NULL;
 
-	if (IS_SRIOV_VF(xe))
-		return NULL;
-
 	ss = &xe->devcoredump.snapshot;
 	if (ss->matched_node && ss->matched_node->source == XE_ENGINE_CAPTURE_SOURCE_GUC)
 		return ss->matched_node;
@@ -2128,9 +2125,6 @@ xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q)
 	enum xe_hw_engine_id id;
 	u32 adj_logical_mask = q->logical_mask;
 
-	if (IS_SRIOV_VF(xe))
-		return;
-
 	for_each_hw_engine(hwe, q->gt, id) {
 		if (hwe->class != q->hwe->class ||
 		    !(BIT(hwe->logical_instance) & adj_logical_mask)) {
-- 
2.53.0

