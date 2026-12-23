Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69664606A336
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XFnCf3vO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B68E310F1B3;
	Wed, 23 Dec 2026 11:22:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C05810F147
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024964; x=1829560964;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Kn7OE9+n/C6cnfd4CqpcWQ2R01ErYhRhz9GVAyLzk30=;
 b=XFnCf3vO9T8zLnbm5xSNkuEVGgudXoVl6V3aN1REUCHC8ue+3UPbQUL6
 0XwJI1Ts1FxAxZOLU0mOiP/N7Z6N3+R3tOG5xca9XWA5WW1hvDN/SC/HO
 f0YlJZvrnPqM+UWdqg+czZQECe0eRk8I4nWsMsXDDmJBm9bFa4zgaGxxy
 KQEuwq2YxkdFBARhVq4oi8iGdESa6HLaHW0L7qKelOkOVlDPLyn5jzrQJ
 XEcQf+ZTkg+8pQJE54bOqpEAFg5nHNv4BqVdQHU13oc/rimDkccJD6lyz
 voGnSymfw8QE4pm78ID9i4XA3OQhJv+78wMBC4vgE/3WHsH36XQ42dlym w==;
X-CSE-ConnectionGUID: VrRpwpY6TsS94mO2rrf4Dw==
X-CSE-MsgGUID: 2D2McpiUTp6S3L0F6k0LrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179135"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179135"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: FMpCVbMVS3iHi2u60kWX5w==
X-CSE-MsgGUID: FGNT0rN1QEquAlUJzy/4SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215201"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:33 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2 04/19] [DO_NOT_MERGE] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES
 relay action definitions
Date: Wed, 23 Dec 2026 16:49:02 +0530
Message-ID: <20261223111900.1055181-25-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Laguna <lukasz.laguna@intel.com>

Add the VF2PF_QUERY_BAD_PAGES relay request, available from VF/PF ABI
version 1.1, which allows the VF to query the PF for bad pages within
its provisioned LMEM range.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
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
2.52.0

