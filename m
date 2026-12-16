Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58134606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 02:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VB5L+gmd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E0D710E382;
	Wed, 16 Dec 2026 02:56:56 +0000 (UTC)
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED2FA10E382
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 02:56:47 +0000 (UTC)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-139b62317d0so3691295c88.0
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 18:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797389807; x=1797994607;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oKpqF8u6bGu9Me8LAeDBURg0Kz4l/neNsHoCBII15Hs=;
 b=VB5L+gmdbZafv4cvPgQD8/4yZzKBk7HtP3EdnfmSuhTi7AQ5yGDk0KltG0XTBg5kwj
 IhovtV4EHX7Yk155obkIPbL8PH5bl7ATl9E2RJ/XNbh4BMhlagBJezYxJLg0KUgxY+eF
 tXyuhkaInrOL9sSMa/mQQmVmeeU5L/swLQe9y94E6Vmx2xumOaADLsQsSI/AX82+G22C
 oU8enzeTc7VF1YkOL2QSMKyGskHXboJuR0bxf7m1QF82MOV0jI0hDkw1XxUil0Dylllp
 XAlVmuoqIykCTafNwur8riKsNwtyBuxTPIqasb/rjgONlrfvzCbapPtssz5GJaytg1BA
 +SIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389807; x=1797994607;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oKpqF8u6bGu9Me8LAeDBURg0Kz4l/neNsHoCBII15Hs=;
 b=coyD6lyHnBeZKb+ib2M3Y8q5Yw9me8Gl36n7EpatViaHotK2TvXe0+uXYIojEPnGX+
 VyOPs7lIn1QfXi38M6xZmlARfiOwAdJ3wtdaLNQlr4oaR9o8FtSQXbLd2EfQGTfLfQuB
 GrY6d+cruCn71LWVqpKmWj7YkhX4nYV6aNEnYspJvRTahZfU+7sgJAuEyZOE4d5fwzyE
 bH0avjBY5HRV6e890VM5reJQBJlsPvtlpN8lfqrwKF5dX5VcsmrDrxX3bEKoqIAocgA/
 wzZ5hzltuKxacuBpxnrvwySFT+v5YbLnQ7GPaedq/40A91TQGvWLfo+grOaijVJQQwVR
 Y7kw==
X-Gm-Message-State: AB4q+uG0FkhAF9zdF1U8pxqaq2RIHtFBGi3si5/V3UHzGD/oMOUohN+3
 SBEfn/4JbuewoqrKTuRwf5Tiz0YvzljA5OGtfxAF8Uix0cOtAavDCgSIsarbzD0sytuY72F4kO9
 cUBjRC0I+iOin5TQFBXoUxOLyV0bq/4nOcvdPYoS+khWdopAVLV4x/RvUWeKpvp5O/cKRqFlntQ
 kwRHoKDnLfBCoHw1OmHdERpBFg2/JjjRl9U8ZgWpfyKtqT2OT7UCbV3WLZQw==
