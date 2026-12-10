Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9FA606A327
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DKtjV6ss
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60A8310E02F;
	Thu, 10 Dec 2026 11:58:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2EA410E8A4
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796903919; x=1828439919;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=inRLFEM2E1ARTKD8EPlg7n0VGcR2l8leBxXFs8m87GY=;
 b=DKtjV6ss28OgLaxOjmLifUgj76wq69lDdrFDhkKRdGZjlDHpQbVG4KT/
 5c/2CNd0OtCS3v0sgG5eNRhd9qeV62p+AQRLyWGTCzENFNsHCRDr89X15
 GTGkvMpzQJL2j2l0NNI5Cau9gW07D9ZIMB1mbkTggAN5afNsC14fThsBG
 u1LH08honTaa/3N9u/nQQ6+mgj5DY6dw8F1L+6RSRgf1KVhJGHkZMCEbh
 6o3FjQUl+xEC/NcYCEbypo4yhdAhDOjKkZlBifmpZQg+F3+slCBu5U+jk
 3n0Iy/Q1LfqbQ/M7sVVkESrIjrwHhr1vs/FAGozUlyrMTwVxoDkQ/bGgD w==;
X-CSE-ConnectionGUID: YDiD52ePTL+hu/ViNBBVaw==
X-CSE-MsgGUID: Xc5cwrCORV+gnUhu4VCukw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5771905"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5771905"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:58:38 -0800
X-CSE-ConnectionGUID: Aq/bRzGjTcej4f0ZsQz2Gw==
X-CSE-MsgGUID: cioeaFz3QJeTFAU20Iw3jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17217236"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa012.fm.intel.com with ESMTP; 10 Dec 2026 03:58:36 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v2 2/6] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
Date: Thu, 10 Dec 2026 17:33:34 +0530
Message-ID: <20261210120331.3741808-10-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Save the exec queue's own values before disabling preemption and
timeslicing, and restore those instead.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_oa.c       | 8 ++++++--
 drivers/gpu/drm/xe/xe_oa_types.h | 6 ++++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
index 2b88f3fa210d..5eaf6fb0ad72 100644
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
@@ -1614,6 +1614,10 @@ static int xe_oa_disable_preempt_timeslice(struct xe_oa_stream *stream)
 	struct xe_exec_queue *q = stream->exec_q;
 	int ret;
 
+	/* Restore the queue's own values, which may differ from the engine class */
+	stream->saved_timeslice_us = q->sched_props.timeslice_us;
+	stream->saved_preempt_timeout_us = q->sched_props.preempt_timeout_us;
+
 	/* Setting values to 0 will disable timeslice and preempt_timeout */
 	ret = q->ops->set_timeslice(q, 0);
 	if (ret)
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

