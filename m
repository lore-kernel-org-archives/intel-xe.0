Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6794F606A333
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KHEDDEBH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31E5A10F1AD;
	Wed, 23 Dec 2026 11:23:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 668CC10F1A1
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024974; x=1829560974;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pSlKyWmHGhw2aPzZwBajnjHxEcZFjje3EUi4XaZ7TJk=;
 b=KHEDDEBHLnrbb1qjw6g4WzdtxiiL0u00xDCjsD4x/uegLDrvGdGZ1cVU
 pcPOJJh+u4LPnCwvi2gb8Vz98so8anUafm2K4lDDvHtjt1m2IpZANIHwZ
 FI/UbedkZvXZCiGROGgwS/UAHlYO4GEdXlL173v9q+WE9qxPAsplAZ1LR
 iJBtkwt5TF7f5j9bIEezusKBI8+YiaY97hva+kPUXcveGdTLfk444d7c8
 4OcfJ2cwreI68ietld7js/SdJUGAovY1oDXIXKBw51J9JKuevT5WKrFtR
 dDNWwcam+RRlqNZEdqQZl/kXSYcagyQFDvL+pKL7wrGpj+/659kL4lhOl A==;
X-CSE-ConnectionGUID: Se+JwtnrTc6jGscCDjfO8w==
X-CSE-MsgGUID: k3q63xnwQhK3S1rdiPTvkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179148"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179148"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: /hYPrQQkQcuDvfzzL1UzJw==
X-CSE-MsgGUID: nWM+yV/YSU+b9s22HUc8yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215217"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:48 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 11/19] [DO_NOT_MERGE] drm/xe/guc: Don't reply to failed
 relay events
Date: Wed, 23 Dec 2026 16:49:09 +0530
Message-ID: <20261223111900.1055181-32-tejas.upadhyay@intel.com>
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
Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IOV")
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
2.52.0

