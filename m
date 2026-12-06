Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F21F606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fqSfI8ee
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4597A10E815;
	Sun,  6 Dec 2026 10:27:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AA5410E636
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796552821; x=1828088821;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0e4NJfp9gbiyKmnackj92Lh7PBPwrnBGIl0iwEhpFmM=;
 b=fqSfI8eeBKP5XAX/bYZQ3iUjWokYHz98adRCTLvi4tDNIWLAIwLJe/Fs
 wOS7dbICWaLLemzZG+xMLeUp/FS0/MQfdCpkZsEe0vKavOaFs7gfan7ZA
 w08/HSonCYX5ITlU3/ww8opGlifS7zdUCqokL8C+mFYW/U08RX2E+X+Qd
 bcqerpyqBDI8+qrPzdrxx3/IV8DroBRaMgAaFJocQVI8dNjv+cR/wtex7
 MMrix0ZF6tDxl6BRn5oRwTX0BtH2qA/4IVrsOCob5HD1eM6UiErjepL2X
 hPGkqKaTNNfboDtrA7+FOE9FOkHfSC7EwZR7nHGjcDDV4wyaK5aStD4dT w==;
X-CSE-ConnectionGUID: Xknk9DhaSPSgZV6wHEIbWA==
X-CSE-MsgGUID: 9AWNqzeXTrWgnwaDV6jtHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5483113"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5483113"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:00 -0800
X-CSE-ConnectionGUID: mSiBtRjrSnGCtZmM9dvBTQ==
X-CSE-MsgGUID: uN9UMlmTTCOKCkGdTdsaBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14665602"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:26:59 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 lukasz.laguna@intel.com
Subject: [RFC 1/6] drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action
 definitions
Date: Sun,  6 Dec 2026 15:56:47 +0530
Message-ID: <20261206102648.274371-9-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261206102648.274371-8-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Laguna <lukasz.laguna@intel.com>

---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index 6c2834613081..b7e9ea588d70 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -174,6 +174,87 @@
 #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_OFFSETx	GUC_HXG_RESPONSE_MSG_n_DATAn
 #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_VALUEx	GUC_HXG_RESPONSE_MSG_n_DATAn
 
+/**
+ * DOC: VF2PF_QUERY_BAD_PAGES
+ *
+ * This `Relay Message`_ is used by the VF to query bad pages within its
+ * assigned LMEM range for a given tile.
+ *
+ * Bad pages are LMEM pages that were found to be faulty and shall not be used.
+ * They are discovered either at boot time (known bad pages remembered from
+ * previous runs) or dynamically at runtime, so the list can grow while the VF
+ * is running. The PF driver owns the information about all bad pages and, for
+ * the LMEM range provisioned to the VF, reports them as 0-based page offsets
+ * @VF_PFN within that range, so the VF driver can avoid allocating those pages.
+ *
+ * The VF driver shall use @TILE field to indicate which tile it is asking about,
+ * as each tile has its own LMEM range and its own list of bad pages.
+ * The VF driver may only initiate the query sequence and indicate in the @START
+ * field the starting index of the next requested bad page from the list
+ * maintained by the PF driver.
+ *
+ * In the response, the PF driver will return @COUNT bad page PFNs, one per
+ * dword, along with the number of entries that were not included (@REMAINING).
+ * If @REMAINING is non-zero, the VF driver shall send another request with
+ * @START advanced by the number of already received entries.
+ *
+ * The VF driver can use @LIMIT field to limit number of returned entries.
+ * If @LIMIT is unset then PF decides about number of returned entries.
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
+ *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile to query                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | DATA1 = **START** - index of the first requested entry       |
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
+ *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of bad page[START] (0-based offset  |
+ *  |   |       | within the LMEM range assigned to the VF)                    |
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   |       |                                                              |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | n |  31:0 | DATAn = VF_PFN - PFN of bad page[START + x]                  |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES		0x0200u
+
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN		2u
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT	GUC_HXG_REQUEST_MSG_0_DATA0
+#define   VF2PF_QUERY_BAD_PAGES_NO_LIMIT		0u
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_TILE	(0xfu << 28)
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START	(0xfffffffu << 0)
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
2.52.0

