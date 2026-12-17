Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E00606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 16:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hf8Sb/Ti
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF2EA113235;
	Thu, 17 Dec 2026 16:46:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1162111317E
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797525956; x=1829061956;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=kOpKhNezv8fqCLRKCaYTzfxqpgzqz2OG8uTVT35/WA4=;
 b=hf8Sb/Tic0AeCHaM5aiWairbYsyxs4W0G3GPrr0PYOXY5PwKP85k8J2r
 egIdB31Pana/163lFqRc5JlVpNMd+jYAfOiFHFWR1LSqbEraF/te1q9Gj
 oT5p3E3FLJSRFcSeRc02sOWYlEXs7zmdeCkTnXomwlE1u8XP1RloETXLi
 oy4H84DJ00qeIx3T4roo69VJlYzrPNtT614edgve3W42/St4xFQkkCLPW
 n+qPx3+wVsVcFsG0UHv/OZH+jT59mA+1xZc5zdYO88lQqidTb9ymjIXAN
 kJvJjCvHdOiXPsR5okGFzuINdV2NhwJSoH+Qab5cOtvmKRAyVX8hqkI0C Q==;
X-CSE-ConnectionGUID: lsPMcpdzTNG+sujo+f14og==
X-CSE-MsgGUID: o8hITu7HTj+Uabo+tSkuyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="801399"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="801399"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:45:55 -0800
X-CSE-ConnectionGUID: gNYBYSobTwmbiOQQHhsF2w==
X-CSE-MsgGUID: /4+kiPYNRPK+AcyZ8hiSfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18487952"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:45:54 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: michal.winiarski@intel.com, piotr.piorkowski@intel.com,
 tejas.upadhyay@intel.com, lukasz.laguna@intel.com
Subject: [PATCH v2 6/9] drm/xe/guc: Stop the relay worker on device teardown
Date: Thu, 17 Dec 2026 17:44:09 +0100
Message-ID: <20261217164428.4126895-7-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217164428.4126895-1-lukasz.laguna@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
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

Incoming relay actions are handled by the relay worker, but nothing
stops it during the device teardown. The worker runs on the SR-IOV
workqueue, which is only drained in fini_sriov(), one of the last drmm
actions. A queued action may therefore be handled after other drmm
managed resources, used by the action handlers, were already released.

Add a devm action that disables the worker and releases all pending
incoming transactions. It is registered before the CT, so it runs after
the CT is disabled, when no new incoming actions can be queued, and
before any drmm cleanup.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_relay.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index e528d95ba7fe..b37f71cf4a57 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -5,6 +5,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/delay.h>
+#include <linux/device.h>
 #include <linux/error-injection.h>
 
 #include <drm/drm_managed.h>
@@ -34,6 +35,7 @@
 #define RELAY_TIMEOUT_MSEC	(2500)
 
 static void relays_worker_fn(struct work_struct *w);
+static void relay_fini_worker(void *arg);
 
 static struct xe_guc *relay_to_guc(struct xe_guc_relay *relay)
 {
@@ -366,7 +368,12 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
 
 	relay_debug(relay, "using mempool with %d elements\n", relay->pool.min_nr);
 
-	return drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
+	err = drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
+	if (err)
+		return err;
+
+	/* stop the worker after CT is disabled, but before drmm cleanup */
+	return devm_add_action_or_reset(xe->drm.dev, relay_fini_worker, relay);
 }
 ALLOW_ERROR_INJECTION(xe_guc_relay_init, ERRNO); /* See xe_pci_probe() */
 
@@ -806,6 +813,17 @@ static void relays_worker_fn(struct work_struct *w)
 		relay_kick_worker(relay);
 }
 
+static void relay_fini_worker(void *arg)
+{
+	struct xe_guc_relay *relay = arg;
+	struct relay_transaction *txn;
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
-- 
2.43.0

