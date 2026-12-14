Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFCE606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 19:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzzA/Lju
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7150710E0C6;
	Mon, 14 Dec 2026 19:21:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12B5D10E0C6
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 19:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276094; x=1828812094;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=rhne/1CU5puDIDnWCgcdc0x+RHLYGVa4Y2TM6IzvAZE=;
 b=NzzA/Ljuv1salUD0l08PxH5Y8BJ9rIUufjuo118+noO9HSDxKdvf35uX
 e/aFlqohsiXU4aUe7HbqGe0uwT8yUzbFY5W/16z7sw5F7ZCEfm4yupU+2
 +dgS22jrLVgdn0hD1Ou+QASGaqj1uq/pGTx7gXDTskvRKI0y7rl29ccWU
 R+0m/tUk1uTbsB06J+tFXQG7jqHOFOwzL6WwSm7TI3V1HVvAqstlestFd
 imRBm+5AnIXxrV25c0XhmTGn40QSK64VL1p7BZC6mwmSlHL5kabqBflVE
 IPJ8FWdcP+FIx2YyjrNRT43vJDE38ME3jhqSW+csp3xnU+cz2V17TB0Kl w==;
X-CSE-ConnectionGUID: LlL9WPEkTjWj6KRb5AZY5w==
X-CSE-MsgGUID: jDQ7T3k1RHO6XqShUnusVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6284719"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6284719"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:21:34 -0800
X-CSE-ConnectionGUID: RtmC18KyTQO98QFrEGxdcw==
X-CSE-MsgGUID: ymLXEIp0SqOQSLAecvQIGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16941071"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:21:31 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v1 0/2] drm/xe/hwmon: Expose additional CRI telemetry
Date: Tue, 15 Dec 2026 00:53:15 +0530
Message-Id: <20261214192317.3797978-1-karthik.poosa@intel.com>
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

Both features are not supported on VFs.

Karthik Poosa (2):
  drm/xe/hwmon: Expose platform VR and composite temperature
  drm/xe/hwmon: Expose memory voltage

 .../ABI/testing/sysfs-driver-intel-xe-hwmon   |  37 ++++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 115 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.c                  |   6 +
 drivers/gpu/drm/xe/xe_vsec.h                  |  14 +++
 4 files changed, 171 insertions(+), 1 deletion(-)

-- 
2.34.1

