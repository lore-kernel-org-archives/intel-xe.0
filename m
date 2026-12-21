Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEEB606A68D
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AhIxJP1J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 410B710F532;
	Mon, 21 Dec 2026 10:49:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D10B210E846;
 Mon, 21 Dec 2026 10:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797850162; x=1829386162;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=FRXWwn40VS8MO2TInIX8JsshRMOjgCD3mgFcrS2dVm8=;
 b=AhIxJP1J3gYfDrCSBTVWzP6JsCQ/Ae1Jid0y2xwKCa5DuDSOo3eitEe5
 UFfnADbH9RI2HQ2vEcHYYkE3FrUUQNWgYBdBiJhU4lZcUxB2qhD4376PF
 xpszmnX86qsuKcUMQ24UaUevIygoZYtKDvjX7uYBpIGaaRbwLGw2Ijprw
 1AmeNCX2nEpfPK+GXGdWQZORnQ6zQIdz15T382Awm315O9nnOy/GWDkHX
 rp1fWSh5+Qulpat256P8drOH7TtC1R+tBG8tDiLQl+kVjw4GDCk13qMyH
 3gf9e4goFGnUKqNbyWaqux9rGJj2bRHZ+SItaPc35W6Yzvl9gKkhamfYD g==;
X-CSE-ConnectionGUID: dQZSuA3oTR6bxcxbwLxWJw==
X-CSE-MsgGUID: HX0ncavbTk6EfKhgiROXwA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6848351"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6848351"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:49:21 -0800
X-CSE-ConnectionGUID: VXIO7wadRWKmfuod2p/TfA==
X-CSE-MsgGUID: HSQpQDYHQfa0dXzhyIGpuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18851637"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 02:49:20 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jouni.hogander@intel.com, ville.syrjala@linux.intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v6 0/5] drm/i915/display: Fix DSB timeouts with PSR2 and joiner
Date: Mon, 21 Dec 2026 10:49:10 +0000
Message-ID: <20261221104915.289330-1-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an updated version of [1] with the following changes:

- Patch 3 is new. Add all enabled planes of a selective fetch pipe
  when the ddb allocation adds the pipe to the atomic state
  (Sashiko).

- Patch 5 keeps PSR and Panel Replay enabled with joiner and disables
  only the trans push, using the older frame change mechanism instead
  (Jouni).

- Patch 4 from v5, which reported the reason for not enabling PSR,
  is dropped as it is no longer needed by this series.

[1] https://lore.kernel.org/intel-xe/20261215124429.2987831-1-mika.kahola@intel.com/

Mika Kahola (5):
  drm/i915/wm: Recompute the final watermarks for pipes added by the ddb
    code
  drm/i915/wm: Keep joined pipes together when the ddb changes
  drm/i915/wm: Add all planes of a selective fetch pipe when the ddb
    changes
  drm/i915/display: Leave the PSR frame change to the joiner primary
  drm/i915/psr: Don't use the trans push with joiner

 drivers/gpu/drm/i915/display/intel_display.c | 28 ++++++++++++++------
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 drivers/gpu/drm/i915/display/intel_psr.c     |  8 ++++++
 drivers/gpu/drm/i915/display/intel_vrr.c     |  8 +++++-
 drivers/gpu/drm/i915/display/skl_watermark.c | 23 +++++++++++++---
 5 files changed, 56 insertions(+), 12 deletions(-)

-- 
2.43.0

