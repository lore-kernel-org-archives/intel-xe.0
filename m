Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FBC606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 12:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4il0abW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D4A910F2AD;
	Mon,  7 Dec 2026 12:16:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DD7410F2AD
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 12:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796645761; x=1828181761;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=fd2AmWcVQYDSPQ9Jd54WZFz37+1jK8Xxf1Hd963+LnY=;
 b=D4il0abW5B6SAdMJUkJEhjcpnYVGKJOtbZ1V/H0nWW8b6gVdVlzoC9jP
 eF0q0mpWJtzA1OWZGjW8oaKGvJKgxnUEqM0ygYwV2iip4dhLBl+Uujk5K
 qHg6gC9ZeEEpsUqoX9TdSZABOAl8tbzEr/V8tneJZoi34ABgxp1cZLid0
 lu/qcfQWXJvpTHp2TNrSSGZ7uQNKxx5wBCgvr6ro60BwkDIVmRCKWD84e
 9FfsD9Uu4Sk4qAUIhCNLXFMhZVfl7L3CQEF76mq//y5Pvx1G9btCVrarZ
 rjUPqCQ/RV2Osn9q+H/gPOFr07jboI/wthl0958sk7kA+YckBG7yoKPw3 A==;
X-CSE-ConnectionGUID: S+jKfTt/QJGh1UZK7iLByQ==
X-CSE-MsgGUID: Sx+RDpbiRe+IQ6MMaTm8Sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5465498"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5465498"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:16:01 -0800
X-CSE-ConnectionGUID: LGk3wnaXRZOrqo24YaX4Qg==
X-CSE-MsgGUID: n6ipUGzHRzeNAFYpcF+tQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14802178"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:15:59 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v4 0/2] Wedge device if page offline list is full
Date: Mon,  7 Dec 2026 17:45:51 +0530
Message-ID: <20261207121550.2274185-4-soham.purkait@intel.com>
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
offlined. Wedge the device with an unknown recovery method in this
case, at runtime and report the issue at the probe.

v1:
 - Refactor subject lines. (Riana)
 - Split the patch. (Riana)

Soham Purkait (2):
  drm/xe/ras: Wedge device if page offline list is full during offlining
  drm/xe/ras: Report page offline list is full at probe

 drivers/gpu/drm/xe/xe_ras.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

-- 
2.43.0

