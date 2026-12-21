Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14184606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwxIxDia
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCF6710EE9C;
	Mon, 21 Dec 2026 20:17:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93D1210EEA4
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797884255; x=1829420255;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JcyvxLxemmw1MC7iKPWk3kxIEGB5bsgc6jP/PNgE0Jc=;
 b=lwxIxDiaQtKCRuhx3nTwskcbpAVNeYooaTwhzY5+AbtpC9VWia8WK391
 FSc+wvDzgy5DMGB07LujesREY3HZSL35Ji/Ff3Km68xVIEmIN91MQruSs
 hS1qTmG/FHnhHp7oaBVy+611uwor4Qjw6KSNXta7SEJFDUSD/9O0oF6VQ
 u8VXjyA/W/yWYyj5fuZNQmqnwje1Q8o4MYOJfQT4RLbufIGlt8zYa506J
 GklKcG/r8hy2an1gM0v3TbxcvSOdE5JC5+OTfxCpLAQYL0LBGoDDWVJaD
 v3GzhHegsBNRZaxfROD+5l5t2IWShBnOJjUo5wKUlZsQ+7u+m9oGYle8H Q==;
X-CSE-ConnectionGUID: RdS6Z6F7SMKqL754megLzg==
X-CSE-MsgGUID: i0dR/rd8SR6216P7NNcazA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6868043"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6868043"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:17:35 -0800
X-CSE-ConnectionGUID: 6/oe5ADgT1mVk0vC8rrxAw==
X-CSE-MsgGUID: R/qCgUMnSm6JJpcpH0GLTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19385398"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:17:34 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v4 11/13] drm/xe/guc: Don't reply to failed relay events
Date: Mon, 21 Dec 2026 21:14:47 +0100
Message-ID: <20261221201453.691515-12-lukasz.laguna@intel.com>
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

When handling of an incoming relay action fails, an error reply is
sent back to the sender, regardless of the action type. However, the
HXG Failure message is only defined as a reply to a request, and an
event doesn't involve any confirmation. The sender doesn't keep track
of sent events, so it fails to match the error reply to any pending
transaction and reports a G2H processing failure.

Don't send the error reply if the failed action is an event.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_relay.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index 145bbb30b41b..99faff2856b5 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -757,6 +757,11 @@ static void relay_process_incoming_action(struct xe_guc_relay *relay)
 			     guc_hxg_type_to_string(type), txn->rid, txn->remote,
 			     ERR_PTR(ret), 4 * txn->request_len, txn->request_buf + txn->offset);
 
+		if (type == GUC_HXG_TYPE_EVENT) {
+			relay_release_transaction(relay, txn);
+			return;
+		}
+
 		txn->response_len = prepare_error_reply(txn->response_buf + txn->offset,
 							txn->remote ?
 							sanitize_relay_error(error) : error,
-- 
2.43.0

