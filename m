Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FFE606A68D
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 07:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DKkk0j18
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82EF610F095;
	Tue, 29 Dec 2026 07:33:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73D8510F095;
 Tue, 29 Dec 2026 07:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798529613; x=1830065613;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zxdzKHhTkAI+YdTcVXjIaa9ao7Z+ddek8YNdIYEIrNI=;
 b=DKkk0j189hob4LbGIBgiHI3YFR3pak+FuITSzGeiRljNyL7zM25YLChi
 sfdVWVgn1WBBVfNobeLwAmA8ChGSfjb6dJgx4CitfevXmxIoAKBZcpdOr
 Y8bmMEIcbXCv95GTeP4RKJwQW+rw9WSDZ97hBBmRdQzovMu/ek6MPVKu9
 gBgfbDyiojbLhhOO7VJhUn2hHxgZVSVNfc1cifiaXVoy7Jqw90s6phb0d
 w+xDf2Vg0BBnijZRPZmpqKeovsBYvMm6L/3FsWeoSa2xoMwTksvXq1H71
 T/6XaX5XfYkqh5ykdRMw+ox9NPtbw23H0EKcvqrBH1bZw2WDlI90TWQzX A==;
X-CSE-ConnectionGUID: SbPIOT8QRzO/VUjAAVvdug==
X-CSE-MsgGUID: YSOmFPAwTA+NqpxYrf51zw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7356854"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7356854"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:33:33 -0800
X-CSE-ConnectionGUID: u12a0RSbQ5CAO2dp2fdWKA==
X-CSE-MsgGUID: iru5pSorTl+B46fybMvSNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20724753"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 28 Dec 2026 23:33:30 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>,
 Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH v3] drm/i915/dp: Retry reading the EDID of a connected sink
Date: Tue, 29 Dec 2026 13:03:08 +0530
Message-Id: <20261229073307.9959-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223063751.2047775-1-suraj.kandpal@intel.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some DP sinks, or the LTTPRs in front of them, NACK EDID reads for a
while even though DPCD reads already work. On a 4K DP monitor behind an
LTTPR on a DP-alt port, EDID reads get I2C NACKs for up to about 200 ms
after the link was trained, and again after the link has been idle.
drm_edid_read_ddc() retries the transfers only for a few milliseconds,
so the connector then only gets the fallback modes, with 640x480
preferred, until a later probe happens to read the EDID.

If the sink is detected as connected and the failed read got any I2C
NACKs, retry it up to three times, 100 ms apart, unless the port got
disconnected in the meantime. DEFERs are part of a normal read, so they
don't count. Reset the NACK and DEFER counts before each read, so the
retry and the DP compliance code only see the last read. Don't start a
retry later than about 350 ms after the first read, however long the
reads take.

Sinks whose EDID can be read right away are not affected, and neither
is a read that fails without any NACK. For a sink that keeps NACKing,
the detection takes up to about 350 ms longer.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>
---
v2 -> v3:
- Only retry after I2C NACKs, not DEFERs, and stop once the port is
  disconnected (Sashiko)
- Don't start a retry later than about 350 ms after the first read
- Add a FIXME to keep track of the workaround (Arun)
- Reword the commit message

v1 -> v2:
- Only retry if the failed read got I2C NACKs or DEFERs, and reset
  their counts before each read (Sashiko)

 drivers/gpu/drm/i915/display/intel_dp.c | 42 +++++++++++++++++++++----
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index b643d9d9a663..739c5d74d557 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6371,11 +6371,21 @@ bool intel_digital_port_connected(struct intel_encoder *encoder)
 	return ret;
 }
 
+#define INTEL_DP_EDID_READ_TRIES	4
+#define INTEL_DP_EDID_READ_RETRY_MS	100
+#define INTEL_DP_EDID_READ_TIMEOUT_MS	350
+
 static const struct drm_edid *
-intel_dp_get_edid(struct intel_dp *intel_dp)
+intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
 {
+	struct intel_display *display = to_intel_display(intel_dp);
 	struct intel_connector *connector = intel_dp->attached_connector;
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
 	const struct drm_edid *fixed_edid = connector->panel.fixed_edid;
+	const struct drm_edid *drm_edid;
+	int tries = retry ? INTEL_DP_EDID_READ_TRIES : 1;
+	unsigned long retry_until = jiffies +
+		msecs_to_jiffies(INTEL_DP_EDID_READ_TIMEOUT_MS - INTEL_DP_EDID_READ_RETRY_MS);
 
 	/* Use panel fixed edid if we have one */
 	if (fixed_edid) {
@@ -6386,7 +6396,27 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
 		return drm_edid_dup(fixed_edid);
 	}
 
-	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
+	/*
+	 * FIXME: Workaround for sinks that NACK EDID reads for a while, even
+	 * though DPCD reads already work. Drop it once the cause is understood
+	 * and handled properly.
+	 */
+	while (true) {
+		if (retry) {
+			intel_dp->aux.i2c_nack_count = 0;
+			intel_dp->aux.i2c_defer_count = 0;
+		}
+
+		drm_edid = drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
+		if (drm_edid || !--tries || !intel_dp->aux.i2c_nack_count ||
+		    time_after(jiffies, retry_until) ||
+		    !intel_digital_port_connected(encoder))
+			return drm_edid;
+
+		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read failed, retrying\n",
+			    connector->base.base.id, connector->base.name);
+		msleep(INTEL_DP_EDID_READ_RETRY_MS);
+	}
 }
 
 static void
@@ -6477,7 +6507,7 @@ intel_dp_update_420(struct intel_dp *intel_dp)
 }
 
 static void
-intel_dp_set_edid(struct intel_dp *intel_dp)
+intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 	struct intel_connector *connector = intel_dp->attached_connector;
@@ -6485,7 +6515,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
 	bool vrr_capable;
 
 	intel_dp_unset_edid(intel_dp);
-	drm_edid = intel_dp_get_edid(intel_dp);
+	drm_edid = intel_dp_get_edid(intel_dp, retry);
 	connector->detect_edid = drm_edid;
 
 	/* Below we depend on display info having been updated */
@@ -6739,7 +6769,7 @@ intel_dp_detect(struct drm_connector *_connector,
 	intel_dp->aux.i2c_nack_count = 0;
 	intel_dp->aux.i2c_defer_count = 0;
 
-	intel_dp_set_edid(intel_dp);
+	intel_dp_set_edid(intel_dp, status == connector_status_connected);
 	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
 		status = connector_status_connected;
 
@@ -6781,7 +6811,7 @@ intel_dp_force(struct drm_connector *_connector)
 	if (connector->base.status != connector_status_connected)
 		return;
 
-	intel_dp_set_edid(intel_dp);
+	intel_dp_set_edid(intel_dp, false);
 
 	intel_dp_dpcd_set_probe(intel_dp, false);
 }
-- 
2.34.1

