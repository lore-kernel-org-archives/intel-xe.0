Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2A7606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JFcOVC43
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B529B10E2E6;
	Wed, 23 Dec 2026 11:22:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4E8310F1AF
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024968; x=1829560968;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=aAQXjXMB5wnZxyiD+/peula8gWQcxy2c/sbbPlSUOL0=;
 b=JFcOVC43e6FEadX+ZKU7dw5lX+v6a/GrSSHKgyKH07vrcUdFByQLvuGt
 79bgDolx8/PtrhlqqPaX1tC+uripsT3Y+BOzYWREw3//dYtQCDilAojFt
 3/Zj7Mhutt2B5No7WdtGI53VVrebkHHObOCfgDkC7hby718kp2/vDnHRq
 gcNtVb8jbAPURVhhxJczNwyXOlKwmxgEyZiC49Y4OiYH4wpUykJK/4QO/
 lyhLpYhDQB5lPp9Ih4V0410FUgU0Xrlobl0ifrbsg4uGYPu+cyUXrndmf
 qnSkGar5mJ8f2lVICq72I01DwaM4Doy7HqGaHpMt10DEGoPRevqiOVjLw Q==;
X-CSE-ConnectionGUID: V4oz4C89SlyhXv2O7QSKHw==
X-CSE-MsgGUID: 0S3wtpmSTAK96NLIAja39g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179136"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179136"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: 5DL8D2j7Qm6HQEQDr+gezQ==
X-CSE-MsgGUID: lvi+8UZJS+OuOtkxtbJDyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215207"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:37 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 06/19] [DO_NOT_MERGE] drm/xe/guc: Add PF2VF_OFFLINE_PAGE
 relay action definitions
Date: Wed, 23 Dec 2026 16:49:04 +0530
Message-ID: <20261223111900.1055181-27-tejas.upadhyay@intel.com>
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

Add the PF2VF_OFFLINE_PAGE relay request, available from VF/PF ABI
version 1.1, which allows the PF to ask the VF either to retire a newly
discovered bad page within its provisioned LMEM range, or to restore a
page once its soft-offline interval expired. The VF replies with the
page retirement or restore status.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index b8d53da9683e..1b5215218aec 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -38,6 +38,7 @@
  * The following actions are supported from VF/PF ABI version 1.1:
  *
  *  * `VF2PF_QUERY_BAD_PAGES`_
+ *  * `PF2VF_OFFLINE_PAGE`_
  */
 
 /**
@@ -202,6 +203,9 @@
  * (@REMAINING). If @REMAINING is non-zero, the VF driver shall send another
  * request with @START set to the last received @VF_PFN plus one.
  *
+ * Bad pages that change while the query is in progress are reported to the VF
+ * with `PF2VF_OFFLINE_PAGE`_, so the same page may be reported by both.
+ *
  * If the PF driver doesn't track bad pages, it shall reply with @COUNT and
  * @REMAINING set to 0.
  *
@@ -261,6 +265,99 @@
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
2.52.0

