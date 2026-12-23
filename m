Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7871606A336
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VD4rSMw7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADF5710E17B;
	Wed, 23 Dec 2026 09:39:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01ABD10E17B;
 Wed, 23 Dec 2026 09:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018794; x=1829554794;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ce9ou2uahAAD1TlS632Ejuw5DJjHnjdCyBGsrnrKMw8=;
 b=VD4rSMw7/MBTzWCSVJiQ5UD4/k7f7lbs8VFcksCowb6ISxNv1Bn+vnBg
 qaMpMKBDt9kBJwCbvlQHJmPVFVvPYJyhZ1rDfzuoitdff+n/EjdZ15wzu
 F4uoV5FIPd+bEHNN3YRikVT/PrPOURqoxFhx2EacNZjS0Oo9cKBvS8D1D
 8ZG8Bdv2fUdqLr0NtQwesXq2pH+Qd4qeHBdmjw3V/LrQ2NldXpnPUoN4E
 e8F3I7/jB2Rg5cyslfyc1IGdWzLbEvWtoYzXF7Ohpp7GkWCV01Xl6Ysm2
 ce2bZuENZw1NqGo0wfX11ar0a7HIGDS13RMD8BsQ+lFjwkRcM77JWfFac A==;
X-CSE-ConnectionGUID: 93WzGcjPQOGHJxjdvNh5Lw==
X-CSE-MsgGUID: WNk9L8VlTlSGZfMKDqG3mg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="240274"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="240274"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:39:54 -0800
X-CSE-ConnectionGUID: 6J4VDu/DTQWEzLbrgUXZow==
X-CSE-MsgGUID: roz36hhQTgWCPeTj/PnL4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16101031"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 01:39:52 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com, ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 0/4] drm/xe: Fix the BIOS FB takeover
Date: Wed, 23 Dec 2026 15:09:43 +0530
Message-Id: <20261223093947.2381297-1-suraj.kandpal@intel.com>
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

Commits 3 and 4 bind the BO at the GGTT address the firmware used.
Without the 1:1 assumption the new binding could otherwise land on the
range the plane still scans out from, and overwrite live PTEs. If that
range doesn't fit in the GGTT, the BO is bound below or above it
without overlapping it.

Commit 1 was sent before as part of "Fix the BIOS FB takeover and
handover commit" [1]. Sashiko pointed out the GGTT overlap there, which
commits 3 and 4 fix.

Tested on NVL with a 3840x2400 eDP panel and a 4K DP monitor. Both
planes keep the BIOS FB. The firmware's range doesn't fit in the GGTT
there, so the BO was bound below it.

[1] https://patchwork.freedesktop.org/patch/782017/?series=182118&rev=1

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Suraj Kandpal (4):
  drm/xe: Derive the initial FB stolen offset from its GGTT PTE
  drm/i915/display: Reuse a shared initial FB before allocating it again
  drm/xe: Let callers pick the GGTT address of a fixed BO
  drm/xe/display: Bind the initial FB at the firmware's GGTT address

 .../drm/i915/display/intel_initial_plane.c    | 16 ++---
 drivers/gpu/drm/xe/display/xe_initial_plane.c | 28 ++++++--
 drivers/gpu/drm/xe/xe_bo.c                    | 71 ++++++++++++++++---
 drivers/gpu/drm/xe/xe_bo.h                    |  5 ++
 4 files changed, 97 insertions(+), 23 deletions(-)

-- 
2.34.1

