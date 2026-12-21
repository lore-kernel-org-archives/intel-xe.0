Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799A8606A628
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 19:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dCTngnBg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39FD510EE63;
	Mon, 21 Dec 2026 19:14:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1F6B10EA04
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 19:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797880478; x=1829416478;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0pZh8DEW3WwDeQT+6GD8EtlKxTEqxEJ3Sk0f99tswwc=;
 b=dCTngnBgnVg9KbsHIFjKzpashunCPuAtWh20/hvvDYLKG7yelZ0bT/Ak
 RL6+hkQasOj7QYcK4E12AV8V+Xe/7+tRZ2qaWsz5/79kMIK6YLoAd7eZk
 PuwlTaXUE414+48hVDU51YRHw3dNvbaJTXyjHnA7qiUHyeqhc+83MZHx3
 YpZeOJuMDFwd0a9CV6n+2yReZbXaiDXxwUB27J7p8kEO5wbzJfnF4S2oU
 X5PcS/QGYfsZaegRmhsGfduBGor99Vjy+Ma6EeOtOn90C7UHYMLpSKh81
 N5XQHm186HXrhtah9xrQJlHtq47RSJy3JJ3vnlRxk2N0F3Ghz9hnBcfRQ g==;
X-CSE-ConnectionGUID: iV5vWCAZTCiDan8T318T2g==
X-CSE-MsgGUID: sGJMDlglQ3GrGnQ6cW+pMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6581382"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6581382"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 11:14:37 -0800
X-CSE-ConnectionGUID: GtzejOu9Su2a4aWUbekUQQ==
X-CSE-MsgGUID: KHjWfHbNTJCOZHJ0LGjYxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18747465"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 11:14:37 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: harish.chegondi@intel.com
Subject: [PATCH 0/2] Support disabling of EU stall sampling at anytime
Date: Mon, 21 Dec 2026 11:14:32 -0800
Message-ID: <20261221191431.2636020-4-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pulling 2 patches from below series for separate CI run, so that patches can be
merged sooner.

https://patchwork.freedesktop.org/series/182219/#rev2

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Harish Chegondi (2):
  drm/xe/mcr: Add a function for multicast Read-Modify-Write
  drm/xe/eu_stall: Don't clear the buffer address when disabling EU
    stall

 drivers/gpu/drm/xe/xe_eu_stall.c | 47 +++++++++++++++++++++-----------
 drivers/gpu/drm/xe/xe_gt_mcr.c   | 42 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_mcr.h   |  3 ++
 3 files changed, 76 insertions(+), 16 deletions(-)

-- 
2.55.0

