Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B4A606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nEf9cfcU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 887E81122AC;
	Wed,  2 Dec 2026 14:59:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3354D1122AD;
 Wed,  2 Dec 2026 14:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223552; x=1827759552;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=j6O9Rp9AqAkfEJnfpFdjWaZ09dJVyDedHxHVhiXgYas=;
 b=nEf9cfcUDaubh+n1MzK8rK5hDOtcns/I88o72kUqvybNbxXzaYxIQTSf
 PlFivjo9B0u8+tb1kV/LJbWnq026a6DblsGx0ANPx2HPkk7GjPmrI+AYt
 TBFyrBH8ySz7aQN5O4eByNomNK9R6UwdDrr6TWqofjh5zSya0Hm4JZGv9
 kRoIn948XJmGgixo5NEZX2aKImdYhzThbqh5UHHLZEH+UTWdRYzoy9Mnz
 9SRrFCkFCMJ6gNFJ3FCI7vBoyO9VCY8yL2W18I78pTDaW7ujdKW9moc5l
 3+EnGdgm7R+nWkn1xmjiMWPqjJZuKTWJkxHbl3CDrktHNV/0C9FrqMUjh Q==;
X-CSE-ConnectionGUID: 9WHvliSZSKSHa8P0EZBRqw==
X-CSE-MsgGUID: ubjqBpk9QYCVCqhaSZCh/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5226094"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5226094"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:10 -0800
X-CSE-ConnectionGUID: IP0qYMdQQhamcfHvt68Zdw==
X-CSE-MsgGUID: 2OUum7agRMye1xN7tJMl6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13762843"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:09 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 10/11] drm/i915/dsi: add bounds checks to mipi_exec_i2c()
Date: Wed,  2 Dec 2026 16:58:23 +0200
Message-ID: <db082d229aa214c8e346eab3a58a1e19c32134e5.1796223381.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the	passed in size to check	for bounds.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index f9c731978313..6b4896119db6 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -502,12 +502,22 @@ static int mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data, int size)
 	struct i2c_adapter *adapter;
 	struct i2c_msg msg;
 	int ret;
-	u8 vbt_i2c_bus_num = *(data + 2);
-	u16 target_addr = *(u16 *)(data + 3);
-	u8 reg_offset = *(data + 5);
-	u8 payload_size = *(data + 6);
+	u8 vbt_i2c_bus_num, reg_offset;
+	int payload_size;
+	u16 target_addr;
 	u8 *payload_data;
 
+	if (size && size < 7)
+		return -EINVAL;
+
+	vbt_i2c_bus_num = data[2];
+	target_addr = *(u16 *)(&data[3]);
+	reg_offset = data[5];
+	payload_size = data[6];
+
+	if (size && size < payload_size + 7)
+		return -EINVAL;
+
 	drm_dbg_kms(display->drm, "bus %d target-addr 0x%02x reg 0x%02x data %*ph\n",
 		    vbt_i2c_bus_num, target_addr, reg_offset, payload_size, data + 7);
 
-- 
2.47.3

