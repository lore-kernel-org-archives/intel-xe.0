Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEA6606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AJK9evzZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13D5F10EE98;
	Mon, 21 Dec 2026 20:16:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4187210EE8F
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797884179; x=1829420179;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=WVdbhATJu89q8jTqrETJnJp27JjMfNf0FShuVcPwXaU=;
 b=AJK9evzZbTed7S99hbnTFnOJ1zijCTUnWPKI1O3/V0ddJZaPACqzJXFD
 8CRH/BLsgvSNYLvas37kXkaXl0QJysqN1Vo1wpzh4M1nuU6MGrne9rP09
 iIfshIxYyYupf70WsoLJzIYIsdbuhsPjVXqM0jpbwCXmlglnF5Wl7k/Zy
 SV3qqI2n53dAr5Avc2NkosZRvWoZSMZ5KJBEAjh0RZJep9xQ6koRA5i6c
 sqym9LGxQfhvgJ/x9AUUjOwkTYSO9eDUYsUzsHpgpCEKPWpQh5DmO9v16
 ZsbOS7SZxQhhwL2dhYWNZVkyeBCy2IgM3kJkP6tCgtiOLITQl8mv7XJKH Q==;
X-CSE-ConnectionGUID: W72NELU3ReaWZX0l5/KPbA==
X-CSE-MsgGUID: 8xLWL1S4RF2f1Opq2dxN6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917286"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6917286"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:19 -0800
X-CSE-ConnectionGUID: 90ld6y86TA+cIYcnfraEDA==
X-CSE-MsgGUID: oPHmjPNPTjiwKHx4n2Fhng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18732283"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:16:18 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v4 06/13] drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action
 definitions
Date: Mon, 21 Dec 2026 21:14:42 +0100
Message-ID: <20261221201453.691515-7-lukasz.laguna@intel.com>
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

Add the PF2VF_OFFLINE_PAGE relay request, available from VF/PF ABI
version 1.1, which allows the PF to ask the VF either to retire a newly
discovered bad page within its provisioned LMEM range, or to restore a
page once its soft-offline interval expired. The VF replies with the
page retirement or restore status.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
    Replace enum with macros (Piotr)
v3: Support page restoring
    Clarify that the message shall be relayed by the primary GuC (Piotr)
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 94 +++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index add68a281ca5..055745978a1c 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -38,6 +38,7 @@
  * The following actions are supported from VF/PF ABI version 1.1:
  *
  *  * `VF2PF_QUERY_BAD_PAGES`_
+ *  * `PF2VF_OFFLINE_PAGE`_
  */
 
 /**
@@ -261,6 +262,99 @@
 #define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
 #define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
 
+/**
+ * DOC: PF2VF_OFFLINE_PAGE
+ *
+ * This `Relay Message`_ is used by the PF to ask the VF to retire or restore
+ * a page within the LMEM range assigned to the VF.
+ *
+ * The PF driver shall use @VF_PFN field to indicate the page as a 0-based
+ * page offset within the LMEM range assigned to the VF on the tile associated
+ * with the GuC that relays this message, which shall be the primary GuC of that
+ * tile. The @VF_PFN is always in 4K page units.
+ *
+ * The PF driver shall set exactly one of the following @FLAGS:
+ *
+ *   - _`PF2VF_OFFLINE_PAGE_FLAG_RESERVE` - the page was found to be bad, the
+ *     VF driver shall reserve it in its allocator to retire it,
+ *   - _`PF2VF_OFFLINE_PAGE_FLAG_RESTORE` - the PF's soft-offline interval for
+ *     the page expired, the VF driver shall return the page to its allocator,
+ *     also if its retirement is still pending.
+ *
+ * In the response, the VF driver shall report the immediate @STATUS of the
+ * request, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_:
+ *
+ *   - for `PF2VF_OFFLINE_PAGE_FLAG_RESERVE`_ - the page retirement status,
+ *     either `GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED`_,
+ *     `GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING`_ or
+ *     `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_,
+ *   - for `PF2VF_OFFLINE_PAGE_FLAG_RESTORE`_ - the page restore status, either
+ *     `GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED`_, also if the page was already
+ *     available, or `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_.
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
+ *  |   | 27:16 | DATA0 = **FLAGS** - request type                             |
+ *  |   |       |   - bit 0 = `PF2VF_OFFLINE_PAGE_FLAG_RESERVE`_               |
+ *  |   |       |   - bit 1 = `PF2VF_OFFLINE_PAGE_FLAG_RESTORE`_               |
+ *  |   |       |   - other bits are reserved (MBZ)                            |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE` = 0x0201     |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the page to retire or restore    |
+ *  |   |       | (0-based offset within the LMEM range assigned to the VF)    |
+ *  +---+-------+--------------------------------------------------------------+
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | DATA0 = **STATUS** - page retirement or restore status       |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE		0x0201u
+
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN		2u
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS		GUC_HXG_REQUEST_MSG_0_DATA0
+#define   PF2VF_OFFLINE_PAGE_FLAG_RESERVE		(0x1u << 0)
+#define   PF2VF_OFFLINE_PAGE_FLAG_RESTORE		(0x1u << 1)
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn
+
+#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
+#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
+
+/**
+ * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
+ *
+ * The page status, as reported by the VF driver in `PF2VF_OFFLINE_PAGE`_:
+ *
+ *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
+ *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
+ *     retirement will be retried later
+ *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED` = 2 - page retirement or restore
+ *     failed
+ *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED` = 3 - page was restored and is
+ *     available for allocation
+ *
+ * The status is only used by the PF driver for RAS statistics. Since the VF
+ * is not trusted, the PF driver shall not use it to drive any recovery
+ * decisions.
+ */
+#define GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED		0u
+#define GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING		1u
+#define GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED		2u
+#define GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED		3u
+
 /**
  * DOC: GuC Relay Debug Actions
  *
-- 
2.43.0

