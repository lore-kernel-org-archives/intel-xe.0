Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD99606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWTPO3eL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE30B10E801;
	Wed, 23 Dec 2026 11:23:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7D3710F1A1
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024968; x=1829560968;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qlRgQy7lXZ+D6i/PnZsfeluQFp/+249ungKrEFVxLnw=;
 b=AWTPO3eLSgojHhut6G6qyE/5kZyrL2S6P6ra76HqnmDreROrn7X5+Qt9
 hnWIB8DqIR8zvq8y5gQaevQJ7Kq2fMCemyzApWJYoN6rE6qTb+TJGYYZY
 yXPpYngJMvt4JGEjRCGUNc+/bnFrfa+sc+kxbcPVtZyCbb9JzpphPsLsb
 E7RaSa0PSaMNz9RVjKsmGBxQYxfe/pR5800lQrbTL89morl/7d0gjs03s
 iNBbW2NqnEiWq5GqYZYIadafkpnB/W+xH7Ac61r5czRXxRI+uVD8iQODS
 wW/AAKE++6dWwXAcMgqzM/XsmDznujOeAAk0lVvj4BVbCTBeG0vQ+2puO g==;
X-CSE-ConnectionGUID: dIXtCdT1SDq82AmvYWA/EQ==
X-CSE-MsgGUID: MuiosM4jSAOhfE30thfx6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179140"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179140"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: we4ABMgTSLqcN2B2tI/wzA==
X-CSE-MsgGUID: l1tZFBAZToqUJif5ebCv4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215214"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:43 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 09/19] [DO_NOT_MERGE] drm/xe/guc: Reserve relay pool
 element for PF requests on VF
Date: Wed, 23 Dec 2026 16:49:07 +0530
Message-ID: <20261223111900.1055181-30-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Laguna <lukasz.laguna@intel.com>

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
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Reviewed-by: Piotr Piorkowski <piotr.piorkowski@intel.com>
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
index 18165f5ce26c..774e43c5b5f9 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -70,13 +70,13 @@ static struct xe_device *relay_to_xe(struct xe_guc_relay *relay)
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
@@ -360,7 +360,7 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
 			     XE_RELAY_DIAG_RATELIMIT_BURST);
 
 	err = mempool_init_kmalloc_pool(&relay->pool, XE_RELAY_MEMPOOL_MIN_NUM +
-					relay_get_totalvfs(relay),
+					relay_get_num_remotes(relay),
 					sizeof(struct relay_transaction));
 	if (err)
 		return err;
@@ -975,7 +975,7 @@ int xe_guc_relay_process_guc2pf(struct xe_guc_relay *relay, const u32 *msg, u32
 	origin = FIELD_GET(GUC2PF_RELAY_FROM_VF_EVENT_MSG_1_VFID, msg[1]);
 	rid = FIELD_GET(GUC2PF_RELAY_FROM_VF_EVENT_MSG_2_RELAY_ID, msg[2]);
 
-	if (unlikely(origin > relay_get_totalvfs(relay)))
+	if (unlikely(origin > relay_get_num_remotes(relay)))
 		return -ENOENT;
 
 	err = relay_process_msg(relay, origin, rid,
-- 
2.52.0

