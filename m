Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A9C606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a7O3E2f7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAE9E10F4C5;
	Mon, 21 Dec 2026 10:00:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41FC510E77E
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847232; x=1829383232;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0QOV3tmN+AbdvAIN3X5V/PuMbv4wPZAVmVF+qBsnbOY=;
 b=a7O3E2f7BzLqDLfpu5zSyNAFf75Mv9zliQ+N+tYJJs0skAX4ZdyjXkot
 HM9nx8lvVk1IMJhgAsxf0qOxWYC//BBSxfUub1+h82hLNDmCrU7hd2E9X
 trXlvDEt+9ou32K6UpIYp5fvHrc+l4IYJMcHp9sz6sS3E+W3mPO4J4vUM
 YeDQ1SmXF6QdfO38Te3h23l1p8tfkcewcp103pgPpfQYdkNrj/TD409U6
 0uFm3PcjVKGWMeUwuAw47bxDYcDjUivw7yJeTn8ZMRO2e7tTqTyjl9cpK
 lHZtyrGNlm3QeR4sfSoQ2L5GfEQemA5TXoV3UmOdYRLynBiMXNFfk1uyG w==;
X-CSE-ConnectionGUID: L8YvzOpuT0WwWGeDHhnI/w==
X-CSE-MsgGUID: K/uHMAP7QCeG43+gprehNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932301"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932301"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:32 -0800
X-CSE-ConnectionGUID: jyGL7crASo2Y55ks+lFELQ==
X-CSE-MsgGUID: d3Xe7UZ4SkSjhc8GIcv5zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18595077"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:30 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 4/6] drm/xe/guc: Tell whether a relay message to a VF was sent
Date: Mon, 21 Dec 2026 15:30:09 +0530
Message-ID: <20261221100005.980988-12-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261221100005.980988-8-tejas.upadhyay@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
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

xe_guc_relay_send_to_vf() reports a failure reply from the VF and a
failure to send the message the same way, as a negative error code. A
caller that must only retry when the VF never got the message can't
tell the two apart.

Add xe_guc_relay_send_to_vf_sent(), which also reports whether the
message was handed over to the GuC.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_guc_relay_test.c |  2 +-
 drivers/gpu/drm/xe/xe_guc_relay.c            | 44 +++++++++++++++++---
 drivers/gpu/drm/xe/xe_guc_relay.h            |  2 +
 3 files changed, 42 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
index 71773ce4b259..a533e9897879 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
@@ -501,7 +501,7 @@ static void xe_rejects_send_if_not_ready(struct kunit *test)
 	u32 len = ARRAY_SIZE(msg);
 
 	KUNIT_ASSERT_EQ(test, -ENODEV, xe_guc_relay_send_to_pf(relay, msg, len, NULL, 0));
