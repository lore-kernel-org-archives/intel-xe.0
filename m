Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC97E606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VNDUkXcZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F7D310FE6C;
	Tue, 15 Dec 2026 12:44:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70F3E10FE6C;
 Tue, 15 Dec 2026 12:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797338684; x=1828874684;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5SsghbnHz/1EM1xZGfZ0nzwE+99VoHrgnnwmnRZe+pQ=;
 b=VNDUkXcZhDRgZd0bTzTAvfAVbAfU+w+cPa5q2u7h5Hz9fR5RXP1hhrYN
 iI/EtKbJuwQV6wHPMGmWvmt0u0crMi/kPNNk2+a47le0n27IoDOroTdVt
 KzRpwwDX/LvWg5JSTI8Y0/QKnIn1Ss3Htr9mq90QIRvrM7eNo+KBZMpSF
 ujziICISts5JbR7EIRP6OvhhICFx7P8kujdVljgEp4mP3uzDbKHxdS5EK
 Hxaq9QJKP5MyMBqV3JPQ+yMG0yf8Dw1FRGtVyOUINjpPh7jmmPvzCDWk5
 eUKxihBL3ET6NSLLEt7j41mVZ+3LUMpbiCrdClsziiYjvAYVgd0V0vN0Q w==;
X-CSE-ConnectionGUID: +RQIUbzWSci+KFHP3S3AAg==
X-CSE-MsgGUID: poavYy/pS4G1Gq4/Bu/ArA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6377870"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6377870"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:44:43 -0800
X-CSE-ConnectionGUID: 85ExSy89QK+AjnoZToS/Tg==
X-CSE-MsgGUID: fPl/4wAITfadSbs+GwKXoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17240848"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 04:44:42 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 0/5] drm/i915/display: Fix DSB timeouts with PSR2 and joiner
Date: Tue, 15 Dec 2026 12:44:24 +0000
Message-ID: <20261215124429.2987831-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

