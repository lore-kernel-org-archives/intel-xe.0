Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CEC606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yxgokvbg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D15810EE77;
	Mon, 21 Dec 2026 20:16:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6551D10EE77
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797884182; x=1829420182;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=bQMbbjPeqPRzBEVYhfwDpkWp6L0bUUN736APgmhUCEU=;
 b=YxgokvbgwUKLIDfoYQOPnyEpjUbkznLkxGTHncbfQXFZeU1Ev24qq7/d
 nzp5KY93JNGstVOaRaCWvGxFvLYcHRLueHqHzMPasHIpqQoaaFbc2DDRB
 IcJn9Z7etc4wKgXsx7Q4HxqcAebElv7UDXyu3C+aIfUeilpNSRarvbjeL
 HCEO+f1ohKIjvtKHxjfq6A25LFZrSCxB7tIhBKznh51iOTZYkOJFCCfqu
 DyIHfWq/u6eLz1VHN7FP/IUd5Hq4h7/ipGfohTmh5GAzFDIQ2Bm3AQQJa
 PEvCTUhwtJuiPqi25UO0CQQ/dI6KASf4uXhcvM6yVlJacZZJkVVzYdwy2 A==;
X-CSE-ConnectionGUID: vphcvjLaSyutMTCcYVU+Ig==
X-CSE-MsgGUID: JKWc3pyuTKK4OHJj9lGVNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917292"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6917292"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:22 -0800
X-CSE-ConnectionGUID: A6h9GtqgQB6279FlbRst0w==
X-CSE-MsgGUID: qdQKSNKrQ1afsTJU4sCIjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18732299"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:21 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v4 07/13] drm/xe/guc: Stop the relay worker on device teardown
Date: Mon, 21 Dec 2026 21:14:43 +0100
Message-ID: <20261221201453.691515-8-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221201453.691515-1-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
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

Incoming relay actions are handled by the relay worker, but nothing
stops it during the device teardown. The worker runs on the SR-IOV
workqueue, which is drained in fini_sriov(), one of the last drmm
actions. A queued action may therefore be handled after resources used
by the action handlers were already released, either by the devm
actions tearing down the GuC, GT and VRAM, or by the drmm cleanup.

So far this was not a problem in practice. On the PF, all VFs are
disabled before the device teardown, so no new requests can arrive from
them. On the VF, all incoming requests were rejected without touching
any resources. This changes with the upcoming support for handling
PF2VF_OFFLINE_PAGE on the VF, which reserves pages in the VRAM manager.

Add xe_guc_relay_disable(), which disables the worker and releases all
pending incoming transactions, and call it for all GTs from a devm
action registered in the SR-IOV late init, so it runs early in the
device teardown, before any of those resources are released. The CT is
still enabled at this point, so any new incoming actions are dropped.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
v4: Handle also the devm-managed window (Piotr)
    Explain in the commit message why it wasn't a problem so far
---
 drivers/gpu/drm/xe/xe_guc_relay.c       | 32 +++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_relay.h       |  1 +
 drivers/gpu/drm/xe/xe_guc_relay_types.h |  3 +++
 drivers/gpu/drm/xe/xe_sriov.c           | 27 +++++++++++++++++----
 4 files changed, 59 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index e528d95ba7fe..f12ce6573d99 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -806,6 +806,33 @@ static void relays_worker_fn(struct work_struct *w)
 		relay_kick_worker(relay);
 }
 
