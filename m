Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4104606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AodwmjiW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7369110EAB1;
	Tue,  8 Dec 2026 06:20:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2DA210E1ED;
 Tue,  8 Dec 2026 06:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796710815; x=1828246815;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=uZBajiqbuIV0L9mQ4LFg0+LO59ql5ta/kbpbshiqeZo=;
 b=AodwmjiWeDbuOybeyNHaWzn1W7qbw15dKj9p6BidtStBsrXeXk3Uauig
 V+lBql7QhaLpvn5CnNLxC/ebP2OgXBdEOq3UYA0VPLcF6pkItji3aauZr
 XvnZAF6Jfz+ro30HX1/+Vj2VzVJjsGg04Ox97wQGIf0MIjNZmTPm6mjeA
 RqshOpnKN4Ebdp1nkM25GWEs7T9C017RtGdn6YBq6m//e6ELcskXCbBvB
 DI2P7MouyD1+nnOzTVC6FAtFPLoP+75EC559o3tKfb6UXoL+chtNKJ5VM
 otQ4zbrg2BRMJI4dnmPcId0iTxwhjR+43NOQhhSYxGqqf/OTOeWSYeAeD Q==;
X-CSE-ConnectionGUID: sY8dFL2WQYySyYXklqRCdA==
X-CSE-MsgGUID: RoknqB8GQY21NlhXHHflnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5532074"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5532074"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:20:15 -0800
X-CSE-ConnectionGUID: UQNDUiKmSJ+vvLopure3tw==
X-CSE-MsgGUID: xna9WfH8SqiULGn2VhxvoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16518953"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 22:20:12 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 08 Dec 2026 11:44:51 +0530
Subject: [PATCH 2/3] drm/i915/tc: Handle a TC port with unavailable PHY
 when locking
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-b4-tc_legacy_phy-v1-2-fc9c413a28ed@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Skip those checks for a port with an unavailable PHY, and report a max
lane count of 4 for it, so that the connector init does not see a zero
lane count.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17441
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
Tested-by: Victor Carreras <vicajilau@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_tc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index 1c0695efa80dc9d6ad5cfbdd319dca7716793823..2a0a08ac31a65c44ae7bc5cd2722f85860d74b8e 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -406,6 +406,10 @@ int intel_tc_port_max_lane_count(struct intel_digital_port *dig_port)
 	if (!intel_encoder_is_tc(&dig_port->base))
 		return 4;
 
+	/* No lane limit is known, but the port is always reported disconnected */
+	if (tc->phy_unavailable)
+		return 4;
+
 	return tc->max_lane_count;
 }
 
@@ -1915,6 +1919,10 @@ static void __intel_tc_port_lock(struct intel_tc_port *tc,
 		intel_tc_port_update_mode(tc, required_lanes,
 					  false);
 
+	/* A port with an unavailable PHY is expected to stay disconnected */
+	if (tc->phy_unavailable)
+		return;
+
 	drm_WARN_ON(display->drm, tc->mode == TC_PORT_DISCONNECTED);
 	drm_WARN_ON(display->drm, tc->mode != TC_PORT_TBT_ALT && !tc_phy_is_owned(tc));
 }

-- 
2.25.1

