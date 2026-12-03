Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73411606A330
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFi12trr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34AF61128B8;
	Thu,  3 Dec 2026 13:31:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 993D11128B8;
 Thu,  3 Dec 2026 13:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796304673; x=1827840673;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=gsI0jpfVC74CTJIf81xw6tqwEq3ZBOUi6RzOPMCcLio=;
 b=oFi12trr2ZmGl6BUPiWrHgUcxCDyxG7V+QpG2Lg5cUOwMTecW9cjU/G/
 GXJkak12vxJ+xbM8hE4fO6nv1+SKJXxxLMuMNbbiUchAF/loMJ410/FO1
 GzWHICZ1NQ881mcNNH8tlbzsA7b5tpsI2H7hqi0pZ18Ob2pAUubPY6n0U
 zfxqhBDvkY9oUriv4VXkDRXJWEF70mHsJK40uRJYQ3LmIFqyHahtpBw37
 Lyrv7Uc+qElQvKTuBOWha3PLUnKFRf1mlCj06PZ1BxflGjuFyGFuQOBjV
 u6T63pRbebKZz9XC9DtX1LaZ/fbnlraFdjUgWvLprEh7cgyKY7w8jxbRt g==;
X-CSE-ConnectionGUID: HEJXA+pqT8SZqOdW856oKA==
X-CSE-MsgGUID: PX+cPKDgRHG1UZtGkDEiow==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="17949"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="17949"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:12 -0800
X-CSE-ConnectionGUID: fD/cizibQOa3Dk6Pl4W29A==
X-CSE-MsgGUID: xsVkXU7HQHKneAIYiK9+mA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13735018"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:10 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 0/8] drm/intel: add intel-display.ko kernel module
Date: Thu,  3 Dec 2026 15:30:52 +0200
Message-ID: <cover.1796304421.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert drm/i915 and drm/xe shared display code into a dedicated
intel-display.ko kernel module.

This is still a bit of a draft for testing the IGT changes.


Test-with: 20261124044559.897167-1-jeevan.b@intel.com


Jani Nikula (6):
  drm/xe/display: remove xe display kunit tests
  drm/intel-display: introduce new kernel module for Intel display
  drm/intel-display: use intel_display for TRACE_SYSTEM
  drm/i915/display: remove ifdef I915
  drm/i915/display: highlight the places that still include from i915
  drm/xe: remove compat i915 headers

