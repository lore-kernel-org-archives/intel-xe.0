Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B339606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OKp8ZaML
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BFB61131AE;
	Thu, 17 Dec 2026 15:38:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAA1510E5B0
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797521915; x=1829057915;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Q3huYeLh72u+wsdYlC5BbnzcdA7x2NM8iYY99jIeGPg=;
 b=OKp8ZaML9hGrfVmqXerJsfIWeUdcSQby6p4x7L5i5LmFJJEWaLTCQXyL
 l7Aeg96kKaxuoxxGI9uewetKNCxuXBDhLpB3bkzDu2WRMx0SBTnsxr/dC
 FSU8fjYga6eiFJvvk1Eiuw3eRiAvjgTymJ//KF3LIwwkXF6OHFMCX0NyG
 76EVJJqXimijTRFFkpPvVT1dh1pFT9I4Z95FWhCcNkT3uH7VOD9CGhm3c
 2pOhityFE9l7U08SWrpd9vIdOlAmI5qLKX5or5iZ/8X9wKC53GBOgrQe9
 OC8JAmaPKWIIPOj88Ld+mPyWnUvU4TaXbf1xwTn5RfaH3N4kuDcek11J9 Q==;
X-CSE-ConnectionGUID: +6pG0OhMRlm6W6K3DUex2w==
X-CSE-MsgGUID: Fg1yTApnSiOwPOoEvBm72g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6694850"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6694850"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:38:35 -0800
X-CSE-ConnectionGUID: tkdlmlByQzWbMWmZB3Gg1A==
X-CSE-MsgGUID: 295lJqI8TmWKWUKm4wBluQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9235733"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:38:32 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, riana.tauro@intel.com, sk.anirban@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 ravi.kishore.koppuravuri@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v3 0/2] drm/xe/hwmon: Expose additional CRI telemetry
Date: Thu, 17 Dec 2026 21:10:18 +0530
Message-Id: <20261217154020.1292492-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

