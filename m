Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D76606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XHQy9Hpu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F0E611286A;
	Thu,  3 Dec 2026 13:16:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E3BC112898
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 13:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796303781; x=1827839781;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=V4P7IKn1xnMQwM1aZtFKIoqCVEDsM7XHX9nuKoDP8c8=;
 b=XHQy9HpuGhh1CsqwjZeUa4jm2NbRdrN1X+L8eo+Kd0s+4AU+EaXbxqq/
 jj32qCZAhfwKq6weRupMnujKa9Ww8cL3zEheOBuxIusND0s8ukhi6tJJ+
 H7Km6RdjbC1fnEc2lPcfSfiC+huMXtcTzYGOUFOOI6twoOrrf/Ryiyadz
 YXbxeugQWpxiDhAxWwfur3jol3Zdtr7DYZUx4goULDkd6NNbkT7+pGYq6
 kwQXJKV5dQMLBIHx2GIZ3Q1/wOMwH85uqzj49K9IpY+g1neBXB6MZmHiq
 d3rLf6OzxQQoDWj+DwvtvAd4WoCLrjmp0PtoRknurJ40ZmlYu645R00NS g==;
X-CSE-ConnectionGUID: HWTSSCprRIei/91+hiB4zw==
X-CSE-MsgGUID: Duf81J7QRJGqX/Y50PMn2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5309011"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5309011"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:16:20 -0800
X-CSE-ConnectionGUID: d+niq4/dQ/WoMJQFm6vC8Q==
X-CSE-MsgGUID: e9429ml4Q+KHONH41kWmKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13947147"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:16:18 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v3 0/2] Wedge device if page offline list is full
Date: Thu,  3 Dec 2026 18:46:11 +0530
Message-ID: <20261203131610.1375755-4-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the firmware's page offline list is full, no more pages can be
offlined. Wedge the device with an unknown recovery method in this
case, at probe and at runtime.

v1:
 - Refactor subject lines. (Riana)
 - Split the patch. (Riana)

Soham Purkait (2):
  drm/xe/ras: Wedge device if page offline list is full during offlining
  drm/xe/ras: Wedge device if page offline list is full at probe

 drivers/gpu/drm/xe/xe_ras.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

-- 
2.43.0

