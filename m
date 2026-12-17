Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E837F606A333
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 16:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fc+HU7GX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD729113226;
	Thu, 17 Dec 2026 16:45:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC4AF10ECCA
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797525953; x=1829061953;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4S6DDKmfeEPdHw8H2ornc2SiQOorS+x0Txk48xKi+HU=;
 b=fc+HU7GXgO5sB1hDVr5O4eiJ4ZQXV0pZ2au0yrnzwlPA6/CW1VrM/KFC
 uLuGL5XJIPTYKfAaIWfCaX6D3NuSVR6REDZnx6ct6VVyVUEIVw79gCf7s
 6zY7oFLyMq+ldHB86/lsKPFwfCkkf3FBs4rXYwDgaUbpvnxLupb21utqC
 3Kynr6vweNN85cvBPnBubUUjmDzFwUPpJhalY4i+LTbE5lmc6E0n/PSqH
 EwY3Q+kOZPB2yE7VwxyDl16LK+A4XKu5QrIFnCQxvqnTaPJ+v0c0JN9Ei
 /e6T8mU5+Hp6MHQDCeRpGYCyzvBTJrVoKaI07nDEbqs6XPQxzAAldr3dL A==;
X-CSE-ConnectionGUID: 8YOEYt+HR52NZD8FFdGgxQ==
X-CSE-MsgGUID: 6pz/QrAaRmeYeMjblJhY1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="801397"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="801397"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:45:52 -0800
X-CSE-ConnectionGUID: FcGVdBXJTpOHkf4XBAwR+w==
X-CSE-MsgGUID: kJr59QgsRWGk7KSbQ2nbjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18487948"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:45:51 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: michal.winiarski@intel.com, piotr.piorkowski@intel.com,
 tejas.upadhyay@intel.com, lukasz.laguna@intel.com
Subject: [PATCH v2 5/9] drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action
 definitions
Date: Thu, 17 Dec 2026 17:44:08 +0100
Message-ID: <20261217164428.4126895-6-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217164428.4126895-1-lukasz.laguna@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PF2VF_OFFLINE_PAGE relay request, available from VF/PF ABI
version 1.1, which allows the PF to notify the VF about a newly
discovered bad page within its provisioned LMEM range. The VF replies
with the page retirement status.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
    Replace enum with macros (Piotr)
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index 4519227e6d90..fad1c652b475 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -38,6 +38,7 @@
  * The following actions are supported from VF/PF ABI version 1.1:
  *
  *  * `VF2PF_QUERY_BAD_PAGES`_
+ *  * `PF2VF_OFFLINE_PAGE`_
  */
 
 /**
@@ -258,6 +259,76 @@
 #define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
 #define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
 
+/**
+ * DOC: PF2VF_OFFLINE_PAGE
+ *
+ * This `Relay Message`_ is used by the PF to notify the VF about a newly
+ * discovered bad page within the LMEM range assigned to the VF.
+ *
+ * The PF driver shall use @VF_PFN field to indicate the bad page as a 0-based
+ * page offset within the LMEM range assigned to the VF on the tile associated
+ * with the GuC that relays this message. The @VF_PFN is always in 4K page units.
+ *
+ * The @FLAGS field is reserved for potential future use and shall be zero.
+ *
+ * In the response, the VF driver shall report the immediate @STATUS of the
+ * page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
+ *
+ * This message definition is supported from ABI version 1.1.
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 27:16 | DATA0 = **FLAGS** - reserved (MBZ)                           |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE` = 0x0201     |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the bad page (0-based offset     |
+ *  |   |       | within the LMEM range assigned to the VF)                    |
+ *  +---+-------+--------------------------------------------------------------+
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | DATA0 = **STATUS** - page retirement status                  |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE		0x0201u
+
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN		2u
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS		GUC_HXG_REQUEST_MSG_0_DATA0
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn
+
+#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
+#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
+
+/**
+ * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
+ *
+ * The page retirement status, as reported by the VF driver in
+ * `PF2VF_OFFLINE_PAGE`_:
+ *
+ *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
+ *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
+ *     retirement will be retried later
+ *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED` = 2 - page retirement failed
+ *
+ * The status is only used by the PF driver for RAS statistics. Since the VF
+ * is not trusted, the PF driver shall not use it to drive any recovery
+ * decisions.
+ */
+#define GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED		0u
+#define GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING		1u
+#define GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED		2u
+
 /**
  * DOC: GuC Relay Debug Actions
  *
-- 
2.43.0

