Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A846B606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MRKluDhS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D85210F32B;
	Sat, 19 Dec 2026 15:41:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1672610F32C
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797694908; x=1829230908;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Hi+gjw3RnsXA/MPe9qqGNkoVxYMIZQi0KEqomnFU20c=;
 b=MRKluDhSYmln4twssmTllypxx29lIwU+Ks1ub+lgabQBGNh/zkSPJKBh
 t8Uwni7VzxO1yO+5/9HCzwapPs8TsB+FaSwKKuSU756iEQ5yDGixm0pcV
 nJinIIFSPiNABeqHnBfiu1ve7XPfcLgOuc8k2lr46hQgh+MoqmgZJgusX
 Ml0gyC+uwGmgTgR9Y+iyktXaw4XcZtYwIWWFxGhjc6Ea2JNwRLs9T1b9N
 aomdnQcMmHDphrrUfrgAU+KrwBUsdgE+3Y39jZjspolpvVKnwRpCCdt/y
 jvroovNwtIcgCIhH746Yt1g8vArUeJdH/e4b2b0L9Hw7aB1oQho92IyGS g==;
X-CSE-ConnectionGUID: ysOzzt4ZTyutA2GuoFnqtw==
X-CSE-MsgGUID: 1yV8QRHGQqauZR8BWzseKA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6697918"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6697918"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 07:41:47 -0800
X-CSE-ConnectionGUID: 6rB6SRBIR6SkImjUv1N9Eg==
X-CSE-MsgGUID: 2FrO9thTRdq/F9/I2/JElQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; d="scan'208";a="18005427"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 07:41:46 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v3 11/13] drm/xe/guc: Don't reply to failed relay events
Date: Sat, 19 Dec 2026 16:38:58 +0100
Message-ID: <20261219153903.359273-12-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219153903.359273-1-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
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

When handling of an incoming relay action fails, an error reply is
sent back to the sender, regardless of the action type. However, the
HXG Failure message is only defined as a reply to a request, and an
event doesn't involve any confirmation. The sender doesn't keep track
of sent events, so it fails to match the error reply to any pending
transaction and reports a G2H processing failure.

Don't send the error reply if the failed action is an event.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_relay.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index 3bc051d0d655..d09c110356c4 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -764,6 +764,11 @@ static void relay_process_incoming_action(struct xe_guc_relay *relay)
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

