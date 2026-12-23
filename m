Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68CE606A336
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CzFiB+6o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86FE810F191;
	Wed, 23 Dec 2026 11:22:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87AE010F1A1
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024963; x=1829560963;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=YTs4sECJdZxZ31aCMWwNXUGQS2i2HHA3+8SFwz9S+fA=;
 b=CzFiB+6o12YXS9Oj/imOls9YBNX8BMTqRxJxbDcPuBkVmCGQ3VX6Uu/o
 o62sq3dDfnD3j5iFrUcniQsEyKbKlgFtP+/TRvNjELLEhmr58ctsEgQL7
 0xqrVKsQT4hmOgeEtpQqx0jGlcS6+LwuCbxB6uaKa7w18mFFmUiDGeIas
 +QOv8X+QafEHoHj4aZlig7MjZNivMONiZgU3KFe22Roa+j5/Hrd56Eq1o
 euxCwpcVhKyU5I6trfoONDWmY794i4u9w4vB4ScYgK+DzVxg2MiCALGAb
 n8RKyAdWoFNCrtEiZyJTV0MtQ1n0jqJFrYVYxTdy8ViFmqiLBbq5/CMLi A==;
X-CSE-ConnectionGUID: LKKE7Kd0RRmfNiRUAS1FCg==
X-CSE-MsgGUID: JSChqMinRHaNVCOIk5lpnw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179131"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179131"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: U/RZV6guS1W78QEQ7Y+Uug==
X-CSE-MsgGUID: GpIdg2elTeiM9wuv3xG3tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215239"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:20:00 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 17/19] drm/xe/guc: Tell whether a relay message to a VF was
 sent
Date: Wed, 23 Dec 2026 16:49:15 +0530
Message-ID: <20261223111900.1055181-38-tejas.upadhyay@intel.com>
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

xe_guc_relay_send_to_vf() reports a failure reply from the VF and a
failure to send the message the same way, as a negative error code. A
caller that must only retry when the VF never got the message can't
tell the two apart.

Add xe_guc_relay_send_to_vf_sent(), which also reports whether the
message was handed over to the GuC. If the VF asks for the message to be
resent, it didn't act on it, so the message is only reported as sent once
it was resent.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_guc_relay_test.c |  2 +-
 drivers/gpu/drm/xe/xe_guc_relay.c            | 47 +++++++++++++++++---
 drivers/gpu/drm/xe/xe_guc_relay.h            | 12 +++++
 3 files changed, 55 insertions(+), 6 deletions(-)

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
index c3af4128ad72..31c6b283b0ec 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -424,7 +424,7 @@ static void relay_testonly_nop(struct xe_guc_relay *relay)
 
 static int relay_send_message_and_wait(struct xe_guc_relay *relay,
 				       struct relay_transaction *txn,
-				       u32 *buf, u32 buf_size)
+				       u32 *buf, u32 buf_size, bool *sent)
 {
 	unsigned long timeout = msecs_to_jiffies(RELAY_TIMEOUT_MSEC);
 	u32 *msg = &txn->request_buf[txn->offset];
@@ -447,9 +447,14 @@ static int relay_send_message_and_wait(struct xe_guc_relay *relay,
 	spin_unlock(&relay->lock);
 
 resend:
+	/* the remote asked to resend, so it didn't act on the previous message */
+	if (sent)
+		*sent = false;
 	ret = relay_send_transaction(relay, txn);
 	if (unlikely(ret < 0))
 		goto unlink;
+	if (sent)
+		*sent = true;
 
 wait:
 	n = wait_for_completion_timeout(&txn->done, timeout);
@@ -496,11 +501,14 @@ static int relay_send_message_and_wait(struct xe_guc_relay *relay,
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
@@ -515,13 +523,15 @@ static int relay_send_to(struct xe_guc_relay *relay, u32 target,
 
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
@@ -552,7 +562,34 @@ int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target,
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
 
@@ -574,7 +611,7 @@ int xe_guc_relay_send_to_pf(struct xe_guc_relay *relay,
 {
 	relay_assert(relay, IS_SRIOV_VF(relay_to_xe(relay)));
 
-	return relay_send_to(relay, PFID, msg, len, buf, buf_size);
+	return relay_send_to(relay, PFID, msg, len, buf, buf_size, NULL);
 }
 
 static int relay_handle_reply(struct xe_guc_relay *relay, u32 origin,
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.h b/drivers/gpu/drm/xe/xe_guc_relay.h
index 385429aa188a..f5baedb0fd27 100644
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
@@ -28,6 +30,16 @@ static inline int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target
 {
 	return -ENODEV;
 }
+
+static inline int xe_guc_relay_send_to_vf_sent(struct xe_guc_relay *relay, u32 target,
+					       const u32 *msg, u32 len, u32 *buf, u32 buf_size,
+					       bool *sent)
+{
+	if (sent)
+		*sent = false;
+	return -ENODEV;
+}
+
 static inline int xe_guc_relay_process_guc2pf(struct xe_guc_relay *relay, const u32 *msg, u32 len)
 {
 	return -ENODEV;
-- 
2.52.0

