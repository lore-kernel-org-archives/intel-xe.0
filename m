Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0676606A321
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bocgyWrr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CCEF10E8EA;
	Sun,  6 Dec 2026 10:27:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE3FB10E842
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796552824; x=1828088824;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=iADQKJGerZA1UDXWutlvo/LUxKKxvJxPCUxmy8iryw8=;
 b=bocgyWrrjiqMU1jCixgWFPbAFQLf8wXMQAVgp9HNXXjnHzSf2eoZYzZ6
 WyHTebrnSISDXAn81kZURAWfX65BScKw3kCzOTSOu9iuzFwuAKr1YcV/+
 8+sccTTipZT5IoUxOBBmXDzKLWzMK0hhiU98hveemf5D0tU1PANFTKGSC
 d/MDLf5YrK7ssTaWO/PRqCg1tFKemQ8iX6PSgEcR0kbfhlHvbnl17XNQg
 GxfMxxZsIyjHzRAGvIDf5tw7HSLhoUVozAef2aGlhP7zpEd5FmIu4pKK6
 nMf0fgogqnd8+ZuaPBi8nLVjCZUXY7QzVi7HmDoOnya3Dz43vzs/UQt6h g==;
X-CSE-ConnectionGUID: fYgBi0PXS+WqaXuRW399Zg==
X-CSE-MsgGUID: Mk4Vm6nVSeGVDfCVdVBdVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5483115"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5483115"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:04 -0800
X-CSE-ConnectionGUID: bUEybAJ7TsCBEentKFtdjg==
X-CSE-MsgGUID: s1BiRuxySbi8LCyE+86BAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14665628"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:03 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 lukasz.laguna@intel.com, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [RFC 3/6] drm/xe/abi: Add PF2VF_OFFLINE_PAGE and
 VF2PF_PAGE_OFFLINE_DONE relay actions
Date: Sun,  6 Dec 2026 15:56:49 +0530
Message-ID: <20261206102648.274371-11-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the relay actions used to keep VFs up to date about bad pages in
their LMEM after they queried them with VF2PF_QUERY_BAD_PAGES:

 - PF2VF_OFFLINE_PAGE: the PF pushes a newly discovered bad page to a
   running VF, which replies with its immediate retirement status.
 - VF2PF_PAGE_OFFLINE_DONE: the VF reports the final status of a page
   it previously reported as pending, or a failed retirement of a page
   received from VF2PF_QUERY_BAD_PAGES.

The status is used by the PF for RAS telemetry only, as the VF is not
trusted.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 110 ++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index 85be0ea3ceb6..a7772358d484 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -34,6 +34,12 @@
  *
  *  * `VF2PF_HANDSHAKE`_
  *  * `VF2PF_QUERY_RUNTIME`_
+ *
+ * The following actions are supported from VF/PF ABI version 1.1:
+ *
+ *  * `VF2PF_QUERY_BAD_PAGES`_
+ *  * `VF2PF_PAGE_OFFLINE_DONE`_
+ *  * `PF2VF_OFFLINE_PAGE`_
  */
 
 /**
@@ -255,6 +261,110 @@
 #define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
 #define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
 
+/**
+ * DOC: VF/PF bad page status
+ *
+ * Status of a bad page reported by the VF. The PF uses it for RAS telemetry
+ * only, as the VF is not trusted.
+ *
+ *  - _`VFPF_PAGE_STATUS_RETIRED` = 0 - page is retired in the VF
+ *  - _`VFPF_PAGE_STATUS_PENDING` = 1 - page can't be retired now, VF will retry
+ *  - _`VFPF_PAGE_STATUS_FAILED` = 2 - page retirement failed
+ */
+#define VFPF_PAGE_STATUS_RETIRED			0u
+#define VFPF_PAGE_STATUS_PENDING			1u
+#define VFPF_PAGE_STATUS_FAILED				2u
+
+/**
+ * DOC: VF2PF_PAGE_OFFLINE_DONE
+ *
+ * This `Relay Message`_ is used by the VF to report the final status of a bad
+ * page that it previously reported as `VFPF_PAGE_STATUS_PENDING`_, or a failed
+ * retirement of a page received from `VF2PF_QUERY_BAD_PAGES`_.
+ *
+ * The @STATUS can be either `VFPF_PAGE_STATUS_RETIRED`_ or
+ * `VFPF_PAGE_STATUS_FAILED`_. Reports for unknown pages are dropped.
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
+ *  |   | 27:16 | DATA0 = **STATUS** - final status of the page                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE` = 0x0201|
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile                         |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | MBZ                                                          |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the bad page (0-based offset     |
+ *  |   |       | within the LMEM range assigned to the VF)                    |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0201u
+
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN		3u
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS	GUC_HXG_EVENT_MSG_0_DATA0
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_TILE	(0xfu << 28)
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_MBZ		(0xfffffffu << 0)
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn
+
+/**
+ * DOC: PF2VF_OFFLINE_PAGE
+ *
+ * This `Relay Message`_ is used by the PF to notify a running VF about a bad
+ * page newly discovered within the LMEM range assigned to the VF. The VF shall
+ * retire the page and reply with its immediate status:
+ * `VFPF_PAGE_STATUS_RETIRED`_, `VFPF_PAGE_STATUS_PENDING`_ or
+ * `VFPF_PAGE_STATUS_FAILED`_.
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
+ *  |   | 27:16 | DATA0 = **FLAGS** - reserved, MBZ                            |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE` = 0x0400     |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile                         |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | MBZ                                                          |
+ *  +---+-------+--------------------------------------------------------------+
+ *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the bad page (0-based offset     |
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
+ *  |   |  27:0 | DATA0 = **STATUS** - immediate status of the page            |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE		0x0400u
+
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN		3u
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS		GUC_HXG_REQUEST_MSG_0_DATA0
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE		(0xfu << 28)
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_MBZ		(0xfffffffu << 0)
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn
+
+#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
+#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
+
 /**
  * DOC: GuC Relay Debug Actions
  *
-- 
2.52.0

