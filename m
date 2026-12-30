Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1540606A68F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 07:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R28vreWT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6912710E2B8;
	Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C7FC10E269
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 07:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798617553; x=1830153553;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=6vauQ+tOkPV9etBKS7QyrUjAEX/GHXsNhV9eNp+kTSw=;
 b=R28vreWTOns5XmvJ4+e9beM0FdZzL0xhnZ9P+2pgiZASPTB8vrdWPPzc
 x+3RYd7/jsk0NCqhP7D1jjyqQTJB0azP5hNw20qdDjYS8X0cttswUvWse
 l//V5F7IOrLy9eAosiL40d4p7iP+0wgKFtD0sSY2V4xuCHPrEx4phG17B
 9ApbSeFasLqru4rh5ZMw0gArvfO/N8Op7+fysczaBYUKDJKBI1cLspp8U
 xh2RruWJFgljFVmVpO81snM5nbQVy85zYnHWznFve8Rm16ie40uNQkm9m
 ld+7SUHOsQUhEScvQvMJkAbKBdlQbPnaNK9SddfM9QKvRtN7xJSvl6T3i w==;
X-CSE-ConnectionGUID: eldPHZcsQ/+BHXMgGGVqIA==
X-CSE-MsgGUID: JN/eJzixQY2J1dikerPNOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7562448"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7562448"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:59:12 -0800
X-CSE-ConnectionGUID: V7N/XLEGSZaCy4pmvvFNCw==
X-CSE-MsgGUID: ovz60nqdTum5llf0twit1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="17435370"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:59:10 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v5 0/2] drm/xe/hwmon: Expose additional CRI telemetry
Date: Wed, 30 Dec 2026 13:32:09 +0530
Message-Id: <20261230080211.1670363-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v5:
 - Address review comments from sashiko and Badal.
 - Make the new telemetry nodes always visible on CRI.
 - Add helper xe_hwmon_pmt_check_fw() to check for ocode firmware load.

Karthik Poosa (2):
  drm/xe/hwmon: Expose platform VR and composite temperature
  drm/xe/hwmon: Expose memory voltage

 .../ABI/testing/sysfs-driver-intel-xe-hwmon   |  37 +++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 130 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.c                  |   7 +
 drivers/gpu/drm/xe/xe_vsec.h                  |  14 ++
 4 files changed, 187 insertions(+), 1 deletion(-)

-- 
2.34.1

