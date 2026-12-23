Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A56606A337
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 06:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FrpRi/CL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0BE010E4AF;
	Wed, 23 Dec 2026 06:06:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3250510E332;
 Wed, 23 Dec 2026 06:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798006010; x=1829542010;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4oYPS3u1l35LpTqBqvyK3HaLv+NNmu+2hNFa9ZnuEws=;
 b=FrpRi/CLbMIyxLVu3CZ2nEeoom9RVwGRBTiGeZHcB7gZnJs0NAFLm+Ii
 beJTSaaa4/3xbhh1L6aCi97UeN+dUJh/R/Qz0JKMnI5ql2rgzIT7/UNlC
 QWby9cjZVxPpi7VcKC/oYd0l+1DaCdPlMnBj+MQh2uU3S2l9EbgeO6UgN
 rLaUQLg5t+a+bShrWqh1PAKKgMk/0zmUiXPplANrEQTXHdOlrqHoGI71W
 LxqcwuB4yBiqOZNcjnTU4wtfHt1vEuzpBBrdwpJq4tH+2+A6EmZc5dkh0
 jIAn0A4RUaQFYtDYBxspVSQxicNgGp1g+/anto76oDh7ufhVzm/lkrTP0 g==;
X-CSE-ConnectionGUID: 4uVdTU+QSPGWGEGjzVvLXA==
X-CSE-MsgGUID: UpGwbIDaTfKsFPe5c9JoJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7052360"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7052360"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:06:50 -0800
X-CSE-ConnectionGUID: kWx2xTDXSamEO2TgmkmV/A==
X-CSE-MsgGUID: GUum9MCMTqqaFickn5JGNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19463461"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 21:47:41 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com, ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only if the
 sink is gone
Date: Wed, 23 Dec 2026 11:17:19 +0530
Message-Id: <20261223054718.1890970-1-suraj.kandpal@intel.com>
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

Fixes: c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled in DP-alt mode after the sink disconnects")
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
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

