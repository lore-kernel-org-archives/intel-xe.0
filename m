Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCC4606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=adrc6NSj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6150A10E3A7;
	Fri, 11 Dec 2026 12:22:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADB3710E117;
 Fri, 11 Dec 2026 12:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796991756; x=1828527756;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=1nNH1GqrXBHY/T8AZlX26NiUYmma+ry57agh+LN3LsM=;
 b=adrc6NSjKYRCFhQOr7J2fFJQhAFmwaNQrvuNPNXedKPpFB/NIGdzj1my
 HgY3IR3pywxRkghyj0QMFxMiE7IjmRYAD8CjITO+IGEISgksACIT5ky/e
 dDYZx9or5THtcRwCQKBCqgsWg/HbUpWqGvPCwFCmDQivmUq1Vnnwfv0jk
 gCYb8O4/ZY0s/xWQilo8Qlw/Sbw8uLZXweDUSFdV02cJkZ9SuoBUju7b9
 U4hl81qwHIjTnOlnAo0p6GDtvPykVWaIr/mZhNoWDm/XFR0Aw7WW3T4au
 PVzrHmRahVmOTdmWhADP9Kv3e4pT1PaDH5U8K8tI3GnkMdJ81ylRxvXEF g==;
X-CSE-ConnectionGUID: wLmBtKBgQrmm6OoAZlyRog==
X-CSE-MsgGUID: gaYt99aESG+0crkA5k7uFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5886769"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5886769"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:22:34 -0800
X-CSE-ConnectionGUID: rs+m4BeNRH22o2qejlCofA==
X-CSE-MsgGUID: nGIHek/pQ0igNxKwnsYZbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15641685"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:22:32 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 1/2] drm/i915/bios: log about fake child device creation on
 missing VBT
Date: Fri, 11 Dec 2026 14:22:27 +0200
Message-ID: <20261211122228.307570-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Debug log whether fake child devices are created or not when the VBT is
missing.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_bios.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index bcb379ec097a..2555a3877a27 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -3120,8 +3120,14 @@ init_vbt_missing_defaults(struct intel_display *display)
 {
 	unsigned int ports = DISPLAY_RUNTIME_INFO(display)->port_mask;
 	enum port port;
+	bool fake_child_devices;
 
-	if (!HAS_DDI(display) && !display->platform.cherryview)
+	fake_child_devices = HAS_DDI(display) || display->platform.cherryview;
+
+	drm_dbg_kms(display->drm, "Creating fake child devices on this platform: %s\n",
+		    str_yes_no(fake_child_devices));
+
+	if (!fake_child_devices)
 		return;
 
 	for_each_port_masked(port, ports) {
-- 
2.47.3

