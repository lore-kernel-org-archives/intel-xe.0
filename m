Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85028606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gFPIgrrw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A00410EE99;
	Mon, 21 Dec 2026 20:16:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FDDF10EE9C
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797884188; x=1829420188;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=56X01SnVef1PCPGWzO17ax/pqRz4G1nnLkr6qdYbPuY=;
 b=gFPIgrrwCzBf2otUtFD5eet1myewuUF3lf5Y3OpNIcnSKnOZqDtZWu0D
 314yL2YSPODILqfHPntJ5LnHF/la9E0WwnX/KG15SQTe2hyKS3KJs4Nqb
 5acG6si//IvsRzV7OJJN2c2qykSJolUHD+/wlbL+/YM1vIe9jlYRuXGrY
 UmziC2N35pVjX3EzmflPKLOYtWYs+YSkUg51NbBO3KUR/GLvHX1XHsvIp
 UTqqHCuREiFO1KR2S1rrE+XsWTvLbfkm1bAO+pVwLwR5Sgvn1O5WwPG01
 1qYaU1jVnkWc7SfOpt/GjpArjd5cPKTf4QTamXN2gCKp9yDJNJuLYVahT A==;
X-CSE-ConnectionGUID: McWo65apRj2tpvgVazz16g==
X-CSE-MsgGUID: snWfRKw6Rq2jkTLfTfnIJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917302"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6917302"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:28 -0800
X-CSE-ConnectionGUID: rdEyOLLZS9m/omn6tj6qIg==
X-CSE-MsgGUID: uufRoznUQPW+MvqCKk6HGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18732325"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:27 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v4 09/13] drm/xe/guc: Reserve relay pool element for PF
 requests on VF
Date: Mon, 21 Dec 2026 21:14:45 +0100
Message-ID: <20261221201453.691515-10-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221201453.691515-1-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The relay mempool reserves one element for outgoing messages and one
for each remote that can send requests. So far the VF didn't handle
any requests from the PF, so no element was reserved for them and the
VF pool had a single element.

In preparation for the VF handling PF requests, rename
relay_get_totalvfs() to relay_get_num_remotes() and make it return 1
on the VF, so the VF reserves an element for requests from the PF.
Otherwise, under memory pressure, a request from the PF could fail to
be allocated while the only element is used by an outgoing message.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_guc_relay_test.c |  6 +++---
 drivers/gpu/drm/xe/xe_guc_relay.c            | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
index 13701451b923..71773ce4b259 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
@@ -17,7 +17,7 @@
 #define TEST_ACTION	0xa
 #define TEST_DATA(n)	(0xd0 + (n))
 
-static int replacement_relay_get_totalvfs(struct xe_guc_relay *relay)
+static int replacement_relay_get_num_remotes(struct xe_guc_relay *relay)
 {
 	return TEST_VFID;
 }
@@ -39,8 +39,8 @@ static int relay_test_init(struct kunit *test)
 	KUNIT_ASSERT_EQ(test, xe_sriov_init(xe), 0);
 
 	relay = &xe_device_get_gt(xe, 0)->uc.guc.relay;
-	kunit_activate_static_stub(test, relay_get_totalvfs,
-				   replacement_relay_get_totalvfs);
+	kunit_activate_static_stub(test, relay_get_num_remotes,
+				   replacement_relay_get_num_remotes);
 
 	KUNIT_ASSERT_EQ(test, xe_guc_relay_init(relay), 0);
 	KUNIT_EXPECT_TRUE(test, relay_is_ready(relay));
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index f12ce6573d99..742db99c7dc5 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -69,13 +69,13 @@ static struct xe_device *relay_to_xe(struct xe_guc_relay *relay)
 #define relay_notice(relay, msg...)	relay_ratelimit_printk((relay), notice, msg)
 #define relay_debug(relay, msg...)	relay_ratelimit_printk((relay), dbg_verbose, msg)
 
-static int relay_get_totalvfs(struct xe_guc_relay *relay)
+static int relay_get_num_remotes(struct xe_guc_relay *relay)
 {
 	struct xe_device *xe = relay_to_xe(relay);
 	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
 
-	KUNIT_STATIC_STUB_REDIRECT(relay_get_totalvfs, relay);
-	return IS_SRIOV_VF(xe) ? 0 : pci_sriov_get_totalvfs(pdev);
+	KUNIT_STATIC_STUB_REDIRECT(relay_get_num_remotes, relay);
+	return IS_SRIOV_VF(xe) ? 1 : pci_sriov_get_totalvfs(pdev);
 }
 
 static bool relay_is_ready(struct xe_guc_relay *relay)
@@ -359,7 +359,7 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
 			     XE_RELAY_DIAG_RATELIMIT_BURST);
 
 	err = mempool_init_kmalloc_pool(&relay->pool, XE_RELAY_MEMPOOL_MIN_NUM +
-					relay_get_totalvfs(relay),
+					relay_get_num_remotes(relay),
 					sizeof(struct relay_transaction));
 	if (err)
 		return err;
@@ -987,7 +987,7 @@ int xe_guc_relay_process_guc2pf(struct xe_guc_relay *relay, const u32 *msg, u32
 	origin = FIELD_GET(GUC2PF_RELAY_FROM_VF_EVENT_MSG_1_VFID, msg[1]);
 	rid = FIELD_GET(GUC2PF_RELAY_FROM_VF_EVENT_MSG_2_RELAY_ID, msg[2]);
 
-	if (unlikely(origin > relay_get_totalvfs(relay)))
+	if (unlikely(origin > relay_get_num_remotes(relay)))
 		return -ENOENT;
 
 	err = relay_process_msg(relay, origin, rid,
-- 
2.43.0