+/**
+ * xe_guc_relay_disable - Stop handling incoming relay actions
+ * @relay: the &xe_guc_relay
+ *
+ * Disable the relay worker, wait for it to finish, and release all pending
+ * incoming transactions. The worker can't be kicked again, and any new
+ * incoming actions are dropped.
+ *
+ * Must be called before releasing any resources used by the action handlers.
+ */
+void xe_guc_relay_disable(struct xe_guc_relay *relay)
+{
+	struct relay_transaction *txn;
+
+	if (!relay_is_ready(relay))
+		return;
+
+	spin_lock(&relay->lock);
+	relay->drop_incoming = true;
+	spin_unlock(&relay->lock);
+
+	disable_work_sync(&relay->worker);
+
+	while ((txn = relay_dequeue_transaction(relay)))
+		relay_release_transaction(relay, txn);
+}
+
 static int relay_queue_action_msg(struct xe_guc_relay *relay, u32 origin, u32 rid,
 				  const u32 *msg, u32 len)
 {
@@ -816,6 +843,11 @@ static int relay_queue_action_msg(struct xe_guc_relay *relay, u32 origin, u32 ri
 		return PTR_ERR(txn);
 
 	spin_lock(&relay->lock);
+	if (unlikely(relay->drop_incoming)) {
+		spin_unlock(&relay->lock);
+		relay_release_transaction(relay, txn);
+		return 0;
+	}
 	list_add_tail(&txn->link, &relay->incoming_actions);
 	spin_unlock(&relay->lock);
 
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.h b/drivers/gpu/drm/xe/xe_guc_relay.h
index 385429aa188a..f71a9b92db78 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.h
+++ b/drivers/gpu/drm/xe/xe_guc_relay.h
@@ -12,6 +12,7 @@
 struct xe_guc_relay;
 
 int xe_guc_relay_init(struct xe_guc_relay *relay);
+void xe_guc_relay_disable(struct xe_guc_relay *relay);
 
 int xe_guc_relay_send_to_pf(struct xe_guc_relay *relay,
 			    const u32 *msg, u32 len, u32 *buf, u32 buf_size);
diff --git a/drivers/gpu/drm/xe/xe_guc_relay_types.h b/drivers/gpu/drm/xe/xe_guc_relay_types.h
index b99a6686416b..b422a045a21f 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_relay_types.h
@@ -27,6 +27,9 @@ struct xe_guc_relay {
 	/** @incoming_actions: list of incoming relay action messages to process. */
 	struct list_head incoming_actions;
 
+	/** @drop_incoming: if set, incoming action messages are dropped instead of queued. */
+	bool drop_incoming;
+
 	/** @pool: pool of the relay message buffers. */
 	mempool_t pool;
 
diff --git a/drivers/gpu/drm/xe/xe_sriov.c b/drivers/gpu/drm/xe/xe_sriov.c
index 51b683abdb4a..0745a2cae0f4 100644
--- a/drivers/gpu/drm/xe/xe_sriov.c
+++ b/drivers/gpu/drm/xe/xe_sriov.c
@@ -12,6 +12,7 @@
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_gt_sriov_vf.h"
+#include "xe_guc_relay.h"
 #include "xe_mmio.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf.h"
@@ -160,6 +161,16 @@ const char *xe_sriov_function_name(unsigned int n, char *buf, size_t size)
 	return buf;
 }
 
+static void fini_relays(void *arg)
+{
+	struct xe_device *xe = arg;
+	struct xe_gt *gt;
+	unsigned int id;
+
+	for_each_gt(gt, xe, id)
+		xe_guc_relay_disable(&gt->uc.guc.relay);
+}
+
 /**
  * xe_sriov_init_late() - SR-IOV late initialization functions.
  * @xe: the &xe_device to initialize
@@ -168,12 +179,20 @@ const char *xe_sriov_function_name(unsigned int n, char *buf, size_t size)
  */
 int xe_sriov_init_late(struct xe_device *xe)
 {
+	int err;
+
+	if (!IS_SRIOV(xe))
+		return 0;
+
 	if (IS_SRIOV_PF(xe))
-		return xe_sriov_pf_init_late(xe);
-	if (IS_SRIOV_VF(xe))
-		return xe_sriov_vf_init_late(xe);
+		err = xe_sriov_pf_init_late(xe);
+	else
+		err = xe_sriov_vf_init_late(xe);
+	if (err)
+		return err;
 
-	return 0;
+	/* Stop handling incoming relay actions before the GuC and GT teardown */
+	return devm_add_action_or_reset(xe->drm.dev, fini_relays, xe);
 }
 
 /**
-- 
2.43.0

