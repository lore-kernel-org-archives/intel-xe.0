Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C094606A331
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dBv7y7Ho
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1770210E19F;
	Tue,  1 Dec 2026 09:46:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01A9D10E19F
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 09:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796118363; x=1827654363;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=OtwA3DuLx+Px0ZhaPsbPtxZgs/nXWzarm8C3b2m0jn8=;
 b=dBv7y7HoNeOTnCRNUXEKsjDTi3kxS5LHSmq3jLXV1PWCptJhzBDGnc3b
 aYDfohiU0+Da+OjjpjhgOpwjyqPGFn9+JXMiYewf/YX1lYLjRxnFC7mOx
 EPrFJg7FpJ0WL3oocvizmhBTGELR01UdhkGP1NNecijS/7auDU9Sb282t
 kYRh+23s+FVFbmZ0Vl+iFYBpV+vtjLUKbrnHEsN2qTC/BGbbYdEyTFdoy
 l43f7qSfRTYzun/DeSQQY2aN0xtLeTQtUe9Oi7T44Rb/pXevVRzQVIDqH
 sHCHIUjsUXfF1n5R6WqPUE8vQUnAgr0+l0ebyg+IYj2VXkqv5Yk/ZE9Q6 Q==;
X-CSE-ConnectionGUID: Yf5+bijLRs6c4PfDGOLECQ==
X-CSE-MsgGUID: V+uOS4m6T+Ca1yumxb5OtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4872279"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4872279"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:46:02 -0800
X-CSE-ConnectionGUID: F+c9759MT0Sc/0IJ1zx1Xg==
X-CSE-MsgGUID: 2vExA8vUS4OGt4T+ETC3jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13487294"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:45:59 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, ravi.kishore.koppuravuri@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v5 0/4] Handle sysctrl event for page offline full
Date: Tue,  1 Dec 2026 15:15:50 +0530
Message-ID: <20261201094549.3158286-6-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware raises a System Controller event when its page offline
queue is full and cannot track further pages until the queue is read.
Handle it by draining the queue and offlining the returned pages, so the
firmware can resume queueing new pages.

Also serialize the RAS workers using a ordered wq

Rev4: Wedge device for critical Bos for all callers
Rev5: Add serialization using ordered wq
      fail probe if device is already wedged

Riana Tauro (4):
  drm/xe/ras: Fail probe if the device is wedged
  drm/xe/ras: Wedge the device on page offline failure in all callers
  drm/xe/sysctrl: Drain page offline queue on queue-full event
  drm/xe/ras: Serialize RAS workers on an ordered workqueue

 drivers/gpu/drm/xe/xe_device.c              |   1 +
 drivers/gpu/drm/xe/xe_hw_error.c            |   7 +-
 drivers/gpu/drm/xe/xe_ras.c                 | 110 +++++++++++++-------
 drivers/gpu/drm/xe/xe_ras.h                 |   2 +
 drivers/gpu/drm/xe/xe_ras_types.h           |   2 +
 drivers/gpu/drm/xe/xe_sysctrl.c             |   2 +-
 drivers/gpu/drm/xe/xe_sysctrl_event.c       |  13 ++-
 drivers/gpu/drm/xe/xe_sysctrl_event_types.h |   4 +-
 8 files changed, 98 insertions(+), 43 deletions(-)

-- 
2.47.1

