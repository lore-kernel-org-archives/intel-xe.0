Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753AD606A684
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nQWZRPbS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3860710EFE8;
	Tue, 22 Dec 2026 18:00:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 467D010F00E
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962393; x=1829498393;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3VLKo9EounAJ+fC0CKqc4g6lRKofBjg3wHofPPzTnQA=;
 b=nQWZRPbSEcBzzlgDtX1zrgQ8qHJZoZCmmrXdmbzHz5IcJX1dr3TfinAr
 TJ5uOnhYA3xmpafDAdsNGE8H+HQ2nKoLTB8H4DdpB7BPokkCfgRVa5Tmr
 rFmYYjX3Ukl5H9BuOvxobA2ctRfrhaA1v0D6+vyT1Ogszf/b52BVIZvJ3
 7NJAXES4T7UB/c4jU0s+gadbbrAb9CHtgk1kixHjbTWk77muH/BA7B2nB
 Q8YY/KrYTQ+4kO/Cp00W7stBZirA/GTL4AbIVhBTk9tTsAD092ulgzj47
 gwZMxzi2N7vRz+3MMkZ8XBC0IIFM4pJUSTacBamoy+kmxgZI2DISi9etT g==;
X-CSE-ConnectionGUID: EKhRiX+5S6mKLxHwebtssQ==
X-CSE-MsgGUID: wmWR7qKURRmIvBNTGd7vxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7083286"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7083286"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:53 -0800
X-CSE-ConnectionGUID: 5Q1o0JsMRHmfhJ8WfeURLQ==
X-CSE-MsgGUID: +d0HGhOuSqWPuJqZ/p0Rzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="10671584"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:51 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 04/13] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay action
 definitions
Date: Tue, 22 Dec 2026 18:59:21 +0100
Message-ID: <20261222175933.888879-5-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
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

Add the VF2PF_QUERY_BAD_PAGES relay request, available from VF/PF ABI
version 1.1, which allows the VF to query the PF for bad pages within
its provisioned LMEM range.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
    Drop TILE field (Piotr)
v3: Clarify that the message shall be relayed by the primary GuC (Piotr)
    Document the reply when PF doesn't track bad pages
v5: Make START the lowest VF_PFN to be reported instead of an index into
    the list maintained by the PF, and require ascending PFNs in the reply
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index 6c2834613081..b8d53da9683e 100644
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
+ * field the lowest @VF_PFN to be reported.
+ *
+ * In the response, the PF driver will return @COUNT bad page PFNs, one per
+ * dword, in ascending order and not lower than @START, along with the number
+ * of bad pages above the last returned one that were not included
+ * (@REMAINING). If @REMAINING is non-zero, the VF driver shall send another
+ * request with @START set to the last received @VF_PFN plus one.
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
+ *  | 1 |  31:0 | DATA1 = **START** - lowest VF_PFN to be reported             |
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
+ *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the first bad page (0-based      |
+ *  |   |       | offset within the LMEM range assigned to the VF)             |
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   |       |                                                              |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | n |  31:0 | DATAn = **VF_PFN** - PFN of the next bad page                |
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

