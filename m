Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4327C606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 03:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DpY/Niir
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03ABF10E4E8;
	Thu, 24 Dec 2026 03:54:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A586510E088;
 Thu, 24 Dec 2026 03:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798084464; x=1829620464;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=WK9Il78cVuu+87NYe3EGIaRG0cglDSWYoAViH+coxsY=;
 b=DpY/Niir7QDWUBBYTh92oVmAHLpxgoi0rsWaTiGsT4b0j6AhB3SERWoL
 t4zEwLYiTVgdPyMSY5Evo70fPFRdsshA8cQqf2+1D1AtJEcVBs58HTlUv
 C93WJfs8LU3e7nT2FBOO928PRhm2SyHlZXtuE/vZN8NBGsAcsqxzoZAND
 8zx4tCRhks4kUTv9ZakohcCglKDzbY7Sgtwj68Q3VPphYOzQeRIff2x/k
 KECf00UKMNqe+ASw4G4poRuY/ELVzLznqd9zDcXLzJknmOEOP5NtwVXf7
 5h/vmV0uKTl3W2j9zOoPe2emmaRWifxeqZVuMx49RPgA9U2qwObvsjBZX w==;
X-CSE-ConnectionGUID: A1OCaLpFRLGq4x8Nl4GP2g==
X-CSE-MsgGUID: w5RUMU//Q8ivczrtdcu6eA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7109122"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7109122"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:54:24 -0800
X-CSE-ConnectionGUID: fWIT39NXSImxvLWyevMepA==
X-CSE-MsgGUID: 4clJ/Pu/RVGjlTWMMC39Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16080633"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa002.fm.intel.com with ESMTP; 23 Dec 2026 19:54:23 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v2 0/4] drm/xe: Fix the BIOS FB takeover
Date: Thu, 24 Dec 2026 09:24:08 +0530
Message-Id: <20261224035412.3035032-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

On NVL the GOP maps its framebuffer at GGTT 0xfdc00000, while the pages
sit at the start of stolen memory. xe assumes that the GGTT address is
also the offset in stolen, so it fails to take over the BIOS FB and
both primary planes get disabled at boot:

  Failed to create bo phys_base=0x00000000fdc00000 size 33177600 with flags 430: -12

Commit 1 derives the stolen offset from the GGTT PTE, like i915 does.

Commit 2 makes a pipe reuse the FB of another pipe scanning out the
same FB, before trying to allocate it again. The GOP shows the same FB
on both pipes here, and the second allocation can't succeed.

Commits 3 and 4 keep the new GGTT binding of the BO clear of the range
the firmware scans out from. Without the 1:1 assumption it could
otherwise land on that range and overwrite live PTEs while the plane
still uses them. Like i915, the BO goes low in the GGTT, below the
firmware's range if it fits there and above it otherwise, and the
plane is then moved to it.

Commit 1 was first sent as part of "Fix the BIOS FB takeover and
handover commit" [1]. Sashiko pointed out the GGTT overlap there, which
commits 3 and 4 fix.

Tested on NVL with a 3840x2400 eDP panel and a 4K DP monitor. Both
planes keep scanning out the BIOS FB until fbdev takes over, with the
BO bound at GGTT 0x1000000, below the firmware's range.

[1] https://patchwork.freedesktop.org/patch/782017/?series=182118&rev=1

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Suraj Kandpal (4):
  drm/xe: Derive the initial FB stolen offset from its GGTT PTE
  drm/i915/display: Reuse a shared initial FB before allocating it again
  drm/xe: Let callers keep a fixed BO's GGTT binding clear of a range
  drm/xe/display: Don't bind the initial FB over the firmware's GGTT
    range

 .../drm/i915/display/intel_initial_plane.c    | 16 ++--
 drivers/gpu/drm/xe/display/xe_initial_plane.c | 29 ++++++-
 drivers/gpu/drm/xe/xe_bo.c                    | 76 ++++++++++++++++---
 drivers/gpu/drm/xe/xe_bo.h                    |  5 ++
 4 files changed, 103 insertions(+), 23 deletions(-)

-- 
2.34.1

