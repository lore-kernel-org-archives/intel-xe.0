Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780EC606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SCTxCyC5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EF5510EC04;
	Fri,  4 Dec 2026 14:12:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C195310E845
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796393558; x=1827929558;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=WHEzO550Vwmuycc7AUSVcdSTHXuiaeS8Rr10qDOtMA8=;
 b=SCTxCyC5ZU8i1EloNdjwXApaptrESuYX89CQJNEhFqLOKvy0/XJFg+nn
 4KFwnpYEJtIjgfScVWgIowMiIu0tbtFjIXI6B5S2Iitx0nhHRrxpe8rRh
 UgaV++/TcfDQkMWEkw1OvNZlx5xg8UW2GQ0SFRDghLQDFsqj8dvmblkd9
 gDKXU6qntYVBv2x4AMy+qXHx6fEtHuf+oI5u3KTb7o4Gebi9DKqpfBiT1
 MeE5B3l5C46PjHUTDhh2ax3FfwsXUkggbVVhe081TJTl1o3eGeO3oNUp1
 25tibLI/OXVRFSCYSi5l8z/GRs8hbYZpcZ8gV2OVpE8E9bY5alDVCnKp1 w==;
X-CSE-ConnectionGUID: dHPcu+ksTr+S39OjG2NiHA==
X-CSE-MsgGUID: tRHKMvuYRhmFsO+oFdg+jA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5381243"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5381243"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:07:57 -0800
X-CSE-ConnectionGUID: BEYqRBpPROy9Ga6GAN61Og==
X-CSE-MsgGUID: MmKKR0U1RH618yh+8ZB3KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14478420"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa009.jf.intel.com with ESMTP; 04 Dec 2026 06:07:54 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v3 0/3] drm/xe/ras: Suppress repeated DB-ECC reports
Date: Fri,  4 Dec 2026 19:37:49 +0530
Message-ID: <20261204140748.2397546-5-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Firmware can repeatedly report DB-ECC errors for pages that have already
been hard-offlined. These reports are not actionable, but they still
generate logs, events, and CPER records.

The patch series suppresses the duplicate reporting while keeping the
existing page offline handling unchanged.

v2:
- Let the memory handler decide whether to skip the reports and send the
  event after the handler. (Rodrigo)
- Remove info log from xe_ras_process_errors(). (Riana)

v3:
- Set quiet flag in handle_page_offline(). (Riana)
- Change xe_info to xe_dbg.
- Handle DRM-RAS event properly. (Sashiko)

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>

Aravind Iddamsetty (1):
  drm/xe/ras: Add helper to check hard-offlined pages

Mallesh Koujalagi (2):
  drm/xe/ras: Downgrade repeated page removal message to debug
  drm/xe/ras: Suppress reports for repeated DB-ECC errors

 drivers/gpu/drm/xe/xe_ras.c | 79 +++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 26 deletions(-)

-- 
2.48.1

