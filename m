Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836B6606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kgUtoddV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49C9510E34D;
	Wed, 16 Dec 2026 06:37:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA68210E34D
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797403063; x=1828939063;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=1UyOnXO75qonfnMZP7l7VxWUXH5RKSj7yHismwnUPQA=;
 b=kgUtoddVM6QxW9qD1AjKW66aFOtMERpOdErP7U+zjDfu4we8uZnjiWLW
 8IJr/WIiGb4vUlSZ/Cg11SY2+GQu+Cq2eTOFuSUC/nQYyTtyQIe6tv04t
 kl/5c99uoZw9SXm07I8V3J0mXQy93687jTLKtgWv1mngNXLpb5+4G+YUZ
 ULf0gr2ZYdR6x+0XuoNGSciarRuoI4WHD4GNnJKVxtNOvf2xhi5i9jV5o
 zW9BQiE8sEWhOR9PR89m2tLf8bE+jWijQVmF0SYlt/CbRQNQM4c0FdFLe
 RzRo3toHedULVelIdpJzxvH4Z7feMiZ7er/JhfOQ1a1E5UZSov5jxChxb Q==;
X-CSE-ConnectionGUID: eZY5r8tkSrKJ4VMliCLVjQ==
X-CSE-MsgGUID: MRFw1WZ2QsCCRpNXaSYeYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6355444"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6355444"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:42 -0800
X-CSE-ConnectionGUID: gtrcFw7+TzOGESsY1iANkw==
X-CSE-MsgGUID: Lk1WZY+eRXubv1wMYhLbsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17735534"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:40 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v11 0/3] Handle the device reaching its offline capacity
Date: Wed, 16 Dec 2026 12:07:33 +0530
Message-ID: <20261216063732.922450-5-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the firmware's page offline list is full, no more pages can be
offlined. Wedge the device with an unknown recovery method in runtime
and fail the probe if the list has reached its maximum number of
entries at probe. Throw a SIGID for both of the cases.
The page offline processing is skipped if page offline policy is disabled.

Soham Purkait (3):
  drm/xe/ras: Wedge device if page offline list is full during offlining
  drm/xe/ras: Skip page offline processing if page offline policy is
    disabled
  drm/xe/ras: Fail probe if page offline list is full

 drivers/gpu/drm/xe/xe_ras.c | 64 ++++++++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 18 deletions(-)

-- 
2.43.0

