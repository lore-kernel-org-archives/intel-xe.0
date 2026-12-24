Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDCB606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 04:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H0W8WnRH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 142D310E622;
	Thu, 24 Dec 2026 04:49:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB5F310E17F;
 Thu, 24 Dec 2026 04:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798087759; x=1829623759;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=mTexSXNxjqY+Pb5GT5NaWA3yhnq925eE1GociIk8b3g=;
 b=H0W8WnRH2nnV8hhAlhlULp5itlJnVS1/NRmhvSGCxxjgxcwmmKM1DfEE
 GdoHUC+c4Eoz/RHPawXRUcahMxhUkZ/BvZRxC9ucOkp6cC6WyHvk5uIde
 yReUYExmZ2f2yy6Qotv9sXSCvBsWHrW4zFu7iOkh4JcwQkCn4omkfl6be
 Ua11ZNeZYSvOcCQOhsJXj+JM0yXdawR3NbqMTy3c+Nweww1NbC/Bm2HHD
 HInCoiSvpL4iACzN8EqZ0gkEY3yaZ7GQNExBzIo8H0IjVvZdhfGLO8TA1
 z1JQJGVkScUWILhnRDxcI6WVQ2zX7yiJs+tOKJg7iRlKC192oCxUTwWns w==;
X-CSE-ConnectionGUID: kKUdlQx5SFSE/7EVj65RlA==
X-CSE-MsgGUID: VBX/j6lgRqapvlBVaVekvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7202449"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7202449"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:49:19 -0800
X-CSE-ConnectionGUID: 0bha7AwEQcyg3pY/Ey11OQ==
X-CSE-MsgGUID: IdAtznvNQmOP2u+zjKWFFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19976898"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 23 Dec 2026 20:49:17 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v2] drm/i915/dp: Retry reading the EDID of a connected sink
Date: Thu, 24 Dec 2026 10:19:13 +0530
Message-Id: <20261224044913.3058476-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some DP sinks NACK EDID reads for a while after their link was trained,
even though they already answer DPCD reads. On some 4K DP monitor
behind an LTTPR on a DP-alt port, every EDID read about 100 ms after the
link was trained gets an I2C NACK. The connector then only gets the
640x480 failsafe mode until a later probe happens to read the EDID.
drm_edid_read_ddc() retries the transfers only for a few milliseconds.
If the DPCD says that a sink is connected and the failed read got I2C
NACKs or DEFERs, retry it a few times, 100 ms apart, before giving up.
Reset the NACK and DEFER counts before each read, so the retry and the
DP compliance code only see the last read. Sinks whose EDID can be read
right away are not affected, and neither are a corrupt EDID, a
disconnect or a forced off connector, as those don't NACK. For a sink
that keeps NACKing, the detection takes 300 ms longer.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v1 -> v2:
- Only retry if the failed read got I2C NACKs or DEFERs, and reset
  their counts before each read (Sashiko)

 drivers/gpu/drm/i915/display/intel_dp.c | 40 +++++++++++++++++++++----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index a4c70a8133df..a752ab29887c 100644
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
@@ -6387,7 +6393,28 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
 		return drm_edid_dup(fixed_edid);
 	}
 
-	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
+	while (true) {
+		/* Count the NACKs and DEFERs of the last read only */
+		if (retry) {
+			intel_dp->aux.i2c_nack_count = 0;
+			intel_dp->aux.i2c_defer_count = 0;
+		}
+
+		drm_edid = drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
+
+		/*
+		 * Only a sink that NACKed or deferred the read may answer later.
+		 * A corrupt EDID, a disconnect or a forced off connector won't get
+		 * any better.
+		 */
+		if (drm_edid || !--tries ||
+		    (!intel_dp->aux.i2c_nack_count && !intel_dp->aux.i2c_defer_count))
+			return drm_edid;
+
+		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read failed, retrying\n",
+			    connector->base.base.id, connector->base.name);
+		msleep(INTEL_DP_EDID_READ_RETRY_MS);
+	}
 }
 
 static void
@@ -6478,7 +6505,7 @@ intel_dp_update_420(struct intel_dp *intel_dp)
 }
 
 static void
-intel_dp_set_edid(struct intel_dp *intel_dp)
+intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 	struct intel_connector *connector = intel_dp->attached_connector;
@@ -6486,7 +6513,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
 	bool vrr_capable;
 
 	intel_dp_unset_edid(intel_dp);
-	drm_edid = intel_dp_get_edid(intel_dp);
+	drm_edid = intel_dp_get_edid(intel_dp, retry);
 	connector->detect_edid = drm_edid;
 
 	/* Below we depend on display info having been updated */
@@ -6740,7 +6767,8 @@ intel_dp_detect(struct drm_connector *_connector,
 	intel_dp->aux.i2c_nack_count = 0;
 	intel_dp->aux.i2c_defer_count = 0;
 
-	intel_dp_set_edid(intel_dp);
+	/* only retry if the DPCD says there is a sink */
+	intel_dp_set_edid(intel_dp, status == connector_status_connected);
 	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
 		status = connector_status_connected;
 
@@ -6782,7 +6810,7 @@ intel_dp_force(struct drm_connector *_connector)
 	if (connector->base.status != connector_status_connected)
 		return;
 
-	intel_dp_set_edid(intel_dp);
+	intel_dp_set_edid(intel_dp, false);
 
 	intel_dp_dpcd_set_probe(intel_dp, false);
 }
-- 
2.34.1

