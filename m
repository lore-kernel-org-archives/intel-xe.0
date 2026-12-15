Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1D3606A32C
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 15:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KAS8SWMs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DF96112045;
	Tue, 15 Dec 2026 15:38:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 520E010ECD7;
 Tue, 15 Dec 2026 15:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349087; x=1828885087;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5YNk7+xEXVvLvxBfGv80XNy/X0e+8rJGbgAhpEP9P3o=;
 b=KAS8SWMsMsUkS5CfxFKir8NOGynw5IxITWWuwqSxYYtm8eHVb2jZD6z9
 3+aYP3To3EVTvkvTPrpcOT7y2sfzIQrzD7aRm+mg8vr31VqDK+PKvUOyq
 0BZ0shL81FzjV8WC+qds8PaMXYZ7npN3ifeWHkuMQNilqFqhlVmW5+CqZ
 D8KAvFhg5QBwLQK8gI4xdhMvzUoFC3aX1Ccf20pqIHgMHoNXPkbNKxYQW
 ge9xd9IjiE17s57SNwtO5OhC6uWGeGq3ZzaO+k8C/JhQo86PpxMPqAhew
 ik7MHV4TSHcFxfAQhwrIB8B/m863/kjX7BJ8mx9Wk92fKTXXmPNyvdKHg g==;
X-CSE-ConnectionGUID: BNT66UR8QP+6nFmypq0D+w==
X-CSE-MsgGUID: wr5A7VEzQYKuNqilOygSjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6430859"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6430859"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:38:07 -0800
X-CSE-ConnectionGUID: P2ciU0skQaujndG/oPxYHQ==
X-CSE-MsgGUID: w6jpUKV8Sga2fJkcTNpbzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17213977"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.164])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:38:05 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org,
	Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2 4/4] drm/i915/de: Nuke driver_is_i915()
Date: Tue, 15 Dec 2026 17:37:45 +0200
Message-ID: <20261215153745.13501-4-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Now that both i915 and xe use the same mmio funcs for
TGL+ we can unify the intel_de_init() if-ladders for
the two drivers and get rid of driver_is_i915().

Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_de.c | 61 +++++++++----------------
 1 file changed, 21 insertions(+), 40 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i915/display/intel_de.c
index fd6c1ed26ad4..e50a44303f5a 100644
--- a/drivers/gpu/drm/i915/display/intel_de.c
+++ b/drivers/gpu/drm/i915/display/intel_de.c
@@ -594,15 +594,6 @@ static const struct intel_mmio_funcs ptl_mmio_funcs = {
 	.write = ptl_mmio_write,
 };
 
-static bool driver_is_i915(void)
-{
-#ifdef I915
-	return true;
-#else
-	return false;
-#endif
-}
-
 void intel_de_init(struct intel_display *display)
 {
 	display->mmio.regs = intel_parent_mmio_regs(display);
@@ -610,38 +601,28 @@ void intel_de_init(struct intel_display *display)
 	spin_lock_init(&display->mmio.lock);
 
 	/*
-	 * TODO: enable unclaimed register detection
-	 * (ideally without the lock) for xe and get
-	 * rid of driver_is_i915().
+	 * TODO: On BMG FPGA_DBG_RM_NOCLAIM is stuck on
+	 * while PG1 is disabled. Thus unclaimed register
+	 * detection will give false positives while DC5/6
+	 * is possible. For now disable it altogether.
 	 */
-	if (driver_is_i915()) {
-		if (DISPLAY_VER(display) >= 12)
-			display->mmio.funcs = &tgl_mmio_funcs;
-		else if (DISPLAY_VER(display) >= 9 ||
-			 display->platform.broadwell || display->platform.haswell)
-			display->mmio.funcs = &hsw_mmio_funcs;
-		else if (display->platform.valleyview || display->platform.cherryview)
-			display->mmio.funcs = &vlv_mmio_funcs;
-		else if (DISPLAY_VER(display) >= 6)
-			display->mmio.funcs = &snb_mmio_funcs;
-		else
-			display->mmio.funcs = &i9xx_mmio_funcs;
-	} else {
-		/*
-		 * TODO: On BMG FPGA_DBG_RM_NOCLAIM is stuck on
-		 * while PG1 is disabled. Thus unclaimed register
-		 * detection will give false positives while DC5/6
-		 * is possible. For now disable it altogether.
-		 */
-		if (display->platform.battlemage)
-			display->mmio.funcs = &i9xx_mmio_funcs;
-		else if (DISPLAY_VER(display) >= 30)
-			display->mmio.funcs = &ptl_mmio_funcs;
-		else if (DISPLAY_VER(display) >= 20)
-			display->mmio.funcs = &lnl_mmio_funcs;
-		else
-			display->mmio.funcs = &tgl_mmio_funcs;
-	}
+	if (display->platform.battlemage)
+		display->mmio.funcs = &i9xx_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 30)
+		display->mmio.funcs = &ptl_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 20)
+		display->mmio.funcs = &lnl_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 12)
+		display->mmio.funcs = &tgl_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 9 ||
+		 display->platform.broadwell || display->platform.haswell)
+		display->mmio.funcs = &hsw_mmio_funcs;
+	else if (display->platform.valleyview || display->platform.cherryview)
+		display->mmio.funcs = &vlv_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 6)
+		display->mmio.funcs = &snb_mmio_funcs;
+	else
+		display->mmio.funcs = &i9xx_mmio_funcs;
 
 	if (display->mmio.funcs->check_for_unclaimed_mmio)
 		WRITE_ONCE(display->mmio.unclaimed_mmio_check, true);
-- 
2.56.1

