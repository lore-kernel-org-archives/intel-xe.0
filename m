Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E75606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 15:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kh0IHMEJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8F1310F778;
	Mon, 14 Dec 2026 15:54:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A84510F778
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 15:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797263637; x=1828799637;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0RIigLv9Im8Q8BJQMmA5CqzXXmo0dWIkdfEz+ekvj/E=;
 b=Kh0IHMEJY7pdlwwPJb3AfgIRBjmqOVf/2Kp5SDz3eCwjD1j7f8hX1aG4
 zag13P+7ns5xTkGnT6GlCK1w46rBXC53P19+0JAISBIGYgGSoOABbhSeA
 KNLpfig3C81QiQN37GPZbuLuv58EyPr+KsZtDd7wbqP9worFPT4ri/GsJ
 6MmlNYahvnwcWNMQhLN/SG4L1KLthS379a06eQSUl7FfVE06VWJkKtJZV
 ztTTgiYnhZ6jgKfO/PQNoJnRTx2+y5XN03opE+SLj6Z+HS1wrjLHHl3El
 pdgfcNl/3fGp9a4G5pulEUltqGTgcT8FtBYVQise261BBqpB2IK/UjRLW w==;
X-CSE-ConnectionGUID: P3XHyn3bRBW2lEJehQ3dwg==
X-CSE-MsgGUID: wEn8whlYTY+X+TZibiacDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6290798"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6290798"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 07:53:52 -0800
X-CSE-ConnectionGUID: /6q3RZlWSJicKyLM1H3qgQ==
X-CSE-MsgGUID: o5JpaD2QRziZTG0p7X1hVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16587749"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 07:53:49 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v9 0/2] Handle the device reaching its offline capacity
Date: Mon, 14 Dec 2026 21:23:39 +0530
Message-ID: <20261214155338.284741-4-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

 drivers/gpu/drm/xe/xe_ras.c | 63 ++++++++++++++++++++++++++-----------
 1 file changed, 45 insertions(+), 18 deletions(-)

-- 
2.43.0

