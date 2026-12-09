Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F32606A68B
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PdW+AX1b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD16B10E268;
	Wed,  9 Dec 2026 20:50:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75286112699
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 20:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796849419; x=1828385419;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=VGTJIy8NroisWJFPBru2j5p/gzIY4slEszFrOQnVSVw=;
 b=PdW+AX1b0CMg6fe8YiZ5BkeMqZ0kBT035jjJPdTtSzRafqch0gIrtbSM
 2KEbvL+ONgS+sjApHsHoPF0n8ShOOsNRtSdhz4Qf3M2/gX1fEmPbf/rWZ
 NDiqNi7IO/cmiHYGAUmWtvO4t/7lKZWnjzbZjQgZIsFPtmlaomOVR2smt
 06zLqgONg96HmOHXC6O6mn7VUiDlA+auUGYPEzwDY10mU+pLlwNCvsZ1+
 CP0cStRqFFJtpkap1BynwybkL9QDsvymiqy0nkMkXYtcD9a703iN2+mFx
 tNMXjLoqjXZt4y7fZMJPUae/ubCdMYPJPwA58mfHwpctK0TeKGG97cpR+ g==;
X-CSE-ConnectionGUID: 5tBwrz4MQ3yZagkprcrEVQ==
X-CSE-MsgGUID: lryBhjZOQ9qVXCFIc++tzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5822071"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5822071"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 12:50:19 -0800
X-CSE-ConnectionGUID: m5QkMIuhRfalAc6/1hPe5A==
X-CSE-MsgGUID: x3jl6kmsT8KivGzv96w6jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17135233"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 12:50:16 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v6 0/2] Handle the device reaching its offline capacity
Date: Thu, 10 Dec 2026 02:20:09 +0530
Message-ID: <20261209205008.2664910-4-soham.purkait@intel.com>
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

When the firmware's page offline list is full, no more pages can be
offlined. Wedge the device with an unknown recovery method in runtime
and fail the probe if the list has reached its maximum number of
entries at probe. Report the issue for both of the cases.

Soham Purkait (2):
  drm/xe/ras: Wedge device if page offline list is full during offlining
  drm/xe/ras: Fail probe if page offline list is full

 drivers/gpu/drm/xe/xe_ras.c | 48 +++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 13 deletions(-)

-- 
2.43.0

