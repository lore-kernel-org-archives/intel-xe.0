Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8A5606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+X04ekH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78CEF10EF3B;
	Tue, 22 Dec 2026 18:02:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C264710F009
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962537; x=1829498537;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xWVsgLlanW+EOZnbN8/jrgIsmoaTOQxH39W/0+0UtQw=;
 b=K+X04ekHBfHVG7dVbFq7D2Eg/VTe+Y8/v0TPoQvAVnISBvhP/NXFWTbI
 /j08naQAfz3sYJafVnydUSxKwajmm2ukwWE5nPRvsha/nxvu5JO5lXQuM
 1DZEKexNWaUGG7AlHkuA907JqPAYDQHL/eIo112JojO7m1NS7DvBq6L9S
 +509HOlwtRb8tzxgYp47dJoG1vmpC1ykYuNcZcj/7Wy/gfmDtsVF94yub
 h3pD+LAYxBQX5ndbY0tYAqs6trIS7uyz3ynkc4ECeMAL3Sr0FHZovozYU
 uUSmokqedcVFJcEZQn7qEDL/I6AA8gpKzwx/kx6BTUeH0VavI2RATqOhB g==;
X-CSE-ConnectionGUID: RF7EiwZ1TB6HZv+y2E5KIQ==
X-CSE-MsgGUID: nOzQ3zqpRESkp4FUeOsg0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7011543"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7011543"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:02:17 -0800
X-CSE-ConnectionGUID: yWBOj7y+RgGmXoDVOXVj/g==
X-CSE-MsgGUID: bfwSip1bSbO0pUj654kAhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="18875206"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:02:15 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 11/13] drm/xe/guc: Don't reply to failed relay events
Date: Tue, 22 Dec 2026 18:59:28 +0100
Message-ID: <20261222175933.888879-12-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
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
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_relay.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index e5d8619ce364..fdfb5ad65559 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -762,6 +762,11 @@ static void relay_process_incoming_action(struct xe_guc_relay *relay)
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

