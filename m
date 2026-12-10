Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C59F606A32D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 04:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dnafqCCO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3444410E0F4;
	Thu, 10 Dec 2026 04:07:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73B3E10E04B;
 Thu, 10 Dec 2026 04:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796875639; x=1828411639;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0irK20KWgQ5BmDTdh8efYFUdXFneA8dOIzNBhEKujvE=;
 b=dnafqCCOwsJR+uXp+d8Y+As+C9LLVbnROhbDpNVaC1VdM3dDkl7d8M1f
 bM3wSkCwoh1st4Eltxd0NZrm0eT64/1gFFBbNAMLpl7mKoAV/B7yH095k
 PGVHjfsqBK80x6wVqgj10HpzjKU1DenjEWs83MQjvLWPLjY8nyOHjRd+7
 emZDiphgueUrbVEQVrTX65XlaCWKTFhgTi0PqLK21zoP48NJKCMAWVbSp
 m4UWj7Bezynm/42pIQo1fNGvhUBai+oTqrDdALWpBilduVFPIZgTJHwgg
 r9pfjpMkHo3RIv7xO+edM0UCmGkv90tSz23NbIrPdf2nAOJBfle4FU7za g==;
X-CSE-ConnectionGUID: RN97t134TD6U+nTqp/lUYw==
X-CSE-MsgGUID: Gl8nmgEYSmC6CIfPKOm+cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5789212"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5789212"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:07:18 -0800
X-CSE-ConnectionGUID: EhlbKTlHToejtCUUZL4arw==
X-CSE-MsgGUID: 4NUxZsHISlemsxTVFJAOZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15905399"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 20:07:15 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v6 00/17] drm/i915/display: Sync tiled displays with pipelock
Date: Thu, 10 Dec 2026 09:36:54 +0530
Message-Id: <20261210040711.3662842-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Port sync is deprecated from Xe3p onwards and replaced by pipelock, so
the tiles of a DP tiled display currently run unsynchronized on NVL.
This series syncs them with pipelock instead.

The port sync topology is reused, renamed to primary/secondary. With
pipelock the secondary is set up as a local genlock secondary of the
primary in TRANS_DDI_FUNC_CTL2, the primary is enabled before its
secondaries, and the DP link is no longer held in idle. The tiles need
the same PLL, timings and SDPs, SSC, PSR and CMRR are kept off on them,
and the guardband is raised to the largest one in the group. A link
training fallback on one tile is applied to all of them, so they stay
in sync.

The last commit move PTL from port sync to pipelock as well.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Suraj Kandpal (17):
  drm/i915/display: Rename port sync master/slave to primary/secondary
  drm/i915/display: Add HAS_PIPELOCK()
  drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
  drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
  drm/i915/ddi: Don't hold the DP link in idle with pipelock
  drm/i915/display: Enable the pipelock primary before its secondaries
  drm/i915/display: Read out and verify pipelock state
  drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
  drm/i915/pipelock: Document pipelock
  drm/i915/display: Add HAS_PORT_SYNC()
  drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
  drm/i915/pipelock: Compute pipelock groups for DP tiled displays
  drm/i915/vrr: Split out setting the guardband
  drm/i915/pipelock: Equalize the guardband across a pipelock group
  drm/i915/dp: Apply link training fallback to the whole tile group
  drm/i915/display: Show transcoder sync state in i915_display_info
  drm/i915/display: Use pipelock & disable Port Sync PTL

 Documentation/gpu/intel-display/index.rst     |   1 +
 Documentation/gpu/intel-display/pipelock.rst  |   8 +
 drivers/gpu/drm/i915/Makefile                 |   1 +
 drivers/gpu/drm/i915/display/intel_alpm.c     |   2 +
 drivers/gpu/drm/i915/display/intel_crtc.c     |   2 +-
 .../drm/i915/display/intel_crtc_state_dump.c  |  12 +-
 drivers/gpu/drm/i915/display/intel_cx0_phy.c  |   6 +
 drivers/gpu/drm/i915/display/intel_ddi.c      | 165 ++++++++++-----
 drivers/gpu/drm/i915/display/intel_display.c  |  60 +++---
 drivers/gpu/drm/i915/display/intel_display.h  |   5 +-
 .../drm/i915/display/intel_display_debugfs.c  |  22 ++
 .../drm/i915/display/intel_display_device.h   |   2 +
 .../gpu/drm/i915/display/intel_display_regs.h |   6 +
 .../drm/i915/display/intel_display_types.h    |  18 +-
 drivers/gpu/drm/i915/display/intel_dp.c       |  13 +-
 .../drm/i915/display/intel_dp_link_training.c |  99 +++++++++
 .../drm/i915/display/intel_dp_link_training.h |   1 +
 drivers/gpu/drm/i915/display/intel_lt_phy.c   |   5 +
 .../drm/i915/display/intel_modeset_setup.c    |  57 ++---
 drivers/gpu/drm/i915/display/intel_pipelock.c | 194 ++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_pipelock.h |  25 +++
 drivers/gpu/drm/i915/display/intel_psr.c      |  22 +-
 drivers/gpu/drm/i915/display/intel_psr.h      |   3 +-
 drivers/gpu/drm/i915/display/intel_tc.c       |  21 ++
 drivers/gpu/drm/i915/display/intel_tc.h       |   1 +
 drivers/gpu/drm/i915/display/intel_vrr.c      |  42 ++--
 drivers/gpu/drm/i915/display/intel_vrr.h      |   1 +
 drivers/gpu/drm/xe/Makefile                   |   1 +
 28 files changed, 661 insertions(+), 134 deletions(-)
 create mode 100644 Documentation/gpu/intel-display/pipelock.rst
 create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
 create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h

-- 
2.34.1

