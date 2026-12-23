Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F6A606A334
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 06:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l6wvvaC+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8262810E06A;
	Wed, 23 Dec 2026 06:38:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D61A10E06A;
 Wed, 23 Dec 2026 06:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798007878; x=1829543878;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=5Da8vDzdWnm7Jobl5OF/OwaZ/ba8NOMAclRpFf2Bac0=;
 b=l6wvvaC+X+FYbuS0wd9/PtVdNKM0a+8C5XDSqAb2zX9M2eFI4WGWigu5
 MGeMfV0+cCWoB1rfkJhYTPRvEUavOGqOob2IggImrkMxGIwNx8wNpTxco
 utIWcQ36tf9C/kRq4rkBocNEcPUm3d1yZR9/JhCBwkn6UbauCj1K6bOS+
 Shpf2cdLsmtwnFpn+RUP9Ak4onMWW4FnkytmRs7KZS1N7wwufppysILPM
 33+7wR1cpD19gVb67CCkbw1wIIJlZ2Vi/AgcG4TNcEQ/AJlOafYX8jRf0
 or6CAYSNS7DFdDbfXVcr+Zc4ZjVm1h84uotLkidx2IOJlvhZN6wSTEXSC g==;
X-CSE-ConnectionGUID: UoSBePI+SHa1Z7w6lrt6Bw==
X-CSE-MsgGUID: GLHqci93Qiel3GrOZRNBSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7004900"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7004900"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:37:57 -0800
X-CSE-ConnectionGUID: 1LiOCX1iTlGb4F8zI7JoUA==
X-CSE-MsgGUID: qCewxhy+ROeT87XRF4RgNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19531982"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa009.fm.intel.com with ESMTP; 22 Dec 2026 22:37:55 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com, ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Date: Wed, 23 Dec 2026 12:07:51 +0530
Message-Id: <20261223063751.2047775-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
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

Some DP sinks NACK EDID reads for a while after their link was trained,
even though they already answer DPCD reads. On some 4K DP monitor
behind an LTTPR on a DP-alt port, every EDID read about 100 ms after the
link was trained gets an I2C NACK. The connector then only gets the
640x480 failsafe mode until a later probe happens to read the EDID.
drm_edid_read_ddc() retries the transfers only for a few milliseconds.
If the DPCD says that a sink is connected, retry a failed EDID read a
few times, 100 ms apart, before giving up. Sinks whose EDID can be read
right away are not affected, and for a connected sink without an EDID
the detection takes 300 ms longer.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 27 +++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index a4c70a8133df..f4c9512590aa 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6372,11 +6372,17 @@ bool intel_digital_port_connected(struct intel_encoder *encoder)
 	return ret;
 }
 
+#define INTEL_DP_EDID_READ_TRIES	4
+#define INTEL_DP_EDID_READ_RETRY_MS	100
+
 static const struct drm_edid *
-intel_dp_get_edid(struct intel_dp *intel_dp)
+intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
 {
+	struct intel_display *display = to_intel_display(intel_dp);
 	struct intel_connector *connector = intel_dp->attached_connector;
 	const struct drm_edid *fixed_edid = connector->panel.fixed_edid;
+	const struct drm_edid *drm_edid;
+	int tries = retry ? INTEL_DP_EDID_READ_TRIES : 1;
 
 	/* Use panel fixed edid if we have one */
 	if (fixed_edid) {
@@ -6387,7 +6393,15 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
 		return drm_edid_dup(fixed_edid);
 	}
 
-	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
+	while (true) {
+		drm_edid = drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
+		if (drm_edid || !--tries)
+			return drm_edid;
+
+		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read failed, retrying\n",
+			    connector->base.base.id, connector->base.name);
+		msleep(INTEL_DP_EDID_READ_RETRY_MS);
+	}
 }
 
 static void
@@ -6478,7 +6492,7 @@ intel_dp_update_420(struct intel_dp *intel_dp)
 }
 
 static void
-intel_dp_set_edid(struct intel_dp *intel_dp)
+intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 	struct intel_connector *connector = intel_dp->attached_connector;
@@ -6486,7 +6500,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
 	bool vrr_capable;
 
 	intel_dp_unset_edid(intel_dp);
-	drm_edid = intel_dp_get_edid(intel_dp);
+	drm_edid = intel_dp_get_edid(intel_dp, retry);
 	connector->detect_edid = drm_edid;
 
 	/* Below we depend on display info having been updated */
@@ -6740,7 +6754,8 @@ intel_dp_detect(struct drm_connector *_connector,
 	intel_dp->aux.i2c_nack_count = 0;
 	intel_dp->aux.i2c_defer_count = 0;
 
-	intel_dp_set_edid(intel_dp);
+	/* only retry if the DPCD says there is a sink */
+	intel_dp_set_edid(intel_dp, status == connector_status_connected);
 	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
 		status = connector_status_connected;
 
@@ -6782,7 +6797,7 @@ intel_dp_force(struct drm_connector *_connector)
 	if (connector->base.status != connector_status_connected)
 		return;
 
-	intel_dp_set_edid(intel_dp);
+	intel_dp_set_edid(intel_dp, false);
 
 	intel_dp_dpcd_set_probe(intel_dp, false);
 }
-- 
2.34.1

