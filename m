Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C77606A330
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+WGkSUR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3ADC1132F4;
	Fri, 11 Dec 2026 10:14:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1F1F1132F4
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796984092; x=1828520092;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LnOg7+453414YvCQZZw/igpIIVLIvF9fo2Zp/2U1+P0=;
 b=K+WGkSURowU/+VCfgud9yVAS0UgzCKm1Wo3OKmp9YKf1TLiWctEbtHFt
 vS4GUjwcgIMlioj8sqA/37mF18HoWJBsk3PJn8Jp56fFGKb1Bskd7/k3s
 BKcKUaI2Hb8M7KWonE+6SFmLfAc1zQpxyjlbfHqDY0lhdfspYxqYK47rU
 HSE+yG8tIocl3jAO04JjG5tooRRN93T7Yl3QlriLQnqbHw9D3gtvNbMg5
 Jp4PHT6m+v2GK+IY+ABniFumTgfyUY0L2zAqYS5eaVeKKsY+nqAxHmq/A
 U2/lMm0XdqGbWslGGcs4Qm+EfXUqJ2aJNfyOoNfY61zW0sL4FaEEnSr35 g==;
X-CSE-ConnectionGUID: UhIhMl3FRPe2mGhvuDEfsQ==
X-CSE-MsgGUID: P1sUQvbtQISWwpbIrDYTNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5951432"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5951432"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:14:51 -0800
X-CSE-ConnectionGUID: DxNVylIiShm7k64nHIhfRQ==
X-CSE-MsgGUID: GGQYW7EsRQep3/7DMiz3FQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15948239"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:14:49 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: michal.winiarski@intel.com, piotr.piorkowski@intel.com,
 tejas.upadhyay@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 6/7] drm/xe/abi: Add VF2PF_PAGE_OFFLINE_DONE relay action
 definitions
Date: Fri, 11 Dec 2026 11:12:37 +0100
Message-ID: <20261211101318.3556727-7-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101318.3556727-1-lukasz.laguna@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the VF2PF_PAGE_OFFLINE_DONE relay event, available from VF/PF ABI
version 1.1, which allows the VF to notify the PF about the final status
of the page retirement, either when a pending retirement completes or
when retirement of a page obtained at initialization fails.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 52 ++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index 7cb4682e4dec..eb4e393cd8cd 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -39,6 +39,7 @@
  *
  *  * `VF2PF_QUERY_BAD_PAGES`_
  *  * `PF2VF_OFFLINE_PAGE`_
+ *  * `VF2PF_PAGE_OFFLINE_DONE`_
  */
 
 /**
@@ -319,11 +320,60 @@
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
+ * The VF driver shall use @TILE and @VF_PFN fields to identify the page, using
+ * the same values as were used in the `PF2VF_OFFLINE_PAGE`_ or returned by the
+ * `VF2PF_QUERY_BAD_PAGES`_. The @VF_PFN is always in 4K page units. The PF
+ * driver shall drop the message if the page is not known to it.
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
+ *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile                         |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | DATA1 = MBZ                                                  |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the bad page (0-based offset     |
+ *  |   |       | within the LMEM range assigned to the VF)                    |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0202u
+
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN		3u
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS	GUC_HXG_EVENT_MSG_0_DATA0
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_TILE	(0xfu << 28)
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_MBZ		(0xfffffffu << 0)
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn
+
 /**
  * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
  *
  * The page retirement status, as reported by the VF driver in
- * `PF2VF_OFFLINE_PAGE`_:
+ * `PF2VF_OFFLINE_PAGE`_ and `VF2PF_PAGE_OFFLINE_DONE`_:
  *
  *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
  *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
-- 
2.43.0

