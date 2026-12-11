Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62D4606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 17:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZTfQaPv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D16910EE0F;
	Fri, 11 Dec 2026 17:02:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43F9710EE0F
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 17:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797008535; x=1828544535;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=nMVuQoI8mATMoowGtMQZk+0hLZDU4WgZ+iM9o3u5+6k=;
 b=ZZTfQaPvbFQ36MvNcl+tDZvZiUWBbsWqe/FTxo35Eac+PGvIkQCU5pnK
 1sUzrvFADzY9qhLExspCKWYyapNtmFmjiQms/Rv/CoCZAtVT3MN2u1HPr
 M15pWeJ/If0lbkkIRgSvlOj0XXGpB39M39b+g9Galpxl5BymQByvtDCN0
 IAVbaMXN2ma+RE3/1pt4Sc82+9m9mwPSVe//A+cwkDUpooUcvbZ+S+DU9
 yw5D2LF07zTwYfQUMuNnlcHEu26JZnrziu4Hn/dXX84JY0GjiuBeEHdqL
 nSs/PtS+KhqXmpJDa09ZiakXFHtQ9hhqK+WWneDQpkZPWJP+PxPqL6bvj A==;
X-CSE-ConnectionGUID: dJoPmYOKS1+5bae5GpQxAw==
X-CSE-MsgGUID: S6kVkVK2SEyppLPlOL5Srw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5910129"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5910129"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:02:15 -0800
X-CSE-ConnectionGUID: xrFHV+XRQHeOzauyDGUkdQ==
X-CSE-MsgGUID: SMfi+qFWR+6WYRmA7P07rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16085845"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:02:14 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinay.belgaumkar@intel.com,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH 0/2] Fix min frequency setting with smaller rp0
Date: Fri, 11 Dec 2026 22:43:08 +0530
Message-ID: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
X-Mailer: git-send-email 2.53.0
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

pc_adjust_freq_bounds() sets the minimum frequency to
BMG_MIN_FREQ(1.2Ghz) for CRI and BMG platforms. But it fails to validate
if BMG_MIN_FREQ is within rp0, the max frequency read from fuse.
In that case, driver probe fails in pc_set_min_freq, when trying to set
minimum frequency to BMG_MIN_FREQ. This is incorrect.

Driver shouldn't disobey the values read from fuse. Driver should set
the max and min frequency within the bounds set by fuse.

Series contains 2 patches. The first patch does a refactoring to avoid
multiple commands to GuC to set the frequencies. The second patch adds
the fix for rp0 < BMG_MIN_FREQ.

Balasubramani Vivekanandan (2):
  drm/xe/guc_pc: Refactor pc_adjust_freq_bounds for new changes
  drm/xe/guc_pc: Fix the minimum frequency within rp0

 drivers/gpu/drm/xe/xe_guc_pc.c | 34 ++++++++++++++++++----------------
 1 file changed, 18 insertions(+), 16 deletions(-)

-- 
2.53.0

