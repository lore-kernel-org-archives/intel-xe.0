Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303D7606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m/4DQnKz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E79B210E27F;
	Thu, 10 Dec 2026 10:49:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAF3410E27F
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796899788; x=1828435788;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oIWFI8wDg8Q75G6TSxZEsKJRrusNq9t2dBlc3ohXXnI=;
 b=m/4DQnKzoVf0ywVLecEYV7gDyFvsfZC2uPMvPhIIyZiro/cdtBh+Z1Tz
 SQL5OhuTRSUi1G4DxFgQZ2psFDU/Ff6dJFJr0tq/+2Q3og/PtvSZmJnro
 dd0OTNZIwI9A34rMvpb0M03pOtae0Et7CloH1KDeMETCdUaKfvhno8+3m
 nb+y1DrNF86GLyMskFIF+OIgDLb2DmabkgTlUFD7UqqO9UMNdzZvqHYci
 IZiD7y7Hy0SbhR83GAzKL2FOLodCYiyZVUlIk4YSl66USWh46YKi7lQwk
 R8tR/vGGGJ5o922M2mPz7dWiI6ZaD+9OR1eR6dLmM6384ics7WicTGB4/ w==;
X-CSE-ConnectionGUID: MA3z6/JUTbSnq2kBd9cwRw==
X-CSE-MsgGUID: Dv79CZhxR92ST71iXJW10w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5801993"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801993"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:49:47 -0800
X-CSE-ConnectionGUID: ZyaiDP7SQUe2jSAHvsoVqg==
X-CSE-MsgGUID: SshDDjQNSGOzhBObpYm3Yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15577593"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:49:46 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v7 0/2] Handle the device reaching its offline capacity
Date: Thu, 10 Dec 2026 16:19:34 +0530
Message-ID: <20261210104933.2728172-4-soham.purkait@intel.com>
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

