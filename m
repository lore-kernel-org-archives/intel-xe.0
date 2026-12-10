Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE686606A32F
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CTOFPc93
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4AD3112898;
	Thu, 10 Dec 2026 10:05:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D63710E00F
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796897129; x=1828433129;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0zlW1+0U9EKFrsgXN3cCkrnJXPN0vpVPEeTYQKGwbBA=;
 b=CTOFPc93mNWRZGb8JcONccfxQD51RJsLeUHRInBxXGP6nJVDchH4p84u
 8IIwmHYkrsGOXuWICTwcn2VXEeelHvCuMvqHsdIEv5V8NEX8DLXDEtknb
 TfCmAGs0He3n/oPa4K6TLT8ztazMZRmxTxUXpr6YaR/juVMID1dZ9V+kr
 MMVUpZynuYDM1lqdB7FAHv83fA0dkDSumb7S53avc/bamAi1POsuCFxtl
 rtcdhY6AZJK3m9Sg2UuHe8w/Ppgo7X4J7K9ZfXWcH1d8dUGINLoI2yg4J
 yR64OmTdokeMmSnadEOmsLWLaHTJqMA5FaVDOjkBtK6CQpJdCEXrvqQPf w==;
X-CSE-ConnectionGUID: Mcy6+WBYQSiOmJ3U1Ubing==
X-CSE-MsgGUID: TUwC+xCORDeiepwe8wDcyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5903184"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5903184"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:05:29 -0800
X-CSE-ConnectionGUID: F9Z/jsFrQ1WjRkk2/u3aZQ==
X-CSE-MsgGUID: XIH7l4q+S5u6lstzgKGw7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15353198"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 02:05:27 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, aravind.iddamsetty@linux.intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 0/5] drm/xe: Support xe_log_* helpers in atomic context
Date: Thu, 10 Dec 2026 15:35:21 +0530
Message-ID: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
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

xe_log_* currently uses GFP_KERNEL for CPER allocations and cannot be
safely used from atomic context.

Add atomic logging helpers and pass GFP flags through the CPER emission
path so callers can choose the appropriate allocation mode. Convert the
existing atomic-context users to use the new helpers.

v2:
- Add fixes tag. (Daniele)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>

Mallesh Koujalagi (5):
  drm/xe/log: Add xe_log_* logging helpers for atomic context
  drm/xe/cper: Add gfp argument to xe_cper_emit()
  drm/xe/tests: Update log tests for atomic logging support
  drm/xe/pagefault: Use xe_log_err_atomic() for queue full errors
  drm/xe/guc_ct: Use atomic logging under ct->fast_lock

 drivers/gpu/drm/xe/tests/xe_log_kunit.c | 42 ++++++++++++++++-
 drivers/gpu/drm/xe/xe_cper.c            | 29 +++++++-----
 drivers/gpu/drm/xe/xe_cper.h            | 10 ++--
 drivers/gpu/drm/xe/xe_guc_ct.c          | 24 +++++-----
 drivers/gpu/drm/xe/xe_log.c             | 30 +++++++++++-
 drivers/gpu/drm/xe/xe_log.h             | 61 +++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_pagefault.c       |  2 +-
 drivers/gpu/drm/xe/xe_ras.c             |  3 +-
 8 files changed, 169 insertions(+), 32 deletions(-)

-- 
2.48.1

