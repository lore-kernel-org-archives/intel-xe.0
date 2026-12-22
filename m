Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0967F606A334
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C/o0xGeZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C008510FBB1;
	Tue, 22 Dec 2026 18:01:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3109910EFE8
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962463; x=1829498463;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3O4s+TwK8eklaifXLXjON4se8ICyKGz6vcEVzQZ1mWs=;
 b=C/o0xGeZ9wB0vo4QYRT6wCZyU3rjQVIo0lbjc6LZkrXfN957m8/Z5xjQ
 txxmTPu6JTTBw62mcWW/+nIDlKcxRE8ryLQ467544+1DoYW1gHVugKpbq
 7Sd57WOb3gEmmgKkSIMxIW0tOtsG5vhmPMKCs8ZWd6iBhm8dxFkGW+H0O
 IqKOqYxV3HIqk4k8Mnd3J7BQKPSG8+qJbvm5qpY+OQTVyH8nDuR/OuDqN
 Yg2yeSEBBhnW5t72P8+6i79DuagNn/IgI8tLJ9cfNbmuUW1lA9TcBDjDa
 oZvTMD+NcfsPWsDqtIoSKdjMH7aTSKUz0U+hnK6dpRlaIe05UVf+QZgbV A==;
X-CSE-ConnectionGUID: Ko/LjqQJQQmhE8YnAj0GSA==
X-CSE-MsgGUID: FyheBYr8Sai312M10v4m2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6965888"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6965888"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:01:02 -0800
X-CSE-ConnectionGUID: c0sWaVjMQ7yYVf1M4sqWcg==
X-CSE-MsgGUID: w5X9a1HvS3m84BSOh44ZIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="20763034"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:01:01 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 07/13] drm/xe/guc: Stop the relay worker on device teardown
Date: Tue, 22 Dec 2026 18:59:24 +0100
Message-ID: <20261222175933.888879-8-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Incoming relay actions are handled by the relay worker, but nothing
stops it during the device teardown. The worker runs on the SR-IOV
workqueue, which is drained in fini_sriov(), one of the last drmm
actions. A queued action may therefore be handled after the drmm cleanup
already released the relay itself or resources used by the action
handlers.

So far this was not a problem in practice. On the PF, all VFs are
disabled before the device teardown, so no new requests can arrive from
them. On the VF, no requests were sent by the PF. This changes with the
upcoming support for handling PF2VF_OFFLINE_PAGE on the VF, which
reserves pages in the VRAM manager.

Register a devm action in xe_guc_relay_init() that disables the worker
and releases all pending incoming transactions. It's registered before
the CT's, so it runs after the CT is stopped, when no new incoming
actions can be queued, and before any drmm cleanup.

The devm actions registered in between may still run while an action is
handled, so handlers touching device resources must use drm_dev_enter().

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
v4: Handle also the devm-managed window (Piotr)
    Explain in the commit message why it wasn't a problem so far
v5: Go back to the v3 approach and require handlers to use drm_dev_enter()
    to cover the devm-managed window
---
 drivers/gpu/drm/xe/xe_guc_relay.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index e528d95ba7fe..18165f5ce26c 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -34,6 +34,7 @@
 #define RELAY_TIMEOUT_MSEC	(2500)
 
 static void relays_worker_fn(struct work_struct *w);
+static void __fini_relay_worker(void *arg);
 
 static struct xe_guc *relay_to_guc(struct xe_guc_relay *relay)
 {
@@ -366,7 +367,11 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
 
 	relay_debug(relay, "using mempool with %d elements\n", relay->pool.min_nr);
 
-	return drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
+	err = drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
+	if (err)
+		return err;
+
+	return devm_add_action_or_reset(xe->drm.dev, __fini_relay_worker, relay);
 }
 ALLOW_ERROR_INJECTION(xe_guc_relay_init, ERRNO); /* See xe_pci_probe() */
 
@@ -806,6 +811,21 @@ static void relays_worker_fn(struct work_struct *w)
 		relay_kick_worker(relay);
 }
 
+static void __fini_relay_worker(void *arg)
+{
+	struct xe_guc_relay *relay = arg;
+	struct relay_transaction *txn;
+
+	/*
+	 * The CT's devm action is registered later and thus runs earlier, so the
+	 * CT is already stopped and no new incoming actions can be queued.
+	 */
+	disable_work_sync(&relay->worker);
+
+	while ((txn = relay_dequeue_transaction(relay)))
+		relay_release_transaction(relay, txn);
+}
+
 static int relay_queue_action_msg(struct xe_guc_relay *relay, u32 origin, u32 rid,
 				  const u32 *msg, u32 len)
 {
-- 
2.43.0

