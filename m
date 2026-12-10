Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA3B606A68D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dOgkN7N1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86C2A11273E;
	Thu, 10 Dec 2026 10:23:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B4EE1120E4;
 Thu, 10 Dec 2026 10:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796898219; x=1828434219;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0Bo0x7/XvUB8vosKk1Vr55sD3/eF3J99hNJKw5og8m8=;
 b=dOgkN7N1h6PjlkceX34B1FjSOXEMVCZp2K0/jYQp+wu0m40TheY31iVY
 ntzRkiUZ0BI1Eu0n/ue+Q8yk9rUA68K4W3Z5ZwJaDvzTQ2yp7EyAWOsyY
 2/UaT5c0Eb53NOP/e/k+w3Tbt/4RDhEPGYE6UXpxfuMOYoC6J9kfxYBD9
 XHMwTH/l0u+rVCL6MD5mm75c3kVRV1ELcjGaXHcG25AQDShRh+j2srmwW
 3kk1Ql6RPNok9wG+El4fGhOe+70GB4NvGVurIyIwafV8SlqJHs/M16O+y
 USlyWGrSomscsJH8aeIN4pmfPKie3fsg+x6qh15ZEN5XUxh+RYX3W8tXc w==;
X-CSE-ConnectionGUID: J9UMJwHZT7SFF00jWMVPwg==
X-CSE-MsgGUID: pZfwLI1uRL6whCOOAGOWMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5800158"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5800158"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:23:38 -0800
X-CSE-ConnectionGUID: PFSZLV7IRkqWd/jhfJrwJg==
X-CSE-MsgGUID: 1KUtwaGbSSudAhNBg3PNkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15573402"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:23:36 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@intel.com>,
 Suraj Kandpal <suraj.kandpal@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [PATCH v1 1/1] drm/i915: override LT's default vswing/pre-emphasis
 when requested
Date: Thu, 10 Dec 2026 11:23:08 +0100
Message-ID: <20261210102308.2556779-2-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261210102308.2556779-1-michal.grzelak@linux.intel.com>
References: <20261210102308.2556779-1-michal.grzelak@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for vswing/pre-emphasis override for NVL+.

Add an accessor function for LT to read the requested table from VBT#57.

There are no changes to intel_ddi_dp_level() since entry's row selection
logic is same as if no override has been requested.

Register values do not extend beyond lowest byte although each value is
stored on 4 bytes-wide entry. Hence cast each register value from u32
into u8 when parsing requested table and set according field of port's
buffer with it.

Change layout of NVL+ VS/PE-O's tables to use 3 tables.

Use 1st table exclusively for eDP.

Use 3rd table for DP 2.0 or higher. Otherwise use 2nd table for DP 1.4.

Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_bios.c     | 46 +++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_bios.h     |  3 ++
 .../drm/i915/display/intel_ddi_buf_trans.c    | 16 +++++++
 3 files changed, 65 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index bcb379ec097a..ea4462ffc15b 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -3938,6 +3938,52 @@ validate_vspeo(const struct intel_bios_encoder_data *devdata, bool has_dp)
 	return true;
 }
 
+const struct intel_ddi_buf_trans *
+intel_bios_get_lt_vspeo(const struct intel_bios_encoder_data *devdata,
+			bool has_dp, bool is_uhbr, bool has_edp)
+{
+	struct intel_display *display = devdata->display;
+	union intel_ddi_buf_trans_entry *entries = devdata->entries;
+	struct intel_ddi_buf_trans *vspeo = devdata->vspeo;
+	const u32 *tables = display->vbt.vspeo.tables;
+	int num_columns = display->vbt.vspeo.num_columns;
+	int num_rows = display->vbt.vspeo.num_rows;
+	size_t offset = 0;
+	int level, idx;
+
+	if (!validate_vspeo(devdata, has_dp))
+		return NULL;
+
+	if (has_edp)
+		idx = 0;
+	else if (is_uhbr)
+		idx = 2;
+	else
+		idx = 1;
+
+	offset += idx * num_rows * num_columns;
+
+	for (level = 0; level < num_rows; level++) {
+		u32 main_cursor = tables[offset];
+		u32 pre_cursor = tables[offset + 1];
+		u32 post_cursor = tables[offset + 2];
+		u32 txswing = tables[offset + 3];
+		u32 txswing_level = tables[offset + 4];
+
+		entries[level].lt.main_cursor = main_cursor;
+		entries[level].lt.pre_cursor = pre_cursor;
+		entries[level].lt.post_cursor = post_cursor;
+		entries[level].lt.txswing = txswing;
+		entries[level].lt.txswing_level = txswing_level;
+
+		offset += num_columns;
+	}
+
+	vspeo->entries = entries;
+
+	return vspeo;
+}
+
 const struct intel_ddi_buf_trans *
 intel_bios_get_c20_vspeo(const struct intel_bios_encoder_data *devdata,
 			 bool has_dp, bool is_uhbr)
diff --git a/drivers/gpu/drm/i915/display/intel_bios.h b/drivers/gpu/drm/i915/display/intel_bios.h
index 196b8b3f434f..261b037d6560 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.h
+++ b/drivers/gpu/drm/i915/display/intel_bios.h
@@ -73,6 +73,9 @@ bool intel_bios_get_dsc_params(struct intel_encoder *encoder,
 const struct intel_bios_encoder_data *
 intel_bios_encoder_data_lookup(struct intel_display *display, enum port port);
 
+const struct intel_ddi_buf_trans *
+intel_bios_get_lt_vspeo(const struct intel_bios_encoder_data *devdata,
+			bool has_dp, bool is_uhbr, bool has_edp);
 const struct intel_ddi_buf_trans *
 intel_bios_get_c20_vspeo(const struct intel_bios_encoder_data *devdata,
 			 bool has_dp, bool is_uhbr);
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
index cc5912178d9c..2a3de8df3d29 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
@@ -1848,12 +1848,28 @@ mtl_get_c20_buf_trans_override(struct intel_encoder *encoder,
 	return intel_bios_get_c20_vspeo(devdata, has_dp, is_uhbr);
 }
 
+static const struct intel_ddi_buf_trans *
+xe3plpd_get_lt_buf_trans_override(struct intel_encoder *encoder,
+				  const struct intel_crtc_state *crtc_state,
+				  int *n_entries)
+{
+	const struct intel_bios_encoder_data *devdata = encoder->devdata;
+	bool has_dp, is_uhbr, has_edp;
+
+	has_dp = intel_crtc_has_dp_encoder(crtc_state);
+	is_uhbr = intel_dp_is_uhbr(crtc_state);
+	has_edp = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP);
+
+	return intel_bios_get_lt_vspeo(devdata, has_dp, is_uhbr, has_edp);
+}
+
 void intel_ddi_buf_trans_init(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
 
 	if (HAS_LT_PHY(display)) {
 		encoder->get_buf_trans = xe3plpd_get_lt_buf_trans;
+		encoder->get_buf_trans_override = xe3plpd_get_lt_buf_trans_override;
 	} else if (DISPLAY_VER(display) >= 14) {
 		if (intel_encoder_is_c10phy(encoder)) {
 			encoder->get_buf_trans = mtl_get_c10_buf_trans;
-- 
2.45.2

