Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD6B606A689
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 08:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ayX/abGY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BE1F10FC59;
	Tue, 15 Dec 2026 08:12:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE58710E15C;
 Tue, 15 Dec 2026 08:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797322336; x=1828858336;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=sawxbIZeDrLb7LWzefqsg0Wx4Hwc8PwSvN7lX72bTRg=;
 b=ayX/abGYzDPOO7CneHaQO5b888jhoJe70pobeW25NeEGYf8Bd4sxvteQ
 xemWHx9JBs+6/CrrS5TvXU7KIh9UxpWEjDGhuGBnhhvXAPY78qHcM3Xn4
 2jsy8d+N3SM7jP7GBitS9VEmL3B/KBClCF1b66dIWkTCSBTyThFzSZ5OP
 ZYHXLG0y+7etjoT/mck6Wrx8J15cb17MN/EX4zfCqIqaPedCpwfY8t5d4
 zxHpPs6lZD9K18i/tIbhGmAwPw68PQ8ZXvL5mxjCrld67GLKcf18cgisV
 bJ/TW9hm5AROGIcOsX9o5oQ87VH8y7xrcbw3xZz4TFZtDcrJg9Cvubucd g==;
X-CSE-ConnectionGUID: 6HuhgOzQQ3SuvzeIPWLWrQ==
X-CSE-MsgGUID: cm5Yqx6DTtyxef0aoeC/CA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6286830"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6286830"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:12:16 -0800
X-CSE-ConnectionGUID: nGTBu6kSSSGqmYzM16bnbA==
X-CSE-MsgGUID: LkEpIDelTaG5uKK9OSIOww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17102184"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:12:13 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>, Uma
 Shankar <uma.shankar@intel.com>
Subject: Re: [PATCH v10 00/18] drm/i915/display: Sync tiled displays with
 pipelock
In-Reply-To: <20261215032321.1614255-1-suraj.kandpal@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
Date: Tue, 15 Dec 2026 10:12:11 +0200
Message-ID: <2fc1e1e05e80c79931d07d9d3a3a6d81950a614d@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Suraj Kandpal <suraj.kandpal@intel.com> wrote:
> Port sync is deprecated from Xe3p onwards and replaced by pipelock, so
> the tiles of a DP tiled display currently run unsynchronized on NVL.
> This series syncs them with pipelock instead.

Did you not see [1]?

Daily resends are still not useful. Let people actually review the
series before posting new versions. Make sure the new versions are
actually ready for merging instead of wishful thinking.

If a patch series reaches v5 or so, you're doing it wrong.


BR,
Jani.


[1] https://lore.kernel.org/r/b365b2a9c713892f74aacbf12e9a62e4ad565ef8@intel.com


>
> The port sync topology is reused, renamed to primary/secondary. With
> pipelock the secondary is set up as a local genlock secondary of the
> primary in TRANS_DDI_FUNC_CTL2, the primary is enabled before its
> secondaries, and the DP link is no longer held in idle. The tiles need
> the same PLL, timings and SDPs, SSC, PSR and CMRR are kept off on them,
> and the guardband is raised to the largest one in the group. A link
> training fallback on one tile is applied to all of them, so they stay
> in sync.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
>
> Suraj Kandpal (18):
>   drm/i915/display: Rename port sync master/slave to primary/secondary
>   drm/i915/display: Add HAS_PIPELOCK()
>   drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
>   drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
>   drm/i915/ddi: Don't hold the DP link in idle with pipelock
>   drm/i915/display: Enable the pipelock primary before its secondaries
>   drm/i915/display: Read out and verify pipelock state
>   drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
>   drm/i915/pipelock: Document pipelock
>   drm/i915/display: Add HAS_PORT_SYNC()
>   drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
>   drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked
>     CRTCs
>   drm/i915/pipelock: Compute pipelock groups for DP tiled displays
>   drm/i915/pipelock: Allow pipelock on Type-C ports
>   drm/i915/vrr: Split out setting the guardband
>   drm/i915/pipelock: Equalize the guardband across a pipelock group
>   drm/i915/dp: Apply link training fallback to the whole tile group
>   drm/i915/display: Show transcoder sync state in i915_display_info
>
>  Documentation/gpu/intel-display/index.rst     |   1 +
>  Documentation/gpu/intel-display/pipelock.rst  |   8 +
>  drivers/gpu/drm/i915/Makefile                 |   1 +
>  drivers/gpu/drm/i915/display/intel_alpm.c     |   2 +
>  drivers/gpu/drm/i915/display/intel_crtc.c     |   2 +-
>  .../drm/i915/display/intel_crtc_state_dump.c  |  12 +-
>  drivers/gpu/drm/i915/display/intel_ddi.c      | 168 +++++++++----
>  drivers/gpu/drm/i915/display/intel_display.c  |  60 +++--
>  drivers/gpu/drm/i915/display/intel_display.h  |   5 +-
>  .../drm/i915/display/intel_display_debugfs.c  |  22 ++
>  .../drm/i915/display/intel_display_device.h   |   2 +
>  .../gpu/drm/i915/display/intel_display_regs.h |   6 +
>  .../drm/i915/display/intel_display_types.h    |  18 +-
>  drivers/gpu/drm/i915/display/intel_dp.c       |   6 +-
>  .../drm/i915/display/intel_dp_link_training.c | 112 ++++++++-
>  .../drm/i915/display/intel_dp_link_training.h |   1 +
>  drivers/gpu/drm/i915/display/intel_lt_phy.c   |   5 +
>  .../drm/i915/display/intel_modeset_setup.c    |  57 ++---
>  drivers/gpu/drm/i915/display/intel_pipelock.c | 224 ++++++++++++++++++
>  drivers/gpu/drm/i915/display/intel_pipelock.h |  25 ++
>  drivers/gpu/drm/i915/display/intel_psr.c      |  11 +
>  drivers/gpu/drm/i915/display/intel_tc.c       |  23 ++
>  drivers/gpu/drm/i915/display/intel_tc.h       |   1 +
>  drivers/gpu/drm/i915/display/intel_vrr.c      |  42 +++-
>  drivers/gpu/drm/i915/display/intel_vrr.h      |   1 +
>  drivers/gpu/drm/xe/Makefile                   |   1 +
>  26 files changed, 686 insertions(+), 130 deletions(-)
>  create mode 100644 Documentation/gpu/intel-display/pipelock.rst
>  create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
>  create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h

-- 
Jani Nikula, Intel
