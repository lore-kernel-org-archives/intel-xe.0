Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E56606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 07:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYvcllbN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B61B10F311;
	Mon, 14 Dec 2026 07:49:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87F0510F2CC
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 07:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797234586; x=1828770586;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=P/aLbK3QD29eMgi/0Kp7wEYyia5RLBnh3nUZ6JIn5TY=;
 b=AYvcllbN+zcPY6vjsTdbtUdYQ9apEpxM6P9YDzoKu4LOykT3iHJsWX7L
 kQS9e+Ctg9iPPMzEV4WGuAOkx24pMm7AdEIF5YTI4M8Fn37vpMVwnaUmI
 UZyb0tS/3I9Uw7aZHeXJ4pt2m0NU4/FDghPlokzEEqKDgojrT0nLa6kqE
 5//85YtibKn2FnSfPQmhsO5eP/eMfYhD2eF96aBM+Mofowhw0PaBVAAZq
 771seMsZJqWX4wpxqXRNaMRw0RO+LysHkB0T+TKm/LR2+iCAf6QBm8aq3
 FSjqyxBzM/mBS43g96/AvSyG9qRCq4GFvVCInF9/uYZWZxDrraOTceqXi g==;
X-CSE-ConnectionGUID: zJjnvdVKT+moyIS76B1FRg==
X-CSE-MsgGUID: aHnWOVJNToK/kz+t/968MA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6168178"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6168178"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:49:46 -0800
X-CSE-ConnectionGUID: fKc3cDmGTQGANRVwFgxGhQ==
X-CSE-MsgGUID: VHGubsWTTruV6ckjVTen2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16457004"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa004.fm.intel.com with ESMTP; 13 Dec 2026 23:49:43 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v3 2/6] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
Date: Mon, 14 Dec 2026 13:24:39 +0530
Message-ID: <20261214075436.4095065-10-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
References: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an OA stream with DRM_XE_OA_PROPERTY_NO_PREEMPT is disabled, the
exec queue's timeslice and preempt timeout are restored from the engine
class. A non-LR exec queue has its preempt timeout clamped below its job
timeout at creation, so this overwrites the clamped value and lets the
context hold off other queues' jobs until their TDR fires.

Save the exec queue's own values when the stream is opened and restore
those instead.

v2:
- Save the values once at stream init, so a failed restore can't make a
  later enable save 0 over them (Sashiko)
- Add Fixes tag (Sashiko)

Fixes: 406d058dc323 ("drm/xe/oa/uapi: Allow preemption to be disabled on the stream exec queue")
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_oa.c       | 10 ++++++++--
 drivers/gpu/drm/xe/xe_oa_types.h |  6 ++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
index 2b88f3fa210d..081ff077ab45 100644
--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -1599,8 +1599,8 @@ static int xe_oa_enable_preempt_timeslice(struct xe_oa_stream *stream)
 	int ret1, ret2;
 
 	/* Best effort recovery: try to revert both to original, irrespective of error */
-	ret1 = q->ops->set_timeslice(q, stream->hwe->eclass->sched_props.timeslice_us);
-	ret2 = q->ops->set_preempt_timeout(q, stream->hwe->eclass->sched_props.preempt_timeout_us);
+	ret1 = q->ops->set_timeslice(q, stream->saved_timeslice_us);
+	ret2 = q->ops->set_preempt_timeout(q, stream->saved_preempt_timeout_us);
 	if (ret1 || ret2)
 		goto err;
 	return 0;
@@ -1956,6 +1956,12 @@ static int xe_oa_stream_init(struct xe_oa_stream *stream,
 	stream->periodic = param->period_exponent >= 0;
 	stream->period_exponent = param->period_exponent;
 	stream->no_preempt = param->no_preempt;
+	if (stream->no_preempt) {
+		/* Restored on disable, the queue's values may differ from the engine class */
+		stream->saved_timeslice_us = stream->exec_q->sched_props.timeslice_us;
+		stream->saved_preempt_timeout_us =
+			stream->exec_q->sched_props.preempt_timeout_us;
+	}
 	stream->wait_num_reports = param->wait_num_reports;
 
 	stream->xef = xe_file_get(param->xef);
diff --git a/drivers/gpu/drm/xe/xe_oa_types.h b/drivers/gpu/drm/xe/xe_oa_types.h
index e60a90bae1c6..66cad72e278e 100644
--- a/drivers/gpu/drm/xe/xe_oa_types.h
+++ b/drivers/gpu/drm/xe/xe_oa_types.h
@@ -253,6 +253,12 @@ struct xe_oa_stream {
 	/** @no_preempt: Whether preemption and timeslicing is disabled for stream exec_q */
 	u32 no_preempt;
 
+	/** @saved_timeslice_us: exec_q timeslice restored when no_preempt is lifted */
+	u32 saved_timeslice_us;
+
+	/** @saved_preempt_timeout_us: exec_q preempt timeout restored when no_preempt is lifted */
+	u32 saved_preempt_timeout_us;
+
 	/** @xef: xe_file with which the stream was opened */
 	struct xe_file *xef;
 
-- 
2.43.0

