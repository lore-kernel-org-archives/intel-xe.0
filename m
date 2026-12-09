Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1191606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 08:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nuEQtExI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74BBF112032;
	Wed,  9 Dec 2026 08:29:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B79510FFF9;
 Wed,  9 Dec 2026 08:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796804975; x=1828340975;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=5exY4/9eqPhT/9HWpy6VbcJYNhojSDegMIBgS2w0OAc=;
 b=nuEQtExIIoi6VjMzGsc8XeWB3loa8SK1dkFXyvoiJaVJKDH6ekAfz8+0
 IHMw5wUTh8tiPh0G3VemdOp9TIwM4zTM1reBcM7KaJU7UpEtPRy3VVZiC
 IaHMDh11Z7WTwV9AQ481WymZ1C7Hs3x8+xLUqYCUkJkLUFArua1UgvbTs
 MKGczpk9InBUglmmAJETnNQ9lK/kiAX8lT99gAHmCSwj+XAwOlTsGdoHh
 S6RlcQ0cDDpuKPSOSJlSmHHdO+56I4Eb6l0zSFQVucYfGKHfgOx6NS18p
 WKF5b1q32+CC42Wv5RbxOyZR87/2kBJXwvE5/U+5uy1KYoXBvG2ftZDLt g==;
X-CSE-ConnectionGUID: B8UpUM2OQsernEUo9OtjVA==
X-CSE-MsgGUID: mabBbDh/RcSj8Qs5XBQ5EA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687198"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687198"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:29:34 -0800
X-CSE-ConnectionGUID: MNZoUIo0SwC+re8+f3f53g==
X-CSE-MsgGUID: HWPutbgoRXuXmB9bwEgGyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15230010"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by orviesa002.jf.intel.com with ESMTP; 09 Dec 2026 00:29:33 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Matthew Schwartz <matthew.schwartz@linux.dev>,
 Uma Shankar <uma.shankar@intel.com>
Subject: [PATCH v2 0/5] drm/i915/color: 3D LUT fixes
Date: Wed,  9 Dec 2026 13:36:37 +0530
Message-ID: <20261209080642.370926-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Matthew, thanks for the fixes.

v2:
- Check that the blob has LUT_3D_SIZE^3 entries in glk_load_lut_3d()
  (Jani)
- Drop intel_crtc_for_pipe() in the plane disable path (Jani)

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

 drivers/gpu/drm/i915/display/intel_color.c    | 62 ++++++++++++++-----
 drivers/gpu/drm/i915/display/intel_color.h    |  9 +++
 .../drm/i915/display/intel_color_pipeline.c   | 12 +---
 .../drm/i915/display/skl_universal_plane.c    |  2 +
 4 files changed, 60 insertions(+), 25 deletions(-)


base-commit: 96787a9011824c8cd7afa51c1a60b8507c5336d3
-- 
2.50.1

