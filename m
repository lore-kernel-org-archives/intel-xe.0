Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5000606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=Q0je/h1p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A6F210E736;
	Thu,  3 Dec 2026 13:23:13 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C5A31124E5
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 20:52:01 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so12524905f8f.0
 for <intel-xe@lists.freedesktop.org>; Wed, 02 Dec 2026 12:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=hlavki.eu; s=google; t=1796244719; x=1796849519; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eRv+h/AWKLq+4PaMZFGznbYPEpeBGSlsdssXClKJ5IM=;
 b=Q0je/h1plK/JrVqxC8vy5yf8NfEGwKQQuKxnbAD5+OKalQuokePpaIyuQE5rpT/qlR
 3EW5cwoVEX4lIpE60ptpzEBlfhgJFliPxtemGOEOV+kokvcE/FJI2ldd0MW65VMC0fe0
 0IZ5XHbc8gEvQ2YwJHGb+K5wZNtxM0etFO5nlCc9d2ptLm4wDnNE1lQ65/5SvG4B9Of6
 Fe9v0wBDtjcj5349KgKV1G0IaweYetOTuCpWmw04pVYL+Z5nZvED5cgXQd4VbabBVZkI
 J377lxmATusghv+KaWKMwClcGfvCgxCbXNbHVJkALSx9ZJhsPUK3TOjtgGbDqn8FsR95
 PFcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244719; x=1796849519;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eRv+h/AWKLq+4PaMZFGznbYPEpeBGSlsdssXClKJ5IM=;
 b=V62+B3YTnrEeM8QnRWUNjNx5air1fYPLgFHw3eBco0JfhBg6mZrbpwDGXZEN1IsXBo
 cLV27ONXwqcjNU4DqA421usWe0nSq2NGKLq3TT9cKgKuguVmtV7LL2D+RsOac4Dbsqsq
 NJr1aH+jFyoGhpmQumsCTJmk5Ad+GWyqGERrrI/gnGSPL79Sw+C6cH212GVnu5YTsNNH
 sMCTw6dft7F3ahgi08S5Yqh3Rm7Lv6q6STf4CLn7nsiSVi59IkGrgPOcmL/xb9Jyjc7J
 fwQ06WU2L089wefhc4HYIQVHZrxJq4rxzq/fwvzhTEi7crWPlcw+DGE4IiE/RXrwvdS4
 ktMQ==
X-Gm-Message-State: APuU4Z931cYwHBfybg/sbeO4CpDAoeSa9Sf9qMqT3dKynDjw1/GqlT0Y
 /5EZII37jX4UpQTBZqqFVQGN38INLnknN1yfY+wcbPzOTzMkdEyeC8JVKueeZA4nsMkjIKglXV6
 4jZqHvQo=
X-Gm-Gg: AZFdTZcrURIXc1sngmZfOqrCC9TQ0G4kP1z5HsHPluXiIrEoo+ZYl05/sDKN/5ehrQT
 LAhnkbfpyLm8YLlmn6B1rw++anjpYxqHUlpLwzBkAPTSQDeOYvIl1qDTiuIILRYz8oNrUN/Q1r6
 IOQZbhAcPdei7GnhhoyEHB/meBcuXwFj3wW1LDUSqIbvOREDx1KEorJ5vRV1BsYvmdIpoZt0QGG
 EG+R1rYcpIFEBx6IGWFqdRJQj7cYQS9Zm9eon3gD1I6bjfI/pQdStSS4zjW5GGZO+VtRUBzvvB8
 T/IOU5/LMaN4n2x+/01M9BXie6c5iiI04hB1sPXXS5oFGiyS9vB2MkMF41Ezow8IIp2tB3iq5A3
 4yWAxg0IvvRLbabw1SZo1zzggI3ac4iven2afqz1ODjlEeuD0k4N9rWed5lwKMwgy26XN26pmQn
 J1QMG6fcV1G3KogxURwi2BpJZ/MtzlrBilGkI2SThPQuZ96r+i2MaMU8Lh6J9x7INaVmRLSIvnH
 xQTR4YHb7yUUEdvO2LnmDLZmh4bs0eTqo8Zv0bjPjtwJP3GtOsu4wn2+iLIGnJAps/HdzS1Zpsy
 2i/AIDBg9J6llvzzc9HR6oia8ArXZ6rFDu1TLhf05TrhmsDPNGS+gx/0+Va3L+sjTB2AAiGTq+d
 IYlpK9sixa+ySW2PjolOFYHfFLAwfig1r+omyeg8k1sRF3EMZPKFgby/bNQSr9dmvdTjLJJnqJq
 Se/Q==
