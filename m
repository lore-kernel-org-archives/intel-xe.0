Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C8C606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KE67cDnS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D551D10E0C7;
	Wed, 23 Dec 2026 08:06:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5193210E1ED;
 Wed, 23 Dec 2026 08:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798013199; x=1829549199;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=RKUIx1ijAZLGEsgku0lZF6s8aulxumqU3SdSfwAeboE=;
 b=KE67cDnSxIhV9TFMyCqx97CmR9qITdLnJfCFUluK3eHSZOelqf1lHpLc
 SbcGNBBBvSiErE9+a4RUCsxO5PZ4L16lZhgXLZ/wDlEPVpVXaQhrgBHkd
 HBLO5e/ej/HSMzTORThh8XBaclgovNIC0Bhb2jxYtUKS2KX8vlme/5l59
 ZDQj36p3oaWZmAQdnpwkuzI6m70ECd3xqh2Nzqul5iRHubs0bRVfuhLtF
 sIC8VyYQ9lWzBhuABx4UMQsrFfYxIt46OuYZ6+EZchxuvAuQwZaVLbLWr
 gS806OwwZ6dXJ0XSw0FDxMsCLtIBFjbRxiI7XbzZLZjgzsji4WbYmIof2 A==;
X-CSE-ConnectionGUID: 85fVQzY5TQSooqdIw/XXjA==
X-CSE-MsgGUID: 2mZaIItfQKmoWfN7dGNX9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7263836"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7263836"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:06:39 -0800
X-CSE-ConnectionGUID: 3tDi1rnHRkG5L/vjwN7fcA==
X-CSE-MsgGUID: Gpbpid2dRMyph6g2E9SsKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="20953519"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 00:06:38 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v7 0/5] drm/i915/display: Fix DSB timeouts with PSR2 and joiner
Date: Wed, 23 Dec 2026 08:06:30 +0000
Message-ID: <20261223080635.932158-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an updated version of [1] with the following changes:

- Patch 3 adds the planes in the selective fetch code instead of the
  ddb code (Ville).

- Patches 4 and 5 have switched places, so that the trans push is
  disabled with joiner before the PSR idle wait is changed.

- Patch 4 uses intel_psr_use_trans_push() in
  intel_psr_enable_source() and trans_vrr_push() as well (Jouni).

- Patch 5 skips the wait in intel_psr_wait_for_idle_locked() as well
  and drops the check from intel_vrr_send_push() (Jouni).

[1] https://lore.kernel.org/intel-xe/20261221104915.289330-1-mika.kahola@intel.com/

Mika Kahola (5):
  drm/i915/wm: Recompute the final watermarks for pipes added by the ddb
    code
  drm/i915/wm: Keep joined pipes together when the ddb changes
  drm/i915/wm: Add all planes of a selective fetch pipe when the ddb
    changes
  drm/i915/psr: Don't use the trans push with joiner
  drm/i915/display: Leave the PSR frame change to the joiner primary

 drivers/gpu/drm/i915/display/intel_display.c | 28 ++++++++++++++------
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 drivers/gpu/drm/i915/display/intel_psr.c     | 22 ++++++++++++++-
 drivers/gpu/drm/i915/display/intel_vrr.c     |  2 +-
 drivers/gpu/drm/i915/display/skl_watermark.c | 16 ++++++++---
 5 files changed, 56 insertions(+), 13 deletions(-)

-- 
2.43.0

