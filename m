Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43071606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MAsUR9D/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AEF5112F92;
	Thu, 17 Dec 2026 12:04:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96AF310EFD5;
 Thu, 17 Dec 2026 12:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509072; x=1829045072;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5SsghbnHz/1EM1xZGfZ0nzwE+99VoHrgnnwmnRZe+pQ=;
 b=MAsUR9D/fKnCWUT62HD7m1ZXbyPjiCwy6VnqWvCQnD/SsA0ZvV+KrRoO
 4u8pAvbwTkb6rswvQ1GfLkTwDn8ycicOS5y7PlmQDNqnrFU6QM5GJ0LDX
 +D2gAnT8xiyVvTCy10kbKFGV6lD3ZTh7FhMjzKanfv2UkloouJht96vy7
 uAUQeoFZMFZDO5tBA0ibEO8fcB2vnjUYHr2D2DZVG0FCysAMwxdGcBpCE
 Agnmab0qR4/brH/y9i5SZJ3y671pBGxkvLBgO+9LhsV5TWakaLAlgQ81E
 ffE3kP8sh/LW//4OzCSlxLt2zcMkcQKz1PH56WnOSzhLlOQQmEQcIZseD Q==;
X-CSE-ConnectionGUID: ebKKyQBmTtKQnpI74friYA==
X-CSE-MsgGUID: NS7PTskLQ+G3J9cnWoMwFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6550456"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6550456"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:04:31 -0800
X-CSE-ConnectionGUID: Gc62D101RiqSDMiC1y9q7g==
X-CSE-MsgGUID: rOy6AS23SC+giH9Wmq3xow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17401710"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 04:04:30 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 0/5] drm/i915/display: Fix DSB timeouts with PSR2 and joiner
Date: Thu, 17 Dec 2026 12:04:20 +0000
Message-ID: <cover.1797337994.git.mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796827660.git.mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an updated version of [1] with the following changes:

- Patch 4 of v4 ("Wait for the ddb update after the joiner primary
  commits") is dropped. The DSBs of the joined pipes are not
  synchronised, so the commit order does not guarantee that the
  secondary has armed its update before the primary pushes (Ville,
  Sashiko).

- Patch 5 is new. PSR and Panel Replay are kept disabled with joiner
  on display version 20+, where the frame change is sent with the
  trans push, until the DSBs of the joined pipes are synchronised
  (Ville).

- Patch 4 is new. The reason for not enabling PSR is now reported
  also when the pipe is being enabled, so that IGT can skip the PSR
  tests on joined pipes instead of failing.

- Patch 3 now notes in the commit message that the VRR push is left
  to the primary as well (Sashiko).

[1] https://lore.kernel.org/intel-xe/cover.1796827660.git.mika.kahola@intel.com/

Mika Kahola (5):
  drm/i915/wm: Recompute the final watermarks for pipes added by the ddb
    code
  drm/i915/wm: Keep joined pipes together when the ddb changes
  drm/i915/display: Leave the PSR frame change to the joiner primary
  drm/i915/psr: Report the no PSR reason when the pipe is enabled
  drm/i915/psr: Disable PSR with joiner when the trans push is used

 drivers/gpu/drm/i915/display/intel_display.c | 28 ++++++++++++++------
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 drivers/gpu/drm/i915/display/intel_psr.c     | 25 ++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_vrr.c     |  5 ++++
 drivers/gpu/drm/i915/display/skl_watermark.c | 16 ++++++++---
 5 files changed, 63 insertions(+), 12 deletions(-)

-- 
2.43.0

