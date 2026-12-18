Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1540606A337
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EHlcmkoJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94C2E113950;
	Fri, 18 Dec 2026 19:29:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3689B10E960
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797622175; x=1829158175;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=hn2zmmv12EEDfLqyXGvo0EAar8AanEuztDZZ42l7zvo=;
 b=EHlcmkoJ7UMfsKEdShCU6Hx68s6jAopcC4gtogLspyRu77aVEhoL/5j2
 XPJRgypshu8pS5hr0C1/WWpUTr5BrEsIhsiKd8lVgLm+WU3ZO1u2R7XHr
 49m+Z180Osm5DML4l1G3SFfRz6sr6lIqLaRV3Y5vgVN34WMuhUJdM/amZ
 oCXxTlO0cua4F/e11g6ZHVQaUBHkUhlmLg9p7OUBroQMWxXRqOBXMSH5M
 Ku2atc2eLJqkRxzdOrwYoEVGvq4VKojjFQ9Smuy6Y5Nm4Ko+l9O0Z0wlo
 ooFTR9R7AS5FxqCkAGN+berDt6XpOc6Zs8LcZsEtDUjvdqvubUNaqHGe9 g==;
X-CSE-ConnectionGUID: nrbgkUbwRmiUCJ9gUZSb4w==
X-CSE-MsgGUID: z5hLoW+lT9uer6N147petw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807304"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807304"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
X-CSE-ConnectionGUID: UgWBBiI+S7GXpRdnOQOc2A==
X-CSE-MsgGUID: UK12vs4wSoCN+l9pTFH6TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="17989541"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH 0/5] Support disabling of EU stall sampling at anytime
Date: Fri, 18 Dec 2026 11:29:23 -0800
Message-ID: <cover.1797621892.git.harish.chegondi@intel.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ideally, EU stall sampling should be disabled after the completion of
the workload being sampled. However, the userspace can disable it
anytime. If EU stall sampling is disabled in the middle of the
workload execution, it can cause issues with some HW transactions
in progress such as a TDL cache flush and EU stall data writes to
the memory buffer. In order for in progress transactions to continue
even after EU stall sampling has been disabled, TDL clock gating has
been disabled in a separate patch series:
https://patchwork.freedesktop.org/series/182071/

This patch series addresses the issues that can happen when
EU stall transactions complete after EU stall has been disabled.
After EU stall has been disabled, the driver should let any
new EU stall data to be written to the memory buffer, check for
any updates to the write pointers and let the userspace read
EU stall data even after EU stall has been disabled.

Harish Chegondi (5):
  drm/xe/mcr: Add a function for multicast Read-Modify-Write
  drm/xe/eu_stall: Don't clear the buffer address when disabling EU
    stall
  drm/xe/eu_stall: Apply and revert EU stall workarounds in open and
    close
  drm/xe/eu_stall: After disable, poll write ptrs until they stop
    changing
  drm/xe/eu_stall: Enable EU stall data read even if EU stall is
    disabled.

 drivers/gpu/drm/xe/xe_eu_stall.c | 161 ++++++++++++++++++++-----------
 drivers/gpu/drm/xe/xe_gt_mcr.c   |  42 ++++++++
 drivers/gpu/drm/xe/xe_gt_mcr.h   |   3 +
 include/uapi/drm/xe_drm.h        |   4 +-
 4 files changed, 154 insertions(+), 56 deletions(-)

-- 
2.43.0

