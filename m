Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF52A606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CgvTFHQ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FF8010EC3F;
	Mon, 21 Dec 2026 20:15:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77E2910EEA0
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797884109; x=1829420109;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QdKvu7whPh7WDOVyQsOJIk+z+uEjc1SEjhw6jdbXCbk=;
 b=CgvTFHQ8ljWj5vxcmz59FFCBdsb4hZcH3PmL7wgkjFRBjZTt17+mFhHm
 4U3PiNr2rJ1/AA3lHcvP16TXuA8ifYrOo46GtkOMJIb86pMrD8I16ZTON
 S1WAFss1HBpweX/KJmuJKFucR9sP5T2Mlz6DYnKIlo5SWKhbRrSQsv+gO
 8NgLpvlWVehky5o3fqogIi6bv/c3YLi5EA1qCydVTbmMmKivAOQXSRw8F
 xqoWXLoFsqn1qTOvwLPTDEkptvjVnWtMgneaSNiUhTtGiZ0A9HDD38yf9
 LUa2DOxUNwe5VUUOt1XQqEa1FUtOmL1TQwkIKg1jt5zatnJ9Abi2uVu+u A==;
X-CSE-ConnectionGUID: ibHb3sw9RoqVaMKh9KjeLw==
X-CSE-MsgGUID: VNVwd+4QT+eALOt06jEWaw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6903613"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6903613"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:15:09 -0800
X-CSE-ConnectionGUID: ufWpX6dOQ9yviuOZEh5GNw==
X-CSE-MsgGUID: Wm5pc5WdQjqupswCvtQelQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19563611"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:15:09 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v4 03/13] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay action
 definitions
Date: Mon, 21 Dec 2026 21:14:39 +0100
Message-ID: <20261221201453.691515-4-lukasz.laguna@intel.com>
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

Add the VF2PF_QUERY_BAD_PAGES relay request, available from VF/PF ABI
version 1.1, which allows the VF to query the PF for bad pages within
its provisioned LMEM range.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
    Drop TILE field (Piotr)
v3: Clarify that the message shall be relayed by the primary GuC (Piotr)
    Document the reply when PF doesn't track bad pages
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index 6c2834613081..add68a281ca5 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -34,6 +34,10 @@
  *
  *  * `VF2PF_HANDSHAKE`_
  *  * `VF2PF_QUERY_RUNTIME`_
+ *
+ * The following actions are supported from VF/PF ABI version 1.1:
+ *
+ *  * `VF2PF_QUERY_BAD_PAGES`_
  */
 
 /**
@@ -174,6 +178,89 @@
 #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_OFFSETx	GUC_HXG_RESPONSE_MSG_n_DATAn
 #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_VALUEx	GUC_HXG_RESPONSE_MSG_n_DATAn
 
+/**
+ * DOC: VF2PF_QUERY_BAD_PAGES
+ *
+ * This `Relay Message`_ is used by the VF to query bad pages within its
+ * assigned LMEM range.
+ *
+ * Bad pages are LMEM pages that were found to be faulty and shall not be used.
+ * The PF driver owns the information about all bad pages and, for the LMEM
+ * range provisioned to the VF, reports them as 0-based page offsets @VF_PFN
+ * within that range, so the VF driver can avoid allocating those pages.
+ * The @VF_PFN is always in 4K page units.
+ *
+ * The bad pages are reported for the LMEM of the tile associated with the GuC
+ * that relays this message, which shall be the primary GuC of that tile.
+ *
+ * The VF driver may only initiate the query sequence and indicate in the @START
+ * field the starting index of the next requested bad page from the list
+ * maintained by the PF driver.
+ *
+ * In the response, the PF driver will return @COUNT bad page PFNs, one per
+ * dword, along with the number of entries that were not included (@REMAINING).
+ * If @REMAINING is non-zero, the VF driver shall send another request with
+ * @START advanced by the number of already received entries.
+ *
+ * If the PF driver doesn't track bad pages, it shall reply with @COUNT and
+ * @REMAINING set to 0.
+ *
+ * The VF driver can use @LIMIT field to limit number of returned entries.
+ * If @LIMIT is unset then PF decides about number of returned entries.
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
+ *  |   | 27:16 | DATA0 = **LIMIT** - limit number of returned entries         |
+ *  |   |       | (use zero to not enforce any limits on the response)         |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES` = 0x0200  |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 1 |  31:0 | DATA1 = **START** - index of the first requested entry       |
+ *  +---+-------+--------------------------------------------------------------+
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | DATA0 = **COUNT** - number of entries included in response   |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 1 |  31:0 | DATA1 = **REMAINING** - number of remaining entries          |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of bad page [START] (0-based offset |
+ *  |   |       | within the LMEM range assigned to the VF)                    |
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   |       |                                                              |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | n |  31:0 | DATAn = **VF_PFN** - PFN of bad page [START + x]             |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES		0x0200u
+
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN		2u
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT	GUC_HXG_REQUEST_MSG_0_DATA0
+#define   VF2PF_QUERY_BAD_PAGES_NO_LIMIT		0u
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START	GUC_HXG_REQUEST_MSG_n_DATAn
+
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN	(GUC_HXG_MSG_MIN_LEN + 1u)
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN	\
+		(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + VF2PF_QUERY_BAD_PAGES_MAX_COUNT)
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT	GUC_HXG_RESPONSE_MSG_0_DATA0
+#define   VF2PF_QUERY_BAD_PAGES_MIN_COUNT		0
+#define   VF2PF_QUERY_BAD_PAGES_MAX_COUNT		\
+		(GUC_RELAY_MSG_MAX_LEN - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN)
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
+
 /**
  * DOC: GuC Relay Debug Actions
  *
-- 
2.43.0