X-Received: from dldz4-n2.prod.google.com
 ([2002:a05:701b:4184:20b0:1b5:2d3d:de79])
 (user=ryanneph job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd8:10b0:1b7:7a35:50b1 with SMTP id
 a92af1059eb24-1b8ee7aa518mr729637c88.29.1797389806639; 
 Tue, 15 Dec 2026 18:56:46 -0800 (PST)
Date: Tue, 15 Dec 2026 18:56:12 -0800
In-Reply-To: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
X-Developer-Key: i=ryanneph@google.com; a=openpgp;
 fpr=10046FDF459A0F9DD68C9C04313B8636EEDD116A
X-Developer-Signature: v=1; a=openpgp-sha256; l=3522; i=ryanneph@google.com;
 h=from:subject:message-id; bh=1tEJJ2Qi2RuG41wyrwn2QCqfrIxz6C8ZGsLbnc9Ul9k=;
 b=owEBbQKS/ZANAwAKATE7hjbu3RFqAcsmYgBrIf3kEYwQMOiv0MdOuDgtusU6Oak5OsSVUgcvr
 kcTKY+4aZOJAjMEAAEKAB0WIQQQBG/fRZoPndaMnAQxO4Y27t0RagUCayH95AAKCRAxO4Y27t0R
 avyBEACkh11eXC5PixcLgcfqNNpW10SxEDgLAsvsFxy3nGkHbA8y5nwh2scB5ufR5dHBdA0o2wr
 ccBX8/QjuLpJLtPQjqqdar4kHmL+l90zjotHMdkIVtVG/MU4O8zcjXiuayQYiP0Nk37LHQY5N3t
 COeA+kg2RojPPmXjYBuA2k7c+i7/xBB+Dj1YP4fR9NEdNaZlGCmmBovlitmXJ27BeO+Rn/ewDDn
 JqFIqPfPIiDtvZ0QBItRIgqvdVdKIUj+XQKNB76IGyzmetPunVBsMd5AmikN74Tn3JytS2/rwNS
 RB+gSugU9mOWigS1S0TO98YVr+FVmPGgKPVdiy4T0KSKA4mBe6jYJkdQxsLyAMVbkkVZifnAz0g
 ZPzB1WKCDIi2SO3ldDM+9HWmhyzqdzMaCjNukJM/lPTFNgJwz1cioEVUbvVkutBlh7iaT/C+fL2
 0omp46l+7CHjHKAGGtyGoEZ1MYzWR77WojM3bIm9rSMX8tPKXtmnInJAo8iVHNp6x6ESNVBo/Hg
 Z9LZEt98FNb+Jxj1uP6MUDrhePsFMkckCZEGdcJODSEqW4JJ2wUSyMFw4UXAHwr/HsRSqPLjOOL
 PZ0EVfr07klON+t6ciEGPNv+CLYoTEf+5sIMBV5kOgAi9GJpHTuVshD/KxGXYxK/IpUxDefXcVI
 wWJc2+OPD0V9yOg==
X-Mailer: b4 0.14.3
Message-ID: <20261215-guc_log_chunk_size-v1-3-5e9ee67f0db0@google.com>
Subject: [PATCH 3/3] drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB
From: Ryan Neph <ryanneph@google.com>
To: intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>, 
 "=?utf-8?q?Thomas_Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Zhanjun Dong <zhanjun.dong@intel.com>,
 John Harrison <John.C.Harrison@Intel.com>, 
 Julia Filipchuk <julia.filipchuk@intel.com>,
 Ashutosh Dixit <ashutosh.dixit@intel.com>, 
 fnu.vishwanatha@intel.com, Ryan Neph <ryanneph@google.com>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_guc_log_snapshot_alloc() allocates GuC log snapshot buffers in
GUC_LOG_CHUNK_SIZE (SZ_2M) chunks. During GPU hang devcoredump capture,
this runs in atomic context (GFP_ATOMIC), where order-9 (2 MiB)
contiguous allocations frequently fail under memory fragmentation
because direct reclaim and compaction cannot run, resulting in lost GuC
logs in devcoredumps.

Reduce GUC_LOG_CHUNK_SIZE to SZ_16K, keeping each chunk buffer and the
snapshot->copy pointer array below PAGE_ALLOC_COSTLY_ORDER (order-3).

Add compile-time assertions ensuring GUC_LOG_CHUNK_SIZE remains large
enough for the 4 KiB GuC log state header read from snapshot->copy[0]
and stays below PAGE_ALLOC_COSTLY_ORDER. Also pass __GFP_RETRY_MAYFAIL
for non-atomic GFP_KERNEL snapshot allocations so diagnostic log
capture avoids invoking the OOM killer under severe memory pressure.

Fixes: d8ce1a977226 ("drm/xe/guc: Use a two stage dump for GuC logs and add more info")
Assisted-by: Gemini
Signed-off-by: Ryan Neph <ryanneph@google.com>
---
 drivers/gpu/drm/xe/xe_guc_log.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 78d291ff2cbc..550b16f7cfa2 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -10,6 +10,7 @@
 #include <linux/zstd.h>
 #endif
 
+#include <linux/mmzone.h>
 #include <linux/string.h>
 #include <linux/utsname.h>
 #include <drm/drm_managed.h>
@@ -26,8 +27,6 @@
 #include "xe_mmio.h"
 #include "xe_module.h"
 
-#define GUC_LOG_CHUNK_SIZE			SZ_2M
-
 /* Magic keys define */
 #define GUC_LFD_DRIVER_KEY_STREAMING		0x8086AAAA474C5346
 #define GUC_LFD_LOG_BUFFER_MARKER_2		0xDEADFEED
@@ -46,6 +45,13 @@
 #define GUC_LOG_BUFFER_STATE_HEADER_LENGTH	4096
 #define GUC_LOG_BUFFER_INIT_CONFIG		3
 
+/* Keep under PAGE_ALLOC_COSTLY_ORDER to improve reliability of guc log capture
+ * under memory fragmentation and near-OOM.
+ */
+#define GUC_LOG_CHUNK_SIZE			SZ_16K
+static_assert(GUC_LOG_CHUNK_SIZE >= GUC_LOG_BUFFER_STATE_HEADER_LENGTH);
+static_assert(GUC_LOG_CHUNK_SIZE < (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER));
+
 struct guc_log_buffer_entry_list {
 	u32 offset;
 	u32 rd_ptr;
@@ -117,11 +123,12 @@ log_to_xe(struct xe_guc_log *log)
 
 static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *log, bool atomic)
 {
+	gfp_t gfp = atomic ? GFP_ATOMIC : (GFP_KERNEL | __GFP_RETRY_MAYFAIL);
 	struct xe_guc_log_snapshot *snapshot;
 	size_t remain;
 	int i;
 
-	snapshot = kzalloc_obj(*snapshot, atomic ? GFP_ATOMIC : GFP_KERNEL);
+	snapshot = kzalloc_obj(*snapshot, gfp);
 	if (!snapshot)
 		return NULL;
 
@@ -134,7 +141,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
 	snapshot->num_chunks = DIV_ROUND_UP(snapshot->size, GUC_LOG_CHUNK_SIZE);
 
 	snapshot->copy = kzalloc_objs(*snapshot->copy, snapshot->num_chunks,
-				      atomic ? GFP_ATOMIC : GFP_KERNEL);
+				      gfp);
 	if (!snapshot->copy)
 		goto fail_snap;
 
@@ -142,7 +149,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
 	for (i = 0; i < snapshot->num_chunks; i++) {
 		size_t size = min(GUC_LOG_CHUNK_SIZE, remain);
 
-		snapshot->copy[i] = kmalloc(size, atomic ? GFP_ATOMIC : GFP_KERNEL);
+		snapshot->copy[i] = kmalloc(size, gfp);
 		if (!snapshot->copy[i])
 			goto fail_copy;
 		remain -= size;

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

