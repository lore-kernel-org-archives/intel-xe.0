Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB73606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P53TJAwU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F38110E8E7;
	Mon, 21 Dec 2026 09:51:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1519D10E8C5
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846670; x=1829382670;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bmlLBB6UgTAp749UXdeR2eYWBgc+QUrsinO27V1Ls/I=;
 b=P53TJAwUvvPG+ZsoXFT8PSMn1yA6DJCg1YCZeOLerVV2ph5ea9lO0xSS
 n8Y1LoEPVjvkvodzf9KbiGT97peyna/sBF0403pf9HE8jrINpQj+ezIQ3
 0YihTiiN4lla9zQJSgUCfbFHHwym0PyCMuXhMHvIPYU4tVxYJ2IjZ+AEQ
 VmP8zaAVUQIKwZiHCxts/i9YS4XmvWUYOgYsQ4FU4SPm+lZCMv23RDUSY
 k7wlCtxn5kz2fXZMZMW3W7Yy3R95Eh3W8bQqNt5/lm+3+8w0gjeVVMTg3
 KkO9U8ghUdis0BPw303YfL4FXGcz+m0uY6/vcy80N1kxx5YFCjdSxm3w7 w==;
X-CSE-ConnectionGUID: M2OIqGqRTy2OTh+XVEQdaQ==
X-CSE-MsgGUID: Xr7HSNrfQRevAxqFYOwhNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6931318"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6931318"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:51:10 -0800
X-CSE-ConnectionGUID: hjwmvUvIRB61w31tdJxjRQ==
X-CSE-MsgGUID: zyOyDftwSPWwKIrfm5ITFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18592737"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:51:07 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v4 0/2] drm/xe/hwmon: Expose additional CRI telemetry
Date: Mon, 21 Dec 2026 15:22:50 +0530
Message-Id: <20261221095252.2775507-1-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series exposes additional Crescent Island telemetry through Xe hwmon.

The first patch adds temperature channels for VR 0-3 and the composite
temperature, with labels. These follow the VRAM channels to preserve
existing temperature channel numbering; critical and emergency limits are
not exposed.

The second patch adds the VCCDRQX and VCCDRQ memory voltages as in2_input
and in3_input, with labels. The 9-bit U1.8 values are converted to
millivolts.

Note: this patch depends on https://patchwork.freedesktop.org/series/180463/

Both features are not supported on VFs.

v2:
 - Add missing PMT sample offset for composite temperature. (Rodrigo)
 - Update hwmon documentation KernelVersion to 7.6. (Rodrigo)
 - Change xe_warn to xe_dbg for memory voltage reads. (Rodrigo)
 - Add debug log for unsupported PMT temperature channels.

v3:
 - Rebase.

v4:
 - Address review comments from Rodrigo.

Karthik Poosa (2):
  drm/xe/hwmon: Expose platform VR and composite temperature
  drm/xe/hwmon: Expose memory voltage

 .../ABI/testing/sysfs-driver-intel-xe-hwmon   |  37 ++++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 113 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.c                  |   7 ++
 drivers/gpu/drm/xe/xe_vsec.h                  |  14 +++
 4 files changed, 170 insertions(+), 1 deletion(-)

-- 
2.34.1

