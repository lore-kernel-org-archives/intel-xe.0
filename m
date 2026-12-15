Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6614D606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 04:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZpxNx6a+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DF3210E67F;
	Tue, 15 Dec 2026 04:51:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D80F610E5DA
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 04:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797310255; x=1828846255;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=aeDDc+7hgtCmCaPoPbQ8GLPZrDtLSf+yTgoFrDqYAKc=;
 b=ZpxNx6a+Y9wHds4PRC6o8OtlEaZAGcHbTHlMxNl59r11ZwnycWmOCAxf
 GbeqRYcI5GhMYXLRykANXwTomL8HKN4ATpnhOt2py3dMjQNDkOjQBKfMr
 NhsKbwxgNwF9UzR2oHtCKw+ZFvU70ghNDQJ6g7ZJhPjOgcIDRulE5llpb
 9XlqnzwIhPsb04WEOs2vNzQ8st1EMdWx0Ta6ir0phOUe2paJ/k3Cwvyy5
 +LyEJhEg2/gsUQjBVX2T9AV74LAnUf8Mg+B7/kZIbblUuxYfsCI2lIb8y
 4DBGZpy1xRjVAsqQVxHfm8zCO6q7Ee+NKbEyTWalmHAsFBD/RvGvHgJYr w==;
X-CSE-ConnectionGUID: k86E+PsoTRSlHRJngJK3xw==
X-CSE-MsgGUID: lz40VFagSlyZGxHTyULqfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6206117"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6206117"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:50:54 -0800
X-CSE-ConnectionGUID: fZdSRernSx+j+/A8Cm2uzg==
X-CSE-MsgGUID: L0XFb1ErTsCDWdZ1lJbu9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="18593812"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:50:51 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v2 0/2] drm/xe/hwmon: Expose additional CRI telemetry
Date: Tue, 15 Dec 2026 10:22:35 +0530
Message-Id: <20261215045237.3924302-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Karthik Poosa (2):
  drm/xe/hwmon: Expose platform VR and composite temperature
  drm/xe/hwmon: Expose memory voltage

 .../ABI/testing/sysfs-driver-intel-xe-hwmon   |  37 ++++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 116 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.c                  |   7 ++
 drivers/gpu/drm/xe/xe_vsec.h                  |  14 +++
 4 files changed, 173 insertions(+), 1 deletion(-)

-- 
2.34.1

