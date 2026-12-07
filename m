Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C15606A6A0
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P23qdyjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 094C210EACB;
	Mon,  7 Dec 2026 14:56:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FBE810E410;
 Mon,  7 Dec 2026 14:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796655358; x=1828191358;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=IgpCzQgfmxNRx0CyXtzusprvUJGofSZj+h/v6Si0oKY=;
 b=P23qdyjXyfLtaL+Bsfmf65ZfjPgt6b7DVAHYkHldt/1ekvO5z8txHM0e
 d0TtCsaPDKzTnu0kOILYLeDNzMYJFyenP+r+Igz9XDtvZqvTxdTY+AE4p
 lLwx3eS0R9jIvskd8XEhdvcBBldfaEYPSfRBWUK9OQCHJgU6TyJ+8f1AU
 whFvrR113st8UjOXjQKd1BKk/qc066DAyXN8tSvCVcOGrwvN7Ex5YCxPa
 fSmTYFyhTlps8E2L63tDhKdHG2agEKWnvKCrsPHYpeXA0HN1Ki6PjQJey
 0WBfw0n3LujEDdpl+z459uQCzIkF0hGCudZsyyLEjD7z2RHEHaBTgetw9 w==;
X-CSE-ConnectionGUID: /T37ekstTuyyRu6G92iAgQ==
X-CSE-MsgGUID: Wtw1poXnSLq21iQzbonVaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5611986"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5611986"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:55:57 -0800
X-CSE-ConnectionGUID: ba1JCMIjQsq3B24p3rKYRg==
X-CSE-MsgGUID: V9L9VFltTsK0QuMgY0MyIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15188934"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 06:55:56 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v3 0/3] drm/i915/display: Fix DSB timeouts with PSR2 and joiner
Date: Mon,  7 Dec 2026 14:55:38 +0000
Message-ID: <20261207145541.1667401-1-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203084518.179927-1-mika.kahola@intel.com>
References: <20261203084518.179927-1-mika.kahola@intel.com>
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

v2 [1] was a single patch that stopped the joiner secondary from
sending the trans push and polling the PSR2 status of the primary's
transcoder. That is now patch 2.

Patch 1 is new and fixes a second DSB timeout. A ddb reallocation can
add a joiner secondary to the atomic state without its primary, and
the commit then does not wait for the secondary's DSB. This happens
when a third pipe is enabled or disabled next to the joined pipes.

Patch 3 is new and is not a fix. It moves the vblank wait for a
secondary's ddb change after the primary's commit, so that the joined
pipes are committed in the same frame. It can be dropped without
affecting patches 1 and 2.

Not addressed: the DSBs of the joined pipes are still not synchronised
with each other (Ville).

Tested on Lunar Lake with a PSR2 eDP panel forced onto two pipes and a
DP monitor on a third: kms_joiner, kms_color, kms_psr2_sf, kms_flip,
kms_display_modes and repeated enable/disable of the third pipe. No
DSB timeouts or underruns. Not tested: Panel Replay with joiner, and
the case in patch 3 where the old wait is kept.

v3: Add patches 1 and 3
    Patch 2: add the Fixes tag and note the unsynchronised DSBs
    (Sashiko)

[1] https://lore.kernel.org/intel-gfx/20261203084518.179927-1-mika.kahola@intel.com/

Mika Kahola (3):
  drm/i915/wm: Keep joined pipes together when the ddb changes
  drm/i915/display: Leave the PSR frame change to the joiner primary
  drm/i915/display: Wait for the ddb update after the joiner primary
    commits

 drivers/gpu/drm/i915/display/intel_display.c | 82 +++++++++++++++++---
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 drivers/gpu/drm/i915/display/intel_psr.c     |  4 +
 drivers/gpu/drm/i915/display/intel_vrr.c     |  5 ++
 drivers/gpu/drm/i915/display/skl_watermark.c |  5 ++
 5 files changed, 87 insertions(+), 10 deletions(-)

-- 
2.43.0

