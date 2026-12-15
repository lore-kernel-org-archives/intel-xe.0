Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698B7606A321
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 06:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m2SmH2D+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2367910E245;
	Tue, 15 Dec 2026 06:00:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E7BA10E245
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 06:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797314425; x=1828850425;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bki9OXa1iLdy+4kalztFY8iUiLXHTeFXOkv0+jRT3FI=;
 b=m2SmH2D+yVXG1qtr/2hlzX1BilxOQEkvyDfWgxUq9HrTBwSKLmukdvOa
 JWPs77Knifnp1xeTICw2kiMZzuroS7F19uhM2FOZI/n7gX0UWWHNIs/7e
 ZajG3sY0M5iUsQ+TUOerB32KaAWqREigytCRPvfLJFu7oT+/amdqe8rd8
 y54tC7PLf0KblEbU8EMIHHbn/BaLkBTMsLQpqrCkyN6qaeFYaUcrm5vO/
 3ny626H27wvPGc9yDOOGgPPhCsbUpU+9o6FPYbqMuK6P7GCAYYFuOHrj8
 b9qV4P8fcRs7lDIvpkiu3j8jvyxUSxXtCodXI9OzX06cGM5Nxsg4w8/MF A==;
X-CSE-ConnectionGUID: UIxVRG6mSbCiKz1LaAHqrg==
X-CSE-MsgGUID: BnJF3vW5Q1mfRUubz4/bSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="137909"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="137909"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 22:00:24 -0800
X-CSE-ConnectionGUID: 1cMhnuA+TYabhvLxVyscYQ==
X-CSE-MsgGUID: pPUZvUhkTzuwjY0RD6B3fA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16783405"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 22:00:22 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v10 0/2] Handle the device reaching its offline capacity
Date: Tue, 15 Dec 2026 11:30:15 +0530
Message-ID: <20261215060014.534352-4-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