X-Received: by 2002:a5d:5f42:0:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4abb9de7e00mr88496021f8f.53.1796244719475; 
 Wed, 02 Dec 2026 12:51:59 -0800 (PST)
Received: from [192.168.10.243]
 (dynamic-2a00-1028-c000-1a9b-42ca-d261-317f-1545.ipv6.o2.cz.
 [2a00:1028:c000:1a9b:42ca:d261:317f:1545])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab5ffcad11sm77116474f8f.0.2026.12.02.12.51.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:51:58 -0800 (PST)
From: Michal Hlavac <miso@hlavki.eu>
Date: Wed, 02 Dec 2026 20:51:56 +0000
Subject: [PATCH RFC 1/2] drm/xe/pmu: Release forcewake across system
 suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-xe-pmu-forcewake-rfc-v1-1-d048943a313f@hlavki.eu>
References: <20261202-xe-pmu-forcewake-rfc-v1-0-d048943a313f@hlavki.eu>
In-Reply-To: <20261202-xe-pmu-forcewake-rfc-v1-0-d048943a313f@hlavki.eu>
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org, Riana Tauro <riana.tauro@intel.com>, 
 Vinay Belgaumkar <vinay.belgaumkar@intel.com>, 
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
 Lucas De Marchi <demarchi@kernel.org>, Michal Hlavac <miso@hlavki.eu>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:23:13 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Engine activity and GT frequency events take GT forcewake when they are
created and hold it until they are destroyed, because it can't be taken
from the read callback. Nothing drops these references on system
suspend, so a monitoring tool that keeps such events open (for example
ksystemstats in KDE Plasma 6.8) leaves the GT awake for the whole
suspend. On suspend-to-idle the package then never leaves C0 and the
platform never enters S0ix.

On a Dell XPS 14 DA14260 (Panther Lake) with ksystemstats holding
engine and frequency events open, a 45 s s2idle cycle ends with
/sys/power/suspend_stats/last_hw_sleep = 0 and intel_pmc_core reports
"CPU did not enter Package C10". With this change the same cycle
reaches 44 s of hardware sleep.

Let all events on a GT share one forcewake reference instead of taking
one each, drop it at the end of xe_pm_suspend() and take it again in
xe_pm_resume().

Open events still keep the GT out of C6 while the system is running.

Fixes: c7f2b8bfca78 ("drm/xe/xe_pmu: Acquire forcewake on event init for engine events")
Fixes: 89f306dc6dfd ("drm/xe/pmu: Add GT frequency events")
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9633
Link: https://bugs.kde.org/show_bug.cgi?id=527160
Signed-off-by: Michal Hlavac <miso@hlavki.eu>
---
 drivers/gpu/drm/xe/xe_pm.c        |  13 +++--
 drivers/gpu/drm/xe/xe_pmu.c       | 117 ++++++++++++++++++++++++++++++--------
 drivers/gpu/drm/xe/xe_pmu.h       |   4 ++
 drivers/gpu/drm/xe/xe_pmu_types.h |  17 +++++-
 4 files changed, 121 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index f73f68bd4..a0e912e49 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -24,6 +24,7 @@
 #include "xe_irq.h"
 #include "xe_late_bind_fw.h"
 #include "xe_pcode.h"
+#include "xe_pmu.h"
 #include "xe_printk.h"
 #include "xe_pxp.h"
 #include "xe_sriov_vf_ccs.h"
@@ -194,10 +195,12 @@ int xe_pm_suspend(struct xe_device *xe, bool hibernate)
 	trace_xe_pm_suspend(xe, __builtin_return_address(0));
 
 	err = xe_device_suspend(xe, hibernate, false);
-	if (err)
+	if (err) {
 		drm_dbg(&xe->drm, "Device suspend failed %d\n", err);
-	else
+	} else {
+		xe_pmu_suspend(&xe->pmu);
 		drm_dbg(&xe->drm, "Device suspended\n");
+	}
 
 	xe_pm_block_end_signalling();
 	return err;
@@ -218,10 +221,12 @@ int xe_pm_resume(struct xe_device *xe)
 	trace_xe_pm_resume(xe, __builtin_return_address(0));
 
 	err = xe_device_resume(xe, false);
-	if (err)
+	if (err) {
 		drm_dbg(&xe->drm, "Device resume failed %d\n", err);
-	else
+	} else {
+		xe_pmu_resume(&xe->pmu);
 		drm_dbg(&xe->drm, "Device resumed\n");
+	}
 
 	xe_pm_block_end_signalling();
 	return err;
