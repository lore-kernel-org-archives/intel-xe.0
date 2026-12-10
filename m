Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387C6606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J7mdOpSJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0767112933;
	Thu, 10 Dec 2026 09:36:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25567112933;
 Thu, 10 Dec 2026 09:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895395; x=1828431395;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=zuqBkAklyBiRE7kw398ML61ElAZewDzcaiEsmGnJBvg=;
 b=J7mdOpSJ5N7XPK6ZA4Eq0fBCImJ1owarXRymPKN3zbKNHkLyFTp1sZqh
 hbhnw8YqKk4qA11O4+agSDfXdLPvTOc3xDsbiwI2cf3hVVAnrUmBxPnlI
 5zeKF4Gy134b00bgi0uqAqs99EWVfiTPNqIFWEWXbKhsbsp45tcRtsSJ4
 ObISOhb5WOoD67HS+E3uZthbffr18ZtIcu41FM0eL9WdbgckPeg117JIz
 Pi2ULJSHu4Umi0GCmX4LVhF46/YfyK1XuZ9Mwaw1mK+b9J9obKHVZSRpW
 De3ekbd2JzRdopEQmiIAN1JxuFIxBqXN4sMY5qmAK0vGb5vENWdL4hjGK g==;
X-CSE-ConnectionGUID: YSgZjKR6Rl2O/KTZj+ZddA==
X-CSE-MsgGUID: erwMK/w6T8iQfgVaS1XfZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871674"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871674"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:35 -0800
X-CSE-ConnectionGUID: JOFsqTupTdeVOpwmtA1vSQ==
X-CSE-MsgGUID: sqkOdfhEQi+urKObMYHCqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433867"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:32 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH v1 0/8] drm/i915/color: Fix plane color state tracking
Date: Thu, 10 Dec 2026 14:43:25 +0530
Message-ID: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two problems with the plane color pipeline:

 - A commit that doesn't touch the color properties, such as a plain
   page flip, makes the plane lose its color pipeline. A compositor that
   sets the pipeline once and then only flips ends up showing the
   picture without its color.
 - The plane color is reprogrammed on every plane update, even when
   nothing changed. This has the side effect of about 4900 register
   writes on every flip for the 3D LUT alone, and of sizing the commit
   DSB for them each time. It was reported downstream to cause
   frame-time pressure on 120 Hz panels.

The approach is to build the plane's color state from its complete color
pipeline on every commit, so commits that don't touch color keep it, and
to track per plane whether its color changed, as the crtc already does,
so the color is programmed only when it needs to be.

Patches:
 - 1: clear the DSB sizing flag on every commit (second problem, DSB
   size)
 - 2: keep the plane color on commits that don't touch color (first
   problem)
 - 3: rename the sizing flag to say what it is for
 - 4: don't enable color stages on the NV12 Y plane that are never
   programmed (independent cleanup)
 - 5-7: track when a plane's color needs programming: joiner secondary
   planes, plane turn-on and force_black
 - 8: program the plane color only when it needs to be (second problem,
   register writes)

Wrote some (not-so-throwaway) tests to validate the series, on Nova Lake
(xe): an IGT subtest [1] and a tracing helper [2].

 - First problem: the subtest sets a color pipeline and flips 20 times,
   checking the pipe CRC each time. Without the series the color is lost
   on every flip and the subtest fails on every plane with a pipeline.
   With it, it passes. The subtest also turns the plane off and on and
   deselects and selects the pipeline, and the color is applied again
   each time.
 - Second problem: function tracing of the same run shows
   intel_color_plane_program_pipeline() called 0 times over the 20
   flips, against 20 without the series.

Thanks to Gil Dekel and Sean Paul for the report and for the downstream
patches that motivated the series.

[1] https://github.com/ckborah/igt-sandbox/tree/wip/plane-color-persist-test
[2] https://github.com/ckborah/misc/tree/main/plane-color-trace

Cc: Gil Dekel <gildekel@google.com>
Cc: Sean Paul <seanpaul@google.com>
Cc: Uma Shankar <uma.shankar@intel.com>
Cc: Pranay Samala <pranay.samala@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>

Chaitanya Kumar Borah (8):
  drm/i915/color: Clear plane_color_changed on crtc state duplication
  drm/i915/color: Pull the plane's colorops into the atomic state
  drm/i915/color: s/plane_color_changed/need_plane_color_dsb_space
  drm/i915/color: Don't enable plane color stages on the NV12 Y plane
  drm/i915/color: Copy plane color_mgmt_changed to joiner secondary
    planes
  drm/i915/color: Mark plane color for update when the plane turns on
  drm/i915/color: Mark plane color for update when force_black changes
  drm/i915/color: Skip plane color pipeline programming when unchanged

 drivers/gpu/drm/i915/display/intel_atomic.c   |  1 +
 drivers/gpu/drm/i915/display/intel_display.c  |  2 +-
 .../drm/i915/display/intel_display_types.h    |  4 +-
 drivers/gpu/drm/i915/display/intel_plane.c    | 49 ++++++++++++-------
 .../drm/i915/display/skl_universal_plane.c    |  9 +++-
 5 files changed, 42 insertions(+), 23 deletions(-)


base-commit: f055ffb5a80087df29113c38075a2dbfb29a8b34
-- 
2.50.1

