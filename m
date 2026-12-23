Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F08606A336
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNWXpecZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D355D10E2E6;
	Wed, 23 Dec 2026 11:23:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA1BF10E801
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024979; x=1829560979;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=M2XLtV1hYp1G4TLbhmGimbssgYDEfPRevbPFF9g/QIo=;
 b=cNWXpecZLeb4B63c51kO8ikgeh86gEBb1DIb0xxbyYy5crqcn/gO/oQT
 eWOoWvxq7yB6f9rhjSXWDyGl40VE2EoB0PDJsMaDgno/w0Cnd7vZM0jcw
 SfmF1LGJOHzWppDXqNTu0g4gq7cAajJfTeMPEFt4wwPl/L5+rYxefHACq
 jj1sCsSi+pMRnYqxRb2mp1HjAumfHmmVfL8n0V1ocnuFYOHnF600HEJUU
 52mXfo//3YFI7CuwUMgxRsDwJZn7jbtP1uhDzxYaIY5oqzoWqWM27vRjv
 T3k4OlMIWYBqNF5TFSaojY3xVod+3cmr8aqrKEqpyF2xzKAoJiPQEbdoX g==;
X-CSE-ConnectionGUID: vdKd7J0/QYyhpggowFy/6w==
X-CSE-MsgGUID: 6cXMwBknRpC02M0VBUL4eg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179147"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179147"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: BaHLRrGsQEu7oU7Ek5ynyA==
X-CSE-MsgGUID: SmuO7ZC6T8q+53lHKnWqVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215219"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:50 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 12/19] [DO_NOT_MERGE] drm/xe/guc: Add
 VF2PF_PAGE_OFFLINE_DONE relay action definitions
Date: Wed, 23 Dec 2026 16:49:10 +0530
Message-ID: <20261223111900.1055181-33-tejas.upadhyay@intel.com>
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

Add the VF2PF_PAGE_OFFLINE_DONE relay event, available from VF/PF ABI
version 1.1, which allows the VF to notify the PF about the final status
of the page retirement, either when a pending retirement completes or
when retirement of a page obtained at initialization fails.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 48 ++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index 1b5215218aec..9f27b30cf801 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -39,6 +39,7 @@
  *
  *  * `VF2PF_QUERY_BAD_PAGES`_
  *  * `PF2VF_OFFLINE_PAGE`_
+ *  * `VF2PF_PAGE_OFFLINE_DONE`_
  */
 
 /**
@@ -336,10 +337,55 @@
 #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
 #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
 
+/**
+ * DOC: VF2PF_PAGE_OFFLINE_DONE
+ *
+ * This `Relay Message`_ is used by the VF to notify the PF about the final
+ * @STATUS of the page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
+ *
+ * The VF driver shall send this message:
+ *
+ *   - when retirement of a pending page is retried later and finalizes to
+ *     either `GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED`_ or
+ *     `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_,
+ *   - during VF driver initialization, only when retirement of the page
+ *     obtained with `VF2PF_QUERY_BAD_PAGES`_ fails.
+ *
+ * The VF driver shall use @VF_PFN field to identify the page, using the same
+ * value as was used in the `PF2VF_OFFLINE_PAGE`_ or returned by the
+ * `VF2PF_QUERY_BAD_PAGES`_, and shall send this message using the same GuC
+ * that relayed the original message. The @VF_PFN is always in 4K page units.
+ * The PF driver shall drop the message if the page is not known to it.
+ *
+ * This message definition is supported from ABI version 1.1.
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 27:16 | DATA0 = **STATUS** - final page retirement status            |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE`         |
+ *  |   |       | = 0x0202                                                     |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the bad page (0-based offset     |
+ *  |   |       | within the LMEM range assigned to the VF)                    |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0202u
+
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN		2u
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS	GUC_HXG_EVENT_MSG_0_DATA0
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn
+
 /**
  * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
  *
- * The page status, as reported by the VF driver in `PF2VF_OFFLINE_PAGE`_:
+ * The page status, as reported by the VF driver in `PF2VF_OFFLINE_PAGE`_ and
+ * `VF2PF_PAGE_OFFLINE_DONE`_:
  *
  *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
  *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
-- 
2.52.0