diff --git a/drivers/gpu/drm/xe/xe_pmu.c b/drivers/gpu/drm/xe/xe_pmu.c
index ce1b110f7..f1f3f4068 100644
--- a/drivers/gpu/drm/xe/xe_pmu.c
+++ b/drivers/gpu/drm/xe/xe_pmu.c
@@ -130,33 +130,59 @@ static bool is_gt_frequency_event(struct perf_event *event)
 	       id == XE_PMU_EVENT_GT_REQUESTED_FREQUENCY;
 }
 
-static bool event_gt_forcewake(struct perf_event *event)
+static bool event_needs_forcewake(struct perf_event *event)
+{
+	return is_engine_event(event->attr.config) || is_gt_frequency_event(event);
+}
+
+/*
+ * Forcewake can't be taken in the read callback, which runs under a raw
+ * spinlock, so it is held for as long as an event that needs it exists. All
+ * such events on a GT share one reference, which xe_pmu_suspend() drops and
+ * xe_pmu_resume() takes again.
+ */
+static bool event_gt_forcewake_get(struct perf_event *event)
 {
 	struct xe_device *xe = container_of(event->pmu, typeof(*xe), pmu.base);
-	u64 config = event->attr.config;
-	struct xe_gt *gt;
-	unsigned int *fw_ref;
+	struct xe_gt *gt = event_to_gt(event);
+	struct xe_pmu *pmu = &xe->pmu;
+	u8 id = gt->info.id;
 
-	if (!is_engine_event(config) && !is_gt_frequency_event(event))
+	if (!event_needs_forcewake(event))
 		return true;
 
-	gt = xe_device_get_gt(xe, config_to_gt_id(config));
-
-	fw_ref = kzalloc_obj(*fw_ref);
-	if (!fw_ref)
-		return false;
+	guard(mutex)(&pmu->fw_lock);
 
-	*fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_GT);
-	if (!*fw_ref) {
-		kfree(fw_ref);
-		return false;
+	if (!pmu->fw_ref[id]) {
+		pmu->fw_ref[id] = xe_force_wake_get(gt_to_fw(gt), XE_FW_GT);
+		if (!pmu->fw_ref[id])
+			return false;
 	}
 
-	event->pmu_private = fw_ref;
+	pmu->fw_count[id]++;
 
 	return true;
 }
 