Ville Syrjälä (2):
  drm/xe: Enable unclaimed register detection on xe for pre-LNL
  drm/i915/de: Nuke driver_is_i915()

 drivers/gpu/drm/Kconfig                       |   1 +
 drivers/gpu/drm/Makefile                      |   1 +
 drivers/gpu/drm/i915/Kconfig                  |   1 +
 drivers/gpu/drm/i915/Makefile                 | 165 -----------------
 drivers/gpu/drm/i915/display/Kconfig          |  24 +++
 drivers/gpu/drm/i915/display/Makefile         | 169 ++++++++++++++++++
 drivers/gpu/drm/i915/display/g4x_dp.h         |  18 --
 drivers/gpu/drm/i915/display/g4x_hdmi.h       |  13 --
 drivers/gpu/drm/i915/display/hsw_ips.h        |  35 ----
 .../gpu/drm/i915/display/i9xx_display_sr.c    |   2 +
 drivers/gpu/drm/i915/display/i9xx_plane.h     |  27 ---
 drivers/gpu/drm/i915/display/i9xx_wm.h        |  17 --
 drivers/gpu/drm/i915/display/intel_crt.h      |  14 --
 drivers/gpu/drm/i915/display/intel_crtc.c     |   1 +
 drivers/gpu/drm/i915/display/intel_de.c       |  49 ++---
 drivers/gpu/drm/i915/display/intel_display.c  |   2 +
 .../drm/i915/display/intel_display_device.c   |   4 +
 .../drm/i915/display/intel_display_driver.c   |  29 +++
 .../gpu/drm/i915/display/intel_display_irq.c  |   8 +
 .../drm/i915/display/intel_display_power.c    |   3 +
 .../drm/i915/display/intel_display_reg_defs.h |   2 +-
 .../drm/i915/display/intel_display_reset.c    |   4 +
 .../gpu/drm/i915/display/intel_display_rps.c  |   2 +
 .../drm/i915/display/intel_display_snapshot.c |   3 +
 .../drm/i915/display/intel_display_trace.h    |   6 +-
 drivers/gpu/drm/i915/display/intel_dmc.c      |   2 +
 drivers/gpu/drm/i915/display/intel_dmc_wl.c   |   1 +
 .../gpu/drm/i915/display/intel_dp_link_caps.c |  10 --
 .../gpu/drm/i915/display/intel_dp_link_caps.h |   4 -
 .../drm/i915/display/intel_dp_link_training.c |  10 --
 .../drm/i915/display/intel_dp_link_training.h |   4 -
 .../gpu/drm/i915/display/intel_dp_tunnel.h    |   5 +-
 drivers/gpu/drm/i915/display/intel_dpio_phy.h | 104 -----------
 drivers/gpu/drm/i915/display/intel_dpt.c      |   2 +
 drivers/gpu/drm/i915/display/intel_dvo.h      |   6 -
 drivers/gpu/drm/i915/display/intel_fb.c       |   8 +
 drivers/gpu/drm/i915/display/intel_fbdev.c    |   1 +
 .../gpu/drm/i915/display/intel_frontbuffer.c  |   6 +
 drivers/gpu/drm/i915/display/intel_gmbus.c    |   1 +
 drivers/gpu/drm/i915/display/intel_hotplug.c  |   3 +
 .../gpu/drm/i915/display/intel_lpe_audio.h    |  18 --
 drivers/gpu/drm/i915/display/intel_lvds.h     |  19 --
 drivers/gpu/drm/i915/display/intel_opregion.c |   3 +
 drivers/gpu/drm/i915/display/intel_overlay.c  |   4 +
 .../gpu/drm/i915/display/intel_pch_display.h  |  53 ------
 .../gpu/drm/i915/display/intel_pch_refclk.c   |   1 +
 .../gpu/drm/i915/display/intel_pch_refclk.h   |  23 ---
 drivers/gpu/drm/i915/display/intel_pps.c      |   1 +
 drivers/gpu/drm/i915/display/intel_sbi.c      |   2 +
 drivers/gpu/drm/i915/display/intel_sdvo.h     |  13 --
 drivers/gpu/drm/i915/display/intel_sprite.h   |   8 -
 .../gpu/drm/i915/display/intel_sprite_uapi.c  |   1 +
 drivers/gpu/drm/i915/display/intel_tv.h       |   6 -
 drivers/gpu/drm/i915/display/intel_vblank.c   |  10 --
 .../i915/display/tests/intel_dp_link_test.c   |   5 -
 drivers/gpu/drm/i915/display/vlv_clock.c      |   2 +
 drivers/gpu/drm/i915/display/vlv_clock.h      |  23 ---
 drivers/gpu/drm/i915/display/vlv_dsi.h        |  13 --
 drivers/gpu/drm/i915/display/vlv_dsi_pll.h    |  14 --
 drivers/gpu/drm/i915/i915_module.c            |   2 +
 drivers/gpu/drm/i915/intel_gvt.c              |   2 +
 drivers/gpu/drm/xe/Kconfig                    |   2 +-
 drivers/gpu/drm/xe/Makefile                   | 141 +--------------
 .../xe/compat-i915-headers/i915_reg_defs.h    |   6 -
 drivers/gpu/drm/xe/display/tests/Makefile     |  13 --
 drivers/gpu/drm/xe/display/xe_display.c       |   2 +
 66 files changed, 319 insertions(+), 835 deletions(-)
 create mode 100644 drivers/gpu/drm/i915/display/Kconfig
 create mode 100644 drivers/gpu/drm/i915/display/Makefile
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
 delete mode 100644 drivers/gpu/drm/xe/display/tests/Makefile


base-commit: 510efc2b4932f99250fd283990d633498e301ce2
-- 
2.47.3

