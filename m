Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49484606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mCHsR5PX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C9F0112A9D;
	Thu,  3 Dec 2026 17:45:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11828112A9D
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796319904; x=1827855904;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=XGEwDjnkJbwYDTVC9mCTnGbiLHr53yMhZy2w8xIDa5A=;
 b=mCHsR5PX33hlHkQUxOFR++vOERBrznL7UgsF2eQUyt1vZ+4mVqoceIta
 VsibCpqujRkbMLW9z0napFx2IxdKnvNoggtJ2pyYwhW5kbwuv6qSV7oz3
 Cp6oxnjkgPn206lYOS5bJVEUzEBaY9c/iPPNx24UMBGjXO3qescrjZ8Sv
 xMrBbtrS32RJqgflehpJScH/FTmcCPw6Xh2bJnZcmTGdR/r/RfEXDE8Wx
 7veGER3OPZ8uhjZjqiERJP53Xk6CJDzkSleYJQVbpooqKXfaEjCuYwgUJ
 5yyF9mig4KnHUbOq0f3EzXxdMJQbf8V+HRCeGT9G5iYzGCkkWegv36mA9 Q==;
X-CSE-ConnectionGUID: OOaQI7FTQ6yttBCChssDCw==
X-CSE-MsgGUID: +FB7EEXmQdKxWPTzWdjQgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5306571"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5306571"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:45:03 -0800
X-CSE-ConnectionGUID: CP5nzfF5R+aARRERGCsI/Q==
X-CSE-MsgGUID: bUQSsfXiQN6KYXc789mY+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13662482"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:45:01 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH 0/2] drm/xe/ras: Configure USP AER via system controller
 mailbox
Date: Thu,  3 Dec 2026 23:14:50 +0530
Message-ID: <20261203174452.1398280-4-soham.purkait@intel.com>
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

The driver downgrades the USP Uncorrectable Internal Error to non-fatal
by programming the AER registers directly. This is not done when the OS
does not own AER, or when the driver runs under a hypervisor, as the USP
is not accessible.

This series requests the same downgrade from the system controller in
these cases.

Riana Tauro (1):
  drm/xe/ras: Add RAS config command to downgrade AER uncorrectable
    internal error

Soham Purkait (1):
  drm/xe/ras: Use RAS config command for USP AER downgrade during
    passthrough

 drivers/gpu/drm/xe/xe_ras.c                   | 89 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_ras_types.h             | 58 ++++++++++++
 drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  2 +
 3 files changed, 149 insertions(+)

-- 
2.43.0

