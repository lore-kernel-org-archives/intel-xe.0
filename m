Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5439606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 07:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gUZs27kQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99FE410F031;
	Tue, 29 Dec 2026 07:23:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE07D10F094;
 Tue, 29 Dec 2026 07:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798528989; x=1830064989;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=kE77gQ40kMDl5bfFfqpJ/uchM3rF0MY/RRBZB1+Ziwg=;
 b=gUZs27kQKFI+snyGkqFK0zOuFwBmOLvZwEVapPKxbo0RKv+imBd943di
 t4fvN8qoFpmA5hEa/xVcIXCm6JeXV6vtCWpUszFR7d2wgvokCKa4x1rOh
 9PjM8flVpWckhmutfKVsFypQj3VMh5JgVqnnr80CLs81areMjvoA/SF+p
 Xmlx7+7o1S+r++kB4WaDNmzqz8qqI2LmZh7xGG9HQksZGVEU0eLTMzx9R
 QZ6aqhcFCVF1ZNMuiSZNYZYz0N2xfVMeAnWDsfCySgDaRYesFIBcG1wyv
 xlGEVOCn4kSxMPWrBSOTVw1/lxS482FjhjulImB74dsO96914WAxh0y5J g==;
X-CSE-ConnectionGUID: ng1p2TrSQaexeS+n6/4khw==
X-CSE-MsgGUID: 9jbH7i31Ss+a9iYfhGWYkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7426181"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7426181"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:23:08 -0800
X-CSE-ConnectionGUID: SMmAJLq/QuawTSZmWngElg==
X-CSE-MsgGUID: zg4YYjXTTCyFEiU4eJG7Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17058888"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa002.fm.intel.com with ESMTP; 28 Dec 2026 23:23:07 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v2] drm/i915/tc: Disconnect the PHY synchronously only if the
 sink is gone
Date: Tue, 29 Dec 2026 12:52:32 +0530
Message-Id: <20261229072231.4265-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223054718.1890970-1-suraj.kandpal@intel.com>
References: <20261223054718.1890970-1-suraj.kandpal@intel.com>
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

Since commit c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled
in DP-alt mode after the sink disconnects"), disabling a TypeC port
disconnects its PHY synchronously. This is so that a port left active in
DP-alt mode with its sink disconnected doesn't keep blocking the HPD
status update of other such ports. However it also happens when the
sink is still connected, including a modeset that enables the port
again right away. The PHY then gets disconnected and reconnected within
a few milliseconds, instead of staying connected as intended by the
delayed disconnect added in commit 3e0abc7661c8 ("drm/i915/tc: Fix
TypeC PHY connect/disconnect logic on ADL-P").

A port whose sink is still connected doesn't block the HPD status of
other ports. So only disconnect the PHY synchronously if the sink is
gone, i.e. if the port's TypeC mode needs to be reset, and otherwise
leave it to the delayed disconnect, which a modeset enabling the port
again cancels. This is how the PHY was disconnected before the above
commit; the DPLL is still disabled before the PHY gets disconnected, as
required since commit b108bdd0e22a ("drm/i915: Disable DPLLs before
disconnecting the TC PHY").

If the HPD status of the port itself is stuck in the connected state
because of another such port, its PHY now gets disconnected after one
second instead of right away, still well within the firmware timeout
the above commit guards against.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v1 -> v2:
-Drop the Fixes tag (Imre)

 drivers/gpu/drm/i915/display/intel_tc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index 63191cae6fff..ddedd961a05d 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -2024,9 +2024,11 @@ void intel_tc_port_get_link(struct intel_digital_port *dig_port,
 void intel_tc_port_put_link(struct intel_digital_port *dig_port)
 {
 	struct intel_tc_port *tc = to_tc_port(dig_port);
+	bool sink_gone;
 
 	intel_tc_port_lock(dig_port);
 	__intel_tc_port_put_link(tc);
+	sink_gone = !tc->link_refcount && intel_tc_port_needs_reset(tc);
 	intel_tc_port_unlock(dig_port);
 
 	/*
@@ -2034,8 +2036,14 @@ void intel_tc_port_put_link(struct intel_digital_port *dig_port)
 	 * that are active in DP-alt mode with their sink disconnected, until
 	 * this port is disabled and its PHY gets disconnected. Make sure this
 	 * happens in a timely manner by disconnecting the PHY synchronously.
+	 *
+	 * A port whose sink is still connected doesn't block anything, so
+	 * leave its PHY to the delayed disconnect. A modeset enabling the port
+	 * again right away then keeps the PHY connected, instead of resetting
+	 * the TypeC mode, which some sinks take a long time to recover from.
 	 */
-	intel_tc_port_flush_work(dig_port);
+	if (sink_gone)
+		intel_tc_port_flush_work(dig_port);
 }
 
 int intel_tc_port_init(struct intel_digital_port *dig_port, bool is_legacy)
-- 
2.34.1

