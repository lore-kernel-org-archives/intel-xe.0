Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE76D606A329
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HC+itwbl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90E17112225;
	Thu, 10 Dec 2026 09:36:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 422F411295B;
 Thu, 10 Dec 2026 09:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895407; x=1828431407;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=V1lAn1TKKNLU1NRBKk0pJiUmSJJyLiwvCVtSLp7suEo=;
 b=HC+itwbl+r/mSjHIfLKZjBJnVLeAATmolcMC/hoGHz3Ow4Dc3RWCNzie
 4kS8VYoVuWwXhzt2TFjLPquJtDELs4z6Hwt+JFOxOjM8OjP5hls2iQgMw
 ZCTqfoRvZV++JtrtP11pHw0LsiOTpXejEO4Uui+VA0C6d6YWLn3gFv/7h
 l9tbOhqOEbAR3w9PrgKZpjMucU5RgIN9fWE7ECMwLm+nZnOMKiTghUxjt
 oxqnXI8itQx/+l6O1IVgTfYbi11gQZFNe3DE0BUcL06YBrzsTuwWZjq3u
 UNa8L0GHVQoPrPbMTZAZUB9xW8MrCAKYpyMGthCh0wiNonAK10JuZxmau Q==;
X-CSE-ConnectionGUID: ZqawISwuTJmousyLCsiLSA==
X-CSE-MsgGUID: m7uXm/LrRP+ic3bift4Y7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871710"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871710"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:47 -0800
X-CSE-ConnectionGUID: 8IAcesoeRQyJXa7Eo4aqiw==
X-CSE-MsgGUID: 2TZ63SADSC293tLoMMxn4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433916"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:45 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH v1 5/8] drm/i915/color: Copy plane color_mgmt_changed to
 joiner secondary planes
Date: Thu, 10 Dec 2026 14:43:30 +0530
Message-ID: <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_plane_state.color_mgmt_changed is set by the core on the plane
userspace touched when COLOR_PIPELINE or one of its colorops changes.
On joiner userspace only touches the primary pipe's planes, so the
secondary pipe's planes never see the flag.

Copy it from the primary pipe's plane, the same way the crtc flag is
copied to the joiner secondary crtc.

Nothing uses the flag yet, so there is no functional change.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 8fe51418e107..7ac0146fd0f6 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -1007,6 +1007,9 @@ static int plane_atomic_check(struct intel_atomic_state *state,
 					  new_primary_crtc_plane_state,
 					  crtc);
 
+	new_plane_state->uapi.color_mgmt_changed =
+		new_primary_crtc_plane_state->uapi.color_mgmt_changed;
+
 	new_plane_state->uapi.visible = false;
 	if (!new_crtc_state)
 		return 0;
-- 
2.50.1

