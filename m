Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB61606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 14:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gk4ZicOw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 968E210E364;
	Wed,  9 Dec 2026 14:51:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2C0C10EBDF;
 Wed,  9 Dec 2026 14:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796827888; x=1828363888;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/xjEbhg6hy7tEVt1Z7FI8sh1bgUpMcO+0ESA+47U/Xg=;
 b=Gk4ZicOwOJ3m/GYVueqpMbnzhNErzfmb98mFyYoexcqgSNWrsu3/ttyQ
 2QZOi7OdMJB/f1alJyq4t5rJ20ZnHOKJHzoIGgXjrd92yDkueEUaYsm2+
 9w2sA1jVcSLfOwxU44A7IOKwFiQxWgQR5kFr2xdTGMtef0oYDzFH2C9Li
 yiBjUucF1nL/vlHPpaxuafPAWZHLhxKgNX8afUa+nWZGQa34mvo+v9xLO
 9CKUbwEt5uMQb+lRzx8byrUng9acB0qkOdFQFWsq7k6lcaHcd+qqquDQx
 oZjq0VuOADK9+NST/niYPEYzUwwbSTHKxvxX9ty6IgnbCaBOVsAc2HsVD Q==;
X-CSE-ConnectionGUID: xByTM+ZrROq23R6o+UjADQ==
X-CSE-MsgGUID: tkRffKkPRG+RmPU/IbFGJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5907372"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5907372"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:51:28 -0800
X-CSE-ConnectionGUID: iGIm/YDMTfW1WkB0WGDWkw==
X-CSE-MsgGUID: ITXZB/ogRAaE/Fkoug/ARw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15310861"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa005.fm.intel.com with ESMTP; 09 Dec 2026 06:51:27 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v4 0/4] drm/i915/display: Fix DSB timeouts with PSR2 and joiner
Date: Wed,  9 Dec 2026 14:51:04 +0000
Message-ID: <cover.1796827660.git.mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207145541.1667401-1-mika.kahola@intel.com>
References: <20261207145541.1667401-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an updated version of [1] with the following changes:

- Patch 1 is new. The final watermarks are now recomputed for the
  pipes that the ddb allocation adds to the atomic state. Patch 2 adds
  the joined pipes at that point as well, so they need it too
  (Sashiko).

- Patch 4 (patch 3 in v3) no longer limits the deferred vblank wait to
  the PSR trans push. Without that, non-PSR and pre-Xe2 joined pipes
  were still committed a frame apart (Sashiko).

- Rebased on the current drm-tip.

Patches 2 and 3 (patches 1 and 2 in v3) are unchanged.

[1] https://lore.kernel.org/intel-xe/20261207145541.1667401-1-mika.kahola@intel.com/

Mika Kahola (4):
  drm/i915/wm: Recompute the final watermarks for pipes added by the ddb
    code
  drm/i915/wm: Keep joined pipes together when the ddb changes
  drm/i915/display: Leave the PSR frame change to the joiner primary
  drm/i915/display: Wait for the ddb update after the joiner primary
    commits

 drivers/gpu/drm/i915/display/intel_display.c | 78 +++++++++++++++++---
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 drivers/gpu/drm/i915/display/intel_psr.c     |  4 +
 drivers/gpu/drm/i915/display/intel_vrr.c     |  5 ++
 drivers/gpu/drm/i915/display/skl_watermark.c | 16 +++-
 5 files changed, 91 insertions(+), 13 deletions(-)

-- 
2.43.0

