Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB52606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eSTN2DoB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9882410F1A1;
	Wed, 23 Dec 2026 11:22:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 997F810F1A3
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024963; x=1829560963;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AO7UTdYmF19xQ7dI8cgiIgOHyvWdXINOzw5ElgzJ/oI=;
 b=eSTN2DoBskF4yvLCU147cqGXMoSTD1jXoPvkdumllMFGQKg59t8k1LmU
 9edTkAXKn8FJcQTOAV0Bez0/spCuBK1ASI2+71SMDRyd1EF/QF2/0GelK
 Lb4rwtytFTxqHKMOBcR4B9rI3jcEhEof0y3A30o02xfKN9qirlfHrYEsA
 9SMYMQohtBNLdR6fDxrBeFm+GXwGWRf1EfZ6fr/4fXZ6Pd7jejEFB3gIR
 8zNgq3Di3thIlRuLly+3VGaJNkoEGDH4eiVEOuE+G5zN08resEOklRi4s
 anTho7wfxFPcKJqReUBwFV/qv9T1NmQGL7TykZeFR6C3VEkbqaMQ9yn/x A==;
X-CSE-ConnectionGUID: Z+x6qy1jQV+LLeH+5PqjXw==
X-CSE-MsgGUID: vWiEeR7yRQuyCj0gqDQNXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179133"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179133"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: 7cZ8wpVVRHSCZREnqY7Myg==
X-CSE-MsgGUID: ASh0QsTxSxCfJ6OlGx7Y2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215212"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:39 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2 07/19] [DO_NOT_MERGE] drm/xe/guc: Stop the relay worker on
 device teardown
Date: Wed, 23 Dec 2026 16:49:05 +0530
Message-ID: <20261223111900.1055181-28-tejas.upadhyay@intel.com>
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

From: Lukasz Laguna <lukasz.laguna@intel.com>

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
Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IOV")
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
2.52.0

