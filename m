Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A665606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 06:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BwbvDIX2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0097510FC31;
	Wed,  2 Dec 2026 06:46:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9E7010FC31
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 06:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796193956; x=1827729956;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=/qCcHfhsWhYyZpoxS1loGa/ptwpN3pZgFNZBqQF+3I0=;
 b=BwbvDIX2ylHZBdt6jjV/IvTBjamDOsSVybPYoKBBY3cAeCOc1EyPxhoz
 bW922AdPYI+vQnKAcdFoJM7kakeKmQWOJMICs6MYsGvmqg+Mk+HoWUqGy
 sLQh+ntU+HyBqrkyU713KW+tZth4xj+q2D6MHIbJj6QXi+/UpbkAcVq1m
 6u9NNVn1JZROO6HIIv3jPZGeKL5Sa8GeAJHoG5FfULgomWjPJ9SQ/2WWi
 SaCg/dTAscg5Stv8J2u/v9N94Ey7wxmrkzEb13B6rUl3WFUrUu9n/Fioc
 Sl9zV5I+ztcvij90BLMR4cl0AYTwWjiVyxE/IWtjJOvirvWsREsZdK4Fx w==;
X-CSE-ConnectionGUID: a23ob9eLQqaSiSVAXQiF9g==
X-CSE-MsgGUID: TOBDv79lSVepqw+VdP62eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5005455"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5005455"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:45:55 -0800
X-CSE-ConnectionGUID: btDbHXnuSPqABg8ItLoH3g==
X-CSE-MsgGUID: PwZe0kguT3OJMkH6a3C35Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13727442"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:45:54 -0800
From: Varun Gupta <varun.gupta@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, gustavo.sousa@intel.com,
 tilak.tirumalesh.tangudu@intel.com, tejas.upadhyay@intel.com,
 piotr.piorkowski@intel.com
Subject: [PATCH v2 0/2] drm/xe/xe3p_lpg: Implement Wa_14028597154
Date: Wed,  2 Dec 2026 12:15:45 +0530
Message-ID: <20261202064544.15267-4-varun.gupta@intel.com>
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

Implement Wa_14028597154 for graphics version 35.10 when multi-queue
is enabled:

1. Back the low-4MB GGTT PTEs corresponding to the allocatable GGTT
   range shifted right by 10 bits (plus one trailing page) with a
   dedicated dummy page on native and PF, and restore them on suspend,
   FLR, and D3cold resume.
2. Add and enable the GuC workaround KLV
   (GUC_WA_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64) in the
   GuC ADS on GuC 70.81 or newer.

v2:
- Use scoped_guard(mutex, &ggtt->lock) in ggtt_map_low_4m_wa() (Gustavo)
- Update SR-IOV VF deferral TODO comment (Piotr)
- Clamp low_end against min(SZ_4M, ggtt->start) in
  ggtt_restore_low_4m_locked()

Tangudu Tilak Tirumalesh (1):
  drm/xe/guc: Enable the KLV for Wa_14028597154

Varun Gupta (1):
  drm/xe/xe3p_lpg: Implement Wa_14028597154

 drivers/gpu/drm/xe/abi/guc_klvs_abi.h |  1 +
 drivers/gpu/drm/xe/xe_device.c        |  3 +
 drivers/gpu/drm/xe/xe_ggtt.c          | 97 ++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_ggtt.h          |  1 +
 drivers/gpu/drm/xe/xe_guc_ads.c       | 12 ++++
 drivers/gpu/drm/xe/xe_pm.c            |  3 +
 drivers/gpu/drm/xe/xe_wa_oob.rules    |  1 +
 7 files changed, 116 insertions(+), 2 deletions(-)

-- 
2.43.0

