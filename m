Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBD2606A333
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 10:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PSceBfAS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12D1910F0BF;
	Wed, 23 Dec 2026 10:49:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B34C10E271;
 Wed, 23 Dec 2026 10:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798022981; x=1829558981;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6cMWXMrfZEpTLGB5qVYInwi2jQYjgzKMvCNsH8Bullg=;
 b=PSceBfASlgMI2cKsgq6MrTipOzw2F3l107fPqkGL3YRm55d20aitbBx9
 Vk9NxVNGjQyZcnXbxNpQhOi4N4uy73m1gbfK9hRkC3NJpmvVaq6NDGGPn
 CgdVUCSW/1724uYRnWdENQ+FC6eUJsO/NOrO0f7eWuFGFtWeXaQri/kUi
 TkJ3jdLQa62xXzQW4jRP4TiHYUL2JvxYFsz2m7vagIQ6bnjpWnDMJ9XH2
 GX2IO0+stiVOQKb/ktaHDHNt5ZxMCrxFcPAfV/Qgb1mPRvlYCysRUpTa5
 uw47Fk439cio/IKW99sOn4YFucWq83Yapu9DzKGPXhIZwype6wBgnltKx w==;
X-CSE-ConnectionGUID: bKulEUSvSHmEz8zVpiRm3w==
X-CSE-MsgGUID: MHu0gVG8SE6FZlqGYigkqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7075031"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7075031"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:49:40 -0800
X-CSE-ConnectionGUID: Ky8Asw3dRB6vHT//Mm60MA==
X-CSE-MsgGUID: Md83O6SJQ9SE3s8VRy8hfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19967784"
Received: from vsrini4-xps-8920.iind.intel.com ([10.223.167.75])
 by fmviesa010.fm.intel.com with ESMTP; 23 Dec 2026 02:49:37 -0800
From: Vidya Srinivas <vidya.srinivas@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, jani.nikula@intel.com,
 vinod.govindapillai@intel.com, gildekel@google.com, sammc@google.com,
 Vidya Srinivas <vidya.srinivas@intel.com>
Subject: [RFC PATCH v2 0/2] drm/i915/pmdemand: Fix lowering PM Demand after
 e0aee99015a7
Date: Wed, 23 Dec 2026 16:08:19 +0530
Message-ID: <20261223103821.2225036-1-vidya.srinivas@intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261221163905.2214677-1-vidya.srinivas@intel.com>
References: <20261221163905.2214677-1-vidya.srinivas@intel.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PM Demand values left by firmware (QCLK GV BW 0xffff, SAGV disabled)
stay until suspend/resume when the firmware lit eDP is taken over
without a modeset of all CRTCs. Memory then stays at its max frequency
(~800 mW extra at idle).

v1 pulled all CRTCs into the first userspace modeset after takeover.
v2 instead fixes the regression from e0aee99015a7: pmdemand uses its own
global state serialization rather than requiring all CRTCs in the
commit. This also lets single pipe modesets (DPMS, unplug) lower PM
Demand again, and drops the extra CRTCs/flag of v1 (-EBUSY, joiner and
race concerns from the v1 review).

Patch 2 avoids requesting 0 QCLK GV BW before the QGV points are
computed, which v1 showed when another firmware lit pipe is disabled
at boot.

Question: a serialized commit waits for the previous serialized
pmdemand commit, but not for in-flight non-modeset commits that only
locked the pmdemand state. Those can only raise the registers, and the
serialized commit computes its values from global state that already
includes their changes. Is that sufficient, or should such commits be
tracked as well?

Tested on PTL (WCL) with eDP only seamless boot: PM Demand 0xffff0032 ->
0x00c00021 and memory 7467 -> 2400 MT/s without S0ix; manually forced
0xffff is lowered again on the next DPMS off/on.

A takeover where userspace never uses ALLOW_MODESET still keeps the
firmware values, as before.

v1: https://patchwork.freedesktop.org/patch/783222/

Vidya Srinivas (2):
  drm/i915/pmdemand: Use the pmdemand state's own serialization
  drm/i915/bw: Start with max QGV peak BW on MTL+

 drivers/gpu/drm/i915/display/intel_bw.c           |  7 +++++++
 drivers/gpu/drm/i915/display/intel_global_state.c | 12 ------------
 drivers/gpu/drm/i915/display/intel_global_state.h |  1 -
 drivers/gpu/drm/i915/display/intel_pmdemand.c     | 15 +++++++++++----
 4 files changed, 18 insertions(+), 17 deletions(-)

-- 
2.45.2

