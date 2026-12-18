Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF32F606A685
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SUJXxfVB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7378310ECEF;
	Fri, 18 Dec 2026 08:06:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFB2610E50A;
 Fri, 18 Dec 2026 08:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797581186; x=1829117186;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=SKyyrwa31hOwckOEHGeoRITKIpkLMf6VCl/QeOhjojY=;
 b=SUJXxfVBoIEGOmzpgBElmkjXDYuNADWoAk26Z6LAqcT/7Qc7QwTEGwHq
 wpgR+WS2G3ATwJuOzcA06OJsqjmtaQ1sDQT5SLDnPYRXZvK0m+dGSetgr
 npMQb/u039B+2TIzE2ayd4sN7om1d/KRy5CjivODhHOsollMt6WfL2epC
 oBKS4VBOE1T8TGXnylnBMc+JZWFkXZmqCeq156Y0L09EIYjTkTj+lUNSm
 h0YRwRW6MsUN2x82blqaQ4jokdlo3jYnKlhMC8CgP1o54gQA7xcoq9jLG
 LAZ/07kQsu/kdSzaDwu0QcBczvpaZBnzA+lPaJK6PN0HRC369qc51A7Dr g==;
X-CSE-ConnectionGUID: bLNGBMQ+QZKFZqIm6lfSKg==
X-CSE-MsgGUID: EuH9afFtRsSsqnpCg6QSEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6637997"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6637997"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:06:26 -0800
X-CSE-ConnectionGUID: a4eyq2VqTwykf+DXGUsg9g==
X-CSE-MsgGUID: 3OtWh18FT7GGPB/TSG95FA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17838732"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 00:06:23 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 0/3] Fix the BIOS FB takeover and handover commit
Date: Fri, 18 Dec 2026 13:36:15 +0530
Message-Id: <20261218080618.3325585-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a 3840x2400 eDP panel (240/155/144/60 Hz fixed
modes) and an external 4K60 DP monitor on a Type-C port, the GOP lights
the eDP panel at 155 Hz on pipe A (a 3840x2160 FB upscaled by the panel
fitter) and the external monitor on pipe B. Booting on that setup never
brings up the console. This series fixes the two failures behind that,
plus one follow-up.

Commit 1: xe can't take over the BIOS FB at all. It assumes the GOP
mapped the FB 1:1 and uses its GGTT address (0xfdc00000) as the offset
into 112 MiB of stolen memory, so creating the BO fails and both
primary planes get disabled. Read the PTE and subtract the stolen base
instead, as i915 already does.

Commit 2: with the takeover working, fbdev's first commit fails. fbdev
picks the panel's preferred 240 Hz mode, which is over the single pipe
dotclock limit and needs pipes A and B joined, while it also keeps the
external monitor on pipe B:

  [CRTC:368:pipe B] secondary is enabled as normal CRTC, but [CRTC:200:pipe A] claiming this CRTC for joiner.

After the first modeset it is up to userspace to send a configuration
that accounts for the joiner, and failing such a commit is fine. The
handover commit however must not fail. While the panel still runs the
GOP configuration, which is known to work, don't let it need more pipes
than the GOP gave it: if the requested fixed mode needs more, keep the
GOP's fixed mode.

Commit 3: that leaves the hardware running a different mode than the
requested mode recorded in the CRTC state. A later commit asking for
that same mode isn't a mode change, so it would pass without a
recompute while the panel stays at 155 Hz, and a forced recompute later
(e.g. on resume) would fail. Remember the substitution and force a full
recompute on the next commit touching the CRTC, so userspace gets a
real answer.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>


Suraj Kandpal (3):
  drm/xe: Derive the initial FB stolen offset from its GGTT PTE
  drm/i915/dp: Don't fail the handover commit over eDP joiner pipes
  drm/i915/dp: Recompute after the handover kept the firmware eDP mode

 drivers/gpu/drm/i915/display/intel_display.c  |  4 ++
 .../drm/i915/display/intel_display_types.h    |  1 +
 drivers/gpu/drm/i915/display/intel_dp.c       | 53 +++++++++++++++++++
 drivers/gpu/drm/xe/display/xe_initial_plane.c | 27 +++++++++-
 4 files changed, 83 insertions(+), 2 deletions(-)

-- 
2.34.1

