Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C36E606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ARlMbXLd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F33B1124D0;
	Wed,  9 Dec 2026 17:12:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C497910E19C;
 Wed,  9 Dec 2026 17:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796836357; x=1828372357;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=i2oV0YKzBXUvom9mBgWnjNNKU1mxXfa+B+ERaShYaX0=;
 b=ARlMbXLdeM/9jZsHqGOa/NUXQwWDjduRoLAK4ZurnJL98RTcxIpSo172
 vBHvVaIg3ykz/fRepNODIS2ksdhi9CCrxnLRT0kXbSEthfjwZOOm+TWqJ
 LJ6OSUQXStRdWqHgfp+vpQ/C6Xtw3b2fHG9FhBOL5vl/8I2P36MESqQjc
 Nk+66SKAdc89EMkKip2wEP0nWpURfCI9GiSR+2m+dnMGE8UPrsRaL7pty
 H70kdHE4/lJ9OTRKBhd+2YBgvO4J4iJaq+GyWSUedbCaE/dxSRmZqKjTQ
 IeGQV/fmrktYt1l4vEKkvfT9Tadig4nJHlhl3cr1TApeclKndAygtQoI+ w==;
X-CSE-ConnectionGUID: bmVHTqU2T9CmyatdPj/8xQ==
X-CSE-MsgGUID: eOpBQHcNRWmF70klRHgRMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5756158"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5756158"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:36 -0800
X-CSE-ConnectionGUID: MPy+Xt8wQeKg5aiikPYX5Q==
X-CSE-MsgGUID: NPrKPdJ3SCKU3bdCxLCk6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15128118"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:35 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 0/6] drm/i915 and drm/xe include cleanups
Date: Wed,  9 Dec 2026 19:12:26 +0200
Message-ID: <cover.1796836312.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reduce the include footprint a bit.

Jani Nikula (6):
  drm/i915/bw: stop including <drm/drm_atomic.h> from bw headers
  drm/i915/display: stop including <drm/drm_util.h> from intel_display.h
  drm/i915/dsi: stop including <drm/drm_crtc.h> from intel_dsi.h
  drm/i915/dp: reduce includes in intel_dp_link_training.h
  drm/i915/dvo: reduce includes in intel_dvo_dev.h
  drm/xe/display: reduce intel_display_core.h include to
    intel_display_power.h

 drivers/gpu/drm/i915/display/intel_bw.h               | 2 +-
 drivers/gpu/drm/i915/display/intel_dbuf_bw.h          | 2 +-
 drivers/gpu/drm/i915/display/intel_display.h          | 2 --
 drivers/gpu/drm/i915/display/intel_dp_link_training.h | 4 +---
 drivers/gpu/drm/i915/display/intel_dsi.h              | 1 -
 drivers/gpu/drm/i915/display/intel_dvo_dev.h          | 2 +-
 drivers/gpu/drm/xe/display/xe_display.c               | 2 +-
 7 files changed, 5 insertions(+), 10 deletions(-)


base-commit: b841fa3ee2ecdcd28da10327e886c22058464112
-- 
2.47.3