+static void event_gt_forcewake_put(struct perf_event *event)
+{
+	struct xe_device *xe = container_of(event->pmu, typeof(*xe), pmu.base);
+	struct xe_gt *gt = event_to_gt(event);
+	struct xe_pmu *pmu = &xe->pmu;
+	u8 id = gt->info.id;
+
+	if (!event_needs_forcewake(event))
+		return;
+
+	guard(mutex)(&pmu->fw_lock);
+
+	if (--pmu->fw_count[id])
+		return;
+
+	xe_force_wake_put(gt_to_fw(gt), pmu->fw_ref[id]);
+	pmu->fw_ref[id] = 0;
+}
+
 static bool event_supported(struct xe_pmu *pmu, unsigned int gt_id,
 			    unsigned int id)
 {
@@ -214,15 +240,8 @@ static bool event_param_valid(struct perf_event *event)
 static void xe_pmu_event_destroy(struct perf_event *event)
 {
 	struct xe_device *xe = container_of(event->pmu, typeof(*xe), pmu.base);
-	struct xe_gt *gt;
-	unsigned int *fw_ref = event->pmu_private;
 
-	if (fw_ref) {
-		gt = xe_device_get_gt(xe, config_to_gt_id(event->attr.config));
-		xe_force_wake_put(gt_to_fw(gt), *fw_ref);
-		kfree(fw_ref);
-		event->pmu_private = NULL;
-	}
+	event_gt_forcewake_put(event);
 
 	drm_WARN_ON(&xe->drm, event->parent);
 	xe_pm_runtime_put(xe);
@@ -262,7 +281,7 @@ static int xe_pmu_event_init(struct perf_event *event)
 	if (!event->parent) {
 		drm_dev_get(&xe->drm);
 		xe_pm_runtime_get(xe);
-		if (!event_gt_forcewake(event)) {
+		if (!event_gt_forcewake_get(event)) {
 			xe_pm_runtime_put(xe);
 			drm_dev_put(&xe->drm);
 			return -EINVAL;
@@ -520,6 +539,52 @@ static void set_supported_events(struct xe_pmu *pmu)
 	}
 }
 
+/**
+ * xe_pmu_suspend() - Drop the forcewake held for PMU events
+ * @pmu: the PMU object
+ *
+ * Called on system suspend, so that events left open by userspace do not keep
+ * the GTs awake while the system sleeps.
+ */
+void xe_pmu_suspend(struct xe_pmu *pmu)
+{
+	struct xe_device *xe = container_of(pmu, typeof(*xe), pmu);
+	struct xe_gt *gt;
+	u8 id;
+
+	if (!pmu->registered)
+		return;
+
+	guard(mutex)(&pmu->fw_lock);
+
+	for_each_gt(gt, xe, id) {
+		xe_force_wake_put(gt_to_fw(gt), pmu->fw_ref[id]);
+		pmu->fw_ref[id] = 0;
+	}
+}
+
+/**
+ * xe_pmu_resume() - Take the forcewake needed by PMU events again
+ * @pmu: the PMU object
+ *
+ * Called on system resume, once the GTs are back up.
+ */
+void xe_pmu_resume(struct xe_pmu *pmu)
+{
+	struct xe_device *xe = container_of(pmu, typeof(*xe), pmu);
+	struct xe_gt *gt;
+	u8 id;
+
+	if (!pmu->registered)
+		return;
+
+	guard(mutex)(&pmu->fw_lock);
+
+	for_each_gt(gt, xe, id)
+		if (pmu->fw_count[id])
+			pmu->fw_ref[id] = xe_force_wake_get(gt_to_fw(gt), XE_FW_GT);
+}
+
 /**
  * xe_pmu_unregister() - Remove/cleanup PMU registration
  * @arg: Ptr to pmu
@@ -555,11 +620,13 @@ int xe_pmu_register(struct xe_pmu *pmu)
 	int ret = -ENOMEM;
 	char *name;
 
-	BUILD_BUG_ON(XE_MAX_GT_PER_TILE != XE_PMU_MAX_GT);
+	BUILD_BUG_ON(XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE != XE_PMU_MAX_GT);
 
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
+	mutex_init(&pmu->fw_lock);
+
 	name = kasprintf(GFP_KERNEL, "xe_%s",
 			 dev_name(xe->drm.dev));
 	if (!name)
diff --git a/drivers/gpu/drm/xe/xe_pmu.h b/drivers/gpu/drm/xe/xe_pmu.h
index 60c37126f..912e033c1 100644
--- a/drivers/gpu/drm/xe/xe_pmu.h
+++ b/drivers/gpu/drm/xe/xe_pmu.h
@@ -10,8 +10,12 @@
 
 #if IS_ENABLED(CONFIG_PERF_EVENTS)
 int xe_pmu_register(struct xe_pmu *pmu);
+void xe_pmu_suspend(struct xe_pmu *pmu);
+void xe_pmu_resume(struct xe_pmu *pmu);
 #else
 static inline int xe_pmu_register(struct xe_pmu *pmu) { return 0; }
+static inline void xe_pmu_suspend(struct xe_pmu *pmu) {}
+static inline void xe_pmu_resume(struct xe_pmu *pmu) {}
 #endif
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_pmu_types.h b/drivers/gpu/drm/xe/xe_pmu_types.h
index f5ba4d566..5a38cdf3c 100644
--- a/drivers/gpu/drm/xe/xe_pmu_types.h
+++ b/drivers/gpu/drm/xe/xe_pmu_types.h
@@ -6,10 +6,12 @@
 #ifndef _XE_PMU_TYPES_H_
 #define _XE_PMU_TYPES_H_
 
+#include <linux/mutex_types.h>
 #include <linux/perf_event.h>
 #include <linux/spinlock_types.h>
 
-#define XE_PMU_MAX_GT 2
+/* XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE */
+#define XE_PMU_MAX_GT 4
 
 /**
  * struct xe_pmu - PMU related data per Xe device
@@ -34,6 +36,19 @@ struct xe_pmu {
 	 * @supported_events: Bitmap of supported events, indexed by event id
 	 */
 	u64 supported_events;
+	/**
+	 * @fw_lock: Protects @fw_count and @fw_ref.
+	 */
+	struct mutex fw_lock;
+	/**
+	 * @fw_count: Number of events that need forcewake, per GT.
+	 */
+	unsigned int fw_count[XE_PMU_MAX_GT];
+	/**
+	 * @fw_ref: Forcewake reference shared by those events, per GT. Zero
+	 * while the device is suspended.
+	 */
+	unsigned int fw_ref[XE_PMU_MAX_GT];
 };
 
 #endif

-- 
2.56.1

