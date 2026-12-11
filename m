Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6060E606A336
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 08:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D3TtPrdL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2240910E846;
	Fri, 11 Dec 2026 08:51:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D31A10E846
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 08:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796979105; x=1828515105;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oIWFI8wDg8Q75G6TSxZEsKJRrusNq9t2dBlc3ohXXnI=;
 b=D3TtPrdLI8vGXycdQZlVoyXdCWhetAAbn6MK9qmf5YPoPGu52UlcrSql
 IAY5iobzPtNqmnQ/wE3DnnqPxC4MIHZ50FKoxDQWGFgHZd3nfadUpdLVH
 AW7AvNNiiSXsHACg274J9MzJ27Trf252QpbO8Z2MvycaoSCu7T4d6Ki09
 lvYmkBM4YJdyfSB+Xq6vpl0w4vlcFikcdfwBY7uzuA5XVUkxsgrUMMEvZ
 RTeor2JtBJxYILxmreHRs8Rwz/WURF0bclg46zaCzLEgiCSBUONoMnsmT
 n81QFelvn4YbzLuKpVg3lIvgOmYdqxu2dw1TFiC3/B/T64MWieg+QmINW w==;
X-CSE-ConnectionGUID: CVuxQJsARkuxXPUmNWDX0w==
X-CSE-MsgGUID: C1BP5JXuSxmLK0CSiVnBnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6014883"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6014883"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:51:44 -0800
X-CSE-ConnectionGUID: zjkaOiM6RKW0SiHX0aXp1g==
X-CSE-MsgGUID: 8wkccL5XTemGChet6y2kvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16389725"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:51:42 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v8 0/2] Handle the device reaching its offline capacity
Date: Fri, 11 Dec 2026 14:21:32 +0530
Message-ID: <20261211085131.2869788-4-soham.purkait@intel.com>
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

 drivers/gpu/drm/xe/xe_ras.c | 68 +++++++++++++++++++++++++++----------
 1 file changed, 50 insertions(+), 18 deletions(-)

-- 
2.43.0

