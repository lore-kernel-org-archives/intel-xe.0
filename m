Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE059606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 19:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W3ikd9Dw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A172E10EA7F;
	Tue,  1 Dec 2026 19:27:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24CD110EA7F;
 Tue,  1 Dec 2026 19:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796153263; x=1827689263;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4xIBaLCjxOMTKzSkc//lrkJJMEExAltllkwr5JpCmuI=;
 b=W3ikd9DwyLakHTS8YJlNCcmHa1xmHEKUSYuyqWQm1tOt4Ym+OBg3uBTQ
 26OKtG0lgd62CSEvWfkjbAQ6jMa6oU14XpORvXAUJoZjuPcEdKjxzeaqH
 u6slguzXw4jcC6FExyIlR9rEG32GsnaXmLElwJIKStDCXT9zN9pAH05qc
 cD2dE7JyUrBwlzGvyB7Wv5AMGt6lAKQ4ihqMefeEE3uRg5D1KRtFABRwJ
 YjNPNAu65UB6Oufyp0Vr/AFYYdij0h3GYZK7guPvOuup1iaMscUItbkxY
 FfR4vol/1ULyTZcqj0DOO9cKyg8PzdwDALqg/IGYkAinBwh/rLNurteTW g==;
X-CSE-ConnectionGUID: 5Uhq9/+8ROOCIBvuod8ijA==
X-CSE-MsgGUID: 3RzotJC+SkiyDRrAHAr0Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4901911"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4901911"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:27:43 -0800
X-CSE-ConnectionGUID: deiAkR/BS6+8TZMjZ7aNXA==
X-CSE-MsgGUID: FeGiHnUFRPaZvwF3U5Pb0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13162874"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:27:41 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: [PATCH v2 0/7] drm/i915/de: Nuke uncore
Date: Tue,  1 Dec 2026 21:27:30 +0200
Message-ID: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Eliminate uncore from intel_de.c:
- add a display specific intel_reg_rw tracepoint
- implement mmio via raw readl()/writel()/etc
- add a new parent interface to get the pointer to the
  memory mapped registers

v2: Rebase due to xe uncore.lock removal
    s/__mmio_read_after_write_wa()/__mmio_read_after_write_wa_pre()/

Ville Syrjälä (7):
  drm/i915/de: Move the register tracepoint to display
  drm/i915/de: Pimp the intel_reg_rw tracepoint printf format
  drm/i915/de: Convert intel_de_read_fw() into a vfunc
  drm/i915/de: Use raw readl()/writel()/etc for register access in
    display
  drm/i915/de: Add intel_parent_mmio_regs() interface
  drm/xe: Nuke the compat uncore stuff
  drm/i915/de: Document intel_de_write8()'s usage restrictions

 drivers/gpu/drm/i915/display/intel_de.c       | 119 ++++++++++++++----
 drivers/gpu/drm/i915/display/intel_de.h       |   6 +-
 .../gpu/drm/i915/display/intel_display_core.h |   3 +-
 .../drm/i915/display/intel_display_trace.h    |  25 ++++
 drivers/gpu/drm/i915/display/intel_parent.c   |   5 +
 drivers/gpu/drm/i915/display/intel_parent.h   |   1 +
 drivers/gpu/drm/i915/i915_driver.c            |   6 +
 .../drm/xe/compat-i915-headers/intel_uncore.h |  66 ----------
 .../compat-i915-headers/intel_uncore_trace.h  |   6 -
 drivers/gpu/drm/xe/display/xe_display.c       |   8 ++
 drivers/gpu/drm/xe/xe_device_types.h          |  14 ---
 include/drm/intel/display_parent_interface.h  |   3 +
 12 files changed, 151 insertions(+), 111 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore.h
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore_trace.h

-- 
2.56.1

