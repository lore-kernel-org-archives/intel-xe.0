Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F36606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nM4HtaL9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C80F112948;
	Thu, 10 Dec 2026 09:36:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82FDE112941;
 Thu, 10 Dec 2026 09:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895398; x=1828431398;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DUiGTNypVUnkprObO3X2MMLOQ/qI2P8LtvOW0Ivg1RU=;
 b=nM4HtaL9BDAyxgUWu2jRWdksG4Vcgrxf5Pou3w0d2+j6TYMP+MEa855Y
 YlHrzOBcX43cjEJh0vEjpGpDoEaEeZLOSr01KwcEL841yQv4bI0YVgB8W
 by3mjbw0JtONLmPeQ3t8NHg38Rpk78oB6TCQV+Wz7elMO94aSyMZ4zIol
 fh6Dd3Qqzif+ggVJV+bosjCmAXGfXFwZpfNO2ZBeGmt6xTdHk7kToIea3
 zIZqji/zRLqR0v+s7h0RLNXsoCD8D2s9NXPYSFw9o1saZPsIfX1ZUzIx7
 AfMF9QAXoClNVzEC9NFxCHMenwrrTddh+9xGD+nuWlM0RabFACqT2p+tx w==;
X-CSE-ConnectionGUID: ++u+QW85Rm+ymj1FQejG/A==
X-CSE-MsgGUID: BkloBftBQASz8X6AiwVbTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871677"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871677"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:37 -0800
X-CSE-ConnectionGUID: 4VC6CjGzRK+1RwoipFsOqg==
X-CSE-MsgGUID: V+AEjh8aQ52H+jTL6RcJmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433875"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:35 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, stable@vger.kernel.org
Subject: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on crtc
 state duplication
Date: Thu, 10 Dec 2026 14:43:26 +0530
Message-ID: <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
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

plane_color_changed is set during plane check when a plane's color
blobs change, and is used to size the commit DSB. Unlike the other
per-commit flags it is never reset when the crtc state is duplicated,
so once set it stays set and every later commit on that crtc gets the
large DSB buffer.

Reset it in intel_crtc_duplicate_state() along with the other
per-commit flags.

Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 8badcd4c04ae..0f810461d3fd 100644
--- a/drivers/gpu/drm/i915/display/intel_atomic.c
+++ b/drivers/gpu/drm/i915/display/intel_atomic.c
@@ -269,6 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
 	crtc_state->update_wm_post = false;
 	crtc_state->fifo_changed = false;
 	crtc_state->preload_luts = false;
+	crtc_state->plane_color_changed = false;
 	crtc_state->wm.need_postvbl_update = false;
 	crtc_state->do_async_flip = false;
 	crtc_state->fb_bits = 0;
-- 
2.50.1

