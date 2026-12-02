Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C2D606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FIFaN59Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5742C1122A5;
	Wed,  2 Dec 2026 14:59:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E302A10E5B9;
 Wed,  2 Dec 2026 14:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223544; x=1827759544;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TKu9GMAz3NyLqmrlVgvGnsqHi0t4kEUiRFCjLg/VP30=;
 b=FIFaN59Q9l4FwjbWjqWrpJfXg2rN9121WjyFd20qwXhVLWgZlwcr5Lpm
 myW3cX//TGRMtDKghNGG/6jZhO34tmoI01Ya9EM1unQilMTmkv0s5/1HJ
 v5kHB+wXw/PXZyV8FIHvKs/bczGx/n8sXt9DlxpiXF1Yidf5zRj8iEYAO
 fhiauOd6BF4xoo3otXPojJPDzjeEAMcnr3gJ5gph7kewKuE84HOVFTTFG
 8HrZE2Tyrm1DBJ8ku6RNhIPb4PKzyXaTpBZtPZsbaPx2yA1pIH4o/MrDV
 qguwfg8rn7Vu5L26cL8b+KzLJQDm04waS0jpWn2cs2deekUqNqUtGDDwa Q==;
X-CSE-ConnectionGUID: CMmNSuWsSxSpirUwG/YTtA==
X-CSE-MsgGUID: hjAVsmoZQXiLarc8vklZkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5157372"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5157372"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:58 -0800
X-CSE-ConnectionGUID: YKv1DZ4aRwSKbsV/dtYXpA==
X-CSE-MsgGUID: gkZBnmctQkyjoBEAP77V7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13636138"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:57 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 07/11] drm/i915/dsi: add bounds checks to
 mipi_exec_send_packet()
Date: Wed,  2 Dec 2026 16:58:20 +0200
Message-ID: <83738d0d62860523af41d0fa6e5d38bb615880d2.1796223381.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796223381.git.jani.nikula@intel.com>
References: <cover.1796223381.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the passed in size to check for bounds.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index 84dbe1d35f49..1bcf689dbcf1 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -109,10 +109,17 @@ static int mipi_exec_send_packet(struct intel_dsi *intel_dsi, const u8 *data, in
 	ssize_t ret;
 	bool hs_mode;
 
+	if (size && size < 4)
+		return -EINVAL;
+
 	flags = data[0];
 	type = data[1];
 
 	payload_size = *((u16 *)&data[2]);
+
+	if (size && size < payload_size + 4)
+		return -EINVAL;
+
 	payload_data = data + 4;
 
 	seq_port = (flags >> MIPI_PORT_SHIFT) & 3;
-- 
2.47.3

