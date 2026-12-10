Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4860D606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D8gq/A0g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 101CE1128D3;
	Thu, 10 Dec 2026 09:36:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA71F1128D3;
 Thu, 10 Dec 2026 09:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895412; x=1828431412;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hrKpz7VHS4GKvI/oeYcNHPZcZNV9NmqMWJGPgPUXL6A=;
 b=D8gq/A0gtsio8J2SyQy+BebATkqZOTxLTweqhtrYN6NrUZpYojOj8un1
 d3YZMVX8//xlo6TmUiv093YolrYze06vA9+ISdojWXk2D8l7GFsDCjFdQ
 /1+IL4qCLghfn29lOPmIEEhvMe2stqKU3PaFUKABgkZj5PHzUTCuY5rws
 CC/c/BsHQEF/2bnrBAWc6CI1h3DH3oYZMZeZh1BatOidUKGVWVi/F7RMS
 rJC2l75KQUVMvLC+dgtGbh7VBmrtVZiagCEHuqNMBlKkjuLvi8G/Rs6IT
 birvzHvLRx5n6YFhJJYP5jvuvDLP/E5ZVl140E6FW7SqJdnyyFDWeNq4F g==;
X-CSE-ConnectionGUID: Y2UEs7YMQ6KeSHZmUW7XfA==
X-CSE-MsgGUID: vKy7B0/eR8WvTQxgIn3juQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871722"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871722"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:52 -0800
X-CSE-ConnectionGUID: 9U4h+or8Ttmt0FliHmC07g==
X-CSE-MsgGUID: +VMLKFpeRvmNP21xm8XvCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433925"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:50 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH v1 7/8] drm/i915/color: Mark plane color for update when
 force_black changes
Date: Thu, 10 Dec 2026 14:43:32 +0530
Message-ID: <20261210091340.1257377-8-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the plane's framebuffer is protected and can't be decrypted,
force_black loads a zero matrix into the plane CSC and enables it. When
force_black goes away, the CSC stays enabled if the plane has a CTM, so
the zero matrix has to be replaced by the CTM, even if the CTM itself
didn't change.

Set color_mgmt_changed when force_black differs from the old plane
state, so that the plane color gets programmed again in that case.

Nothing uses the flag yet, so there is no functional change.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 7f29e45f511a..e08be893cff6 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -839,7 +839,8 @@ static int intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
 	turn_off = was_visible && (!visible || mode_changed);
 	turn_on = visible && (!was_visible || mode_changed);
 
-	if (visible && !was_visible)
+	if ((visible && !was_visible) ||
+	    new_plane_state->force_black != old_plane_state->force_black)
 		new_plane_state->uapi.color_mgmt_changed = true;
 
 	drm_dbg_atomic(display->drm,
-- 
2.50.1