-	KUNIT_ASSERT_EQ(test, -ENODEV, relay_send_to(relay, TEST_VFID, msg, len, NULL, 0));
+	KUNIT_ASSERT_EQ(test, -ENODEV, relay_send_to(relay, TEST_VFID, msg, len, NULL, 0, NULL));
 }
 
 static struct kunit_case no_relay_test_cases[] = {
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index cf7ea72f7797..beaf0b2826c8 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -426,7 +426,7 @@ static void relay_testonly_nop(struct xe_guc_relay *relay)
 
 static int relay_send_message_and_wait(struct xe_guc_relay *relay,
 				       struct relay_transaction *txn,
-				       u32 *buf, u32 buf_size)
+				       u32 *buf, u32 buf_size, bool *sent)
 {
 	unsigned long timeout = msecs_to_jiffies(RELAY_TIMEOUT_MSEC);
 	u32 *msg = &txn->request_buf[txn->offset];
@@ -452,6 +452,8 @@ static int relay_send_message_and_wait(struct xe_guc_relay *relay,
 	ret = relay_send_transaction(relay, txn);
 	if (unlikely(ret < 0))
 		goto unlink;
+	if (sent)
+		*sent = true;
 
 wait:
 	n = wait_for_completion_timeout(&txn->done, timeout);
@@ -498,11 +500,14 @@ static int relay_send_message_and_wait(struct xe_guc_relay *relay,
 }
 
 static int relay_send_to(struct xe_guc_relay *relay, u32 target,
-			 const u32 *msg, u32 len, u32 *buf, u32 buf_size)
+			 const u32 *msg, u32 len, u32 *buf, u32 buf_size, bool *sent)
 {
 	struct relay_transaction *txn;
 	int ret;
 
+	if (sent)
+		*sent = false;
+
 	relay_assert(relay, len >= GUC_RELAY_MSG_MIN_LEN);
 	relay_assert(relay, len <= GUC_RELAY_MSG_MAX_LEN);
 	relay_assert(relay, FIELD_GET(GUC_HXG_MSG_0_ORIGIN, msg[0]) == GUC_HXG_ORIGIN_HOST);
@@ -517,13 +522,15 @@ static int relay_send_to(struct xe_guc_relay *relay, u32 target,
 
 	switch (FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0])) {
 	case GUC_HXG_TYPE_REQUEST:
-		ret = relay_send_message_and_wait(relay, txn, buf, buf_size);
+		ret = relay_send_message_and_wait(relay, txn, buf, buf_size, sent);
 		break;
 	case GUC_HXG_TYPE_FAST_REQUEST:
 		relay_assert(relay, !GUC_HXG_TYPE_FAST_REQUEST);
 		fallthrough;
 	case GUC_HXG_TYPE_EVENT:
 		ret = relay_send_transaction(relay, txn);
+		if (sent && ret >= 0)
+			*sent = true;
 		break;
 	default:
 		ret = -EINVAL;
@@ -554,7 +561,34 @@ int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target,
 {
 	relay_assert(relay, IS_SRIOV_PF(relay_to_xe(relay)));
 
-	return relay_send_to(relay, target, msg, len, buf, buf_size);
+	return relay_send_to(relay, target, msg, len, buf, buf_size, NULL);
+}
+
+/**
+ * xe_guc_relay_send_to_vf_sent() - Send a message to the VF and track its dispatch.
+ * @relay: the &xe_guc_relay which will send the message
+ * @target: target VF number
+ * @msg: request message to be sent
+ * @len: length of the request message (in dwords, can't be 0)
+ * @buf: placeholder for the response message
+ * @buf_size: size of the response message placeholder (in dwords)
+ * @sent: set to true once the message was handed over to the GuC
+ *
+ * Like xe_guc_relay_send_to_vf(), but also tells whether the VF may have
+ * received the message, which the return value alone can't, since a failure
+ * reply from the VF and a failure to send are both negative error codes.
+ *
+ * This function can only be used by the driver running in the SR-IOV PF mode.
+ *
+ * Return: Non-negative response length (in dwords) or
+ *         a negative error code on failure.
+ */
+int xe_guc_relay_send_to_vf_sent(struct xe_guc_relay *relay, u32 target,
+				 const u32 *msg, u32 len, u32 *buf, u32 buf_size, bool *sent)
+{
+	relay_assert(relay, IS_SRIOV_PF(relay_to_xe(relay)));
+
+	return relay_send_to(relay, target, msg, len, buf, buf_size, sent);
 }
 #endif
 
@@ -576,7 +610,7 @@ int xe_guc_relay_send_to_pf(struct xe_guc_relay *relay,
 {
 	relay_assert(relay, IS_SRIOV_VF(relay_to_xe(relay)));
 
-	return relay_send_to(relay, PFID, msg, len, buf, buf_size);
+	return relay_send_to(relay, PFID, msg, len, buf, buf_size, NULL);
 }
 
 static int relay_handle_reply(struct xe_guc_relay *relay, u32 origin,
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.h b/drivers/gpu/drm/xe/xe_guc_relay.h
index 385429aa188a..05ebd3e30e23 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.h
+++ b/drivers/gpu/drm/xe/xe_guc_relay.h
@@ -21,6 +21,8 @@ int xe_guc_relay_process_guc2vf(struct xe_guc_relay *relay, const u32 *msg, u32
 #ifdef CONFIG_PCI_IOV
 int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target,
 			    const u32 *msg, u32 len, u32 *buf, u32 buf_size);
+int xe_guc_relay_send_to_vf_sent(struct xe_guc_relay *relay, u32 target,
+				 const u32 *msg, u32 len, u32 *buf, u32 buf_size, bool *sent);
 int xe_guc_relay_process_guc2pf(struct xe_guc_relay *relay, const u32 *msg, u32 len);
 #else
 static inline int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target,
-- 
2.52.0

