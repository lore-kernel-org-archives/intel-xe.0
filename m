Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F0E606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZPgCYJre
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95A3A112267;
	Wed,  2 Dec 2026 14:55:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5095112267;
 Wed,  2 Dec 2026 14:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223320; x=1827759320;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=+Q50TcQp5fWWgdL8qQRO1BnfmghZ8uj/Gs9+3LLWYMI=;
 b=ZPgCYJre6g/jQZlXGuEADBeEYbQQXSx5HLNLpfyv2xhwuKZEOj2aoHBE
 S0osy8+AkKue07cfBYRentl6aQRNmdTYKRBXhc/oWoSsL7s0cFNrWbskO
 x+dfkl1FKcbLXPLvclINyKNLii7HKTHn8XyEyjBCoJeKLiMfceU01LL20
 hhhZuU+N83UWMkGsiazeT7RIRuY7mjxX7iXvzoe3MM1WgCzF+qBKdQ9KE
 cZdGVgufybs1HahSIaiRNx59bnPvTZJZh9r4mgiwfbFreSjvrHUq2p/+a
 coaBCubo1iKGbRZON1IzEK1EoTgr9J+K3cngLFKv++ydjKNPK9EuEg8WI Q==;
X-CSE-ConnectionGUID: e2KCvv76QwmsQTOArkqIaA==
X-CSE-MsgGUID: poqRsoBgSsuxh8kim/Z/3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5156988"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5156988"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:55:20 -0800
X-CSE-ConnectionGUID: HK4KngGOSnO7Rc1vJzpVwQ==
X-CSE-MsgGUID: LL/0Ko2xSTaRJ6iLmnQjtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13635465"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 06:55:19 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Matthew Schwartz <matthew.schwartz@linux.dev>,
 Uma Shankar <uma.shankar@intel.com>
Subject: [PATCH 0/5] drm/i915/color: 3D LUT fixes
Date: Wed,  2 Dec 2026 20:02:20 +0530
Message-ID: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series collects the 3D LUT fixes for the plane color pipeline into
one place. Patches 1 and 2 are Matthew Schwartz's RFC [1], which fixes
two problems he found while bringing up the pipe-bound 3D LUT on
Lunar Lake. Patch 3 is my joiner fix [2], reworked to sit on top of
Matthew's ownership check. Patch 4 is a follow-up for a stale
LUT_3D_READY bit, and patch 5 is Swati's patch to turn the LUT off when
its plane is disabled.

I added an IGT subtest to kms_color_pipeline that catches the red/blue
swap, which the existing 3D LUT test cannot since its table has the
same value in every entry [3].

Matthew, thanks for the fixes. I carried your patches over unchanged
apart from the sign-off and the tags.

[1] https://lore.kernel.org/intel-gfx/20261118191514.2931270-1-matthew.schwartz@linux.dev/
[2] https://lore.kernel.org/intel-gfx/20261119165925.683691-1-chaitanya.kumar.borah@intel.com/
[3] https://github.com/ckborah/igt-sandbox/commit/04f17a3d3afbcb82967d7cc79405b187251254ae

Cc: Matthew Schwartz <matthew.schwartz@linux.dev>
Cc: Uma Shankar <uma.shankar@intel.com>

Chaitanya Kumar Borah (2):
  drm/i915/color: Program the 3D LUT on the plane's own pipe with joiner
  drm/i915/color: Don't skip 3D LUT programming on a stale READY bit

Matthew Schwartz (2):
  drm/i915/color: only let the owning plane program the 3D LUT
  drm/i915/color: load the 3D LUT in the order the hardware indexes it

Swati Sharma (1):
  drm/i915/color: Disable 3D LUT when its plane is disabled

 drivers/gpu/drm/i915/display/intel_color.c    | 59 ++++++++++++++-----
 drivers/gpu/drm/i915/display/intel_color.h    |  9 +++
 .../drm/i915/display/intel_color_pipeline.c   | 12 +---
 .../drm/i915/display/skl_universal_plane.c    |  2 +
 4 files changed, 57 insertions(+), 25 deletions(-)

-- 
2.50.1

