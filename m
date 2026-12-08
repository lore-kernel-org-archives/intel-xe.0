Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B519F606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HNa5jrak
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7148210E1ED;
	Tue,  8 Dec 2026 06:20:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90DFD10EAB1;
 Tue,  8 Dec 2026 06:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796710815; x=1828246815;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=R71o6MLKbg4sfTUCYvBEG7qJ2Xn7UhJqj8YVWv+Zz0s=;
 b=HNa5jrakLgDEteRtxe7u1eViBYo/B6USAIbT9uR4/MG4e9KlBIhjJ1VX
 91nRyBex24eZbAio2eIac+fmq6ubbo7BFxuhbCbd5Ok8p/HrsUeRlx2qQ
 i0sa4OvdoNwcM8BQUIzaYjEzNYqIOynLcOHV8q1BycqFJc2svktnmmrYr
 EkSELi4O9rrfXg+z9b79gXCRXh8hI99ZX+K+sLoM2ccinz+hrBoRrWn65
 WFLb20Zkjp2VUcQNHL33LbiUI5BhdK7LpnKDeDaMTy9fVfpxJ8T5dHDbe
 BOl9NANVKUt0SsTAq4oEzOkphkCCjhoQ7VRGSdDXLvjmQO7uLU018dPin A==;
X-CSE-ConnectionGUID: 2cnSLFrgSaSs0THlclWr3A==
X-CSE-MsgGUID: kdCzf21nQc6buMEnBXeFkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5532070"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5532070"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:20:15 -0800
X-CSE-ConnectionGUID: 2D6CYAGjTzuDJhQtgvZ3ZQ==
X-CSE-MsgGUID: a5hXxylSQKGUtWbyQEP1Mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16518940"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 22:20:09 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 08 Dec 2026 11:44:50 +0530
Subject: [PATCH 1/3] drm/i915/tc: Ignore a legacy port whose PHY never
 becomes ready
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-b4-tc_legacy_phy-v1-1-fc9c413a28ed@intel.com>
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Uma Shankar <uma.shankar@intel.com>, imre.deak@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>, 
 Victor Carreras <vicajilau@gmail.com>
X-Mailer: b4 0.15-dev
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For a legacy TC port the IOM firmware is expected to bring up the PHY
during boot and resume, whether or not a sink is connected, so the
driver waits for it and assumes it is ready when connecting. If the
firmware never does that, e.g. because the VBT declares a legacy DP port
that isn't wired on the board, every connect attempt still enables the
AUX power well, which times out after 500 ms, and hits
drm_WARN_ON(tc->mode == TC_PORT_LEGACY). This repeats on every
connector probe, and on every boot and resume.

The DP port is still registered as a connector, it just always reports
as disconnected in these scenarios.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17441
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
Tested-by: Victor Carreras <vicajilau@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_tc.c | 42 ++++++++++++++++++++++++++++++---
 1 file changed, 39 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index f878494bcb388004b4458d9aca4ffadb379d18ce..1c0695efa80dc9d6ad5cfbdd319dca7716793823 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -58,6 +58,8 @@ struct intel_tc_port {
 	struct delayed_work link_reset_work;
 	int link_refcount;
 	bool legacy_port:1;
+	/* A legacy port whose PHY the IOM never brought up, ignore the port */
+	bool phy_unavailable:1;
 	const char *port_name;
 	enum tc_port_mode mode;
 	enum tc_port_mode init_mode;
@@ -920,6 +922,12 @@ static bool adlp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 		return true;
 	}
 
+	if (tc->phy_unavailable) {
+		drm_dbg_kms(display->drm, "Port %s: PHY unavailable, not connecting\n",
+			    tc->port_name);
+		return false;
+	}
+
 	port_wakeref = intel_display_power_get(display, port_power_domain);
 
 	if (!adlp_tc_phy_take_ownership(tc, true) &&
@@ -929,8 +937,15 @@ static bool adlp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 		goto out_put_port_power;
 	}
 
-	if (!tc_phy_is_ready(tc) &&
-	    !drm_WARN_ON(display->drm, tc->mode == TC_PORT_LEGACY)) {
+	if (!tc_phy_is_ready(tc)) {
+		if (tc->legacy_port) {
+			/* Display is the only possible owner, the IOM never readied the PHY */
+			drm_dbg_kms(display->drm, "Port %s: legacy PHY not ready, ignoring port\n",
+				    tc->port_name);
+			tc->phy_unavailable = true;
+			goto out_release_phy;
+		}
+
 		drm_dbg_kms(display->drm, "Port %s: PHY not ready\n",
 			    tc->port_name);
 		goto out_release_phy;
@@ -1335,6 +1350,9 @@ static bool tc_phy_wait_for_ready(struct intel_tc_port *tc)
 	bool is_ready;
 	int ret;
 
+	if (tc->phy_unavailable)
+		return false;
+
 	ret = poll_timeout_us(is_ready = tc_phy_is_ready(tc),
 			      is_ready,
 			      1000, 500 * 1000, false);
@@ -1342,6 +1360,13 @@ static bool tc_phy_wait_for_ready(struct intel_tc_port *tc)
 		drm_err(display->drm, "Port %s: timeout waiting for PHY ready\n",
 			tc->port_name);
 
+		/*
+		 * The IOM brings up the PHY of a legacy port during boot and
+		 * resume, whether or not a sink is connected. If that didn't
+		 * happen, the port isn't usable, so stop trying to connect it.
+		 */
+		tc->phy_unavailable = tc->legacy_port;
+
 		return false;
 	}
 
@@ -1460,6 +1485,9 @@ hpd_mask_to_target_mode(struct intel_tc_port *tc, u32 live_status_mask)
 	if (mode != TC_PORT_DISCONNECTED)
 		return mode;
 
+	if (tc->phy_unavailable)
+		return TC_PORT_DISCONNECTED;
+
 	return default_tc_mode(tc);
 }
 
@@ -1482,11 +1510,16 @@ static void tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 	tc->mode = hpd_mask_to_target_mode(tc, live_status_mask);
 
 	connected = tc->phy_ops->connect(tc, required_lanes);
-	if (!connected && tc->mode != default_tc_mode(tc)) {
+	if (!connected && tc->mode != default_tc_mode(tc) && !tc->phy_unavailable) {
 		tc->mode = default_tc_mode(tc);
 		connected = tc->phy_ops->connect(tc, required_lanes);
 	}
 
+	if (!connected && tc->phy_unavailable) {
+		tc->mode = TC_PORT_DISCONNECTED;
+		return;
+	}
+
 	drm_WARN_ON(display->drm, !connected);
 }
 
@@ -1588,6 +1621,9 @@ void intel_tc_port_init_mode(struct intel_digital_port *dig_port)
 	drm_WARN_ON(display->drm, tc->lock_wakeref);
 	drm_WARN_ON(display->drm, tc->link_refcount);
 
+	/* Retry after boot and resume, the IOM may have readied the PHY by now */
+	tc->phy_unavailable = false;
+
 	tc_phy_get_hw_state(tc);
 	/*
 	 * Save the initial mode for the state check in

-- 
2.25.1

