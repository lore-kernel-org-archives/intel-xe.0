Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C5B606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j4WDPBdC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76EDC10F172;
	Tue,  8 Dec 2026 06:20:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0112410EB47;
 Tue,  8 Dec 2026 06:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796710817; x=1828246817;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=EK7GpRyzNRQZ/rMahvyr7rbTqQE7O6Ot8HEFaL/87PY=;
 b=j4WDPBdCgDPFXKxs71a5Bhd79Elsy3RGOfC34hmz0a4a5+Ahs8Clu831
 91QUh137VvQm/t885lWZLnqdjwGDfweWerb9Rs32KycS1C1r3QG0ILoWM
 d02BbUC12Ojjz7tXVsSTOT3bicXhEyeGkTLMe0rqSruyfieA/k5lmAsve
 XuUdW4O/cyiUBIcZe5AOEJUum2AeNaktKjOn/RKRqQnIF8/8bdY45ulBk
 SXS78oSGc48KNjHmgItTJZSedJSzG1sMF27/BFYfvm6CBGTXYJqaxoRxB
 bJgeo31Ld/7CLBVcBs2JVBOQysNyBRsDlQmanAtgZrTkbTmL5TpBmbjEX w==;
X-CSE-ConnectionGUID: WkZ+oe5OSuip0YcE+UvWWA==
X-CSE-MsgGUID: z+bBRFF7TiuJzAn0KBcrcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5532077"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5532077"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:20:17 -0800
X-CSE-ConnectionGUID: EzfM/TY6RZ+ri3OJZlwtCw==
X-CSE-MsgGUID: fXHyT2s8Rnyefx+WoIjliw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16518959"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 22:20:15 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 08 Dec 2026 11:44:52 +0530
Subject: [PATCH 3/3] drm/i915/tc: Report an unready legacy PHY once and at
 a lower level
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-b4-tc_legacy_phy-v1-3-fc9c413a28ed@intel.com>
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Uma Shankar <uma.shankar@intel.com>, imre.deak@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A legacy port whose PHY never becomes ready is most likely a VBT
describing a port that isn't wired, which the user cannot act on. Still
logging it with drm_err() on every boot and resume makes it look like a
GPU fault.

Keep retrying the port after resume, as the IOM may be slow to ready the
PHY, but report the timeout only once per boot, with drm_info() and a
message pointing at the VBT. Later timeouts are logged at debug level.
Non-legacy ports keep the drm_err(), as there a timeout is a real fault.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_tc.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index 2a0a08ac31a65c44ae7bc5cd2722f85860d74b8e..9437e6c8a9c5336e46d335df1971ab43c2599044 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -60,6 +60,8 @@ struct intel_tc_port {
 	bool legacy_port:1;
 	/* A legacy port whose PHY the IOM never brought up, ignore the port */
 	bool phy_unavailable:1;
+	/* Never cleared, so a legacy PHY timeout is reported once per boot */
+	bool phy_unavailable_reported:1;
 	const char *port_name;
 	enum tc_port_mode mode;
 	enum tc_port_mode init_mode;
@@ -1361,15 +1363,31 @@ static bool tc_phy_wait_for_ready(struct intel_tc_port *tc)
 			      is_ready,
 			      1000, 500 * 1000, false);
 	if (ret) {
-		drm_err(display->drm, "Port %s: timeout waiting for PHY ready\n",
-			tc->port_name);
+		if (!tc->legacy_port) {
+			drm_err(display->drm, "Port %s: timeout waiting for PHY ready\n",
+				tc->port_name);
+			return false;
+		}
 
 		/*
 		 * The IOM brings up the PHY of a legacy port during boot and
 		 * resume, whether or not a sink is connected. If that didn't
 		 * happen, the port isn't usable, so stop trying to connect it.
+		 * This is most likely a wrong VBT, nothing the user can act on,
+		 * so report it only once, at a low level. The PHY is retried
+		 * after resume, as the IOM may be slow, but silently.
 		 */
-		tc->phy_unavailable = tc->legacy_port;
+		if (!tc->phy_unavailable_reported) {
+			drm_info(display->drm,
+				 "Port %s: legacy PHY never became ready, ignoring the port (wrong VBT?)\n",
+				 tc->port_name);
+			tc->phy_unavailable_reported = true;
+		} else {
+			drm_dbg_kms(display->drm,
+				    "Port %s: timeout waiting for legacy PHY ready\n",
+				    tc->port_name);
+		}
+		tc->phy_unavailable = true;
 
 		return false;
 	}

-- 
2.25.1

