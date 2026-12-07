Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71488606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fwEgwV2j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 367DA10F0F8;
	Mon,  7 Dec 2026 09:16:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F39610F0D6
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796634989; x=1828170989;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Aly0LUQ1AYuCwnpk1CaLRvvXlViku5DFyPLGAuQSpOg=;
 b=fwEgwV2jiCWq3soDtAtqV1CTNjjmKCwP71mnDzbCph5nz92Yc9/dMhDs
 MO+1W4ucP7G5+FZahxcY0cru2/QgoTyaSsacdgypWgfA0K9Yfyf4a8S2c
 pM8FilWZbROYHPE9FpGoJvYk5nYmEJ3WZgucpo36J4vCkdEsNab1ZgO4A
 ZaGFzD7KhLRaywRFavoLuWbZxkK9Z9DMnOhboQ7/zXJN5v5IfyIYigyJF
 rnvZt/Z8F7QjmipBIAHEzW+pE1b1sRU8ikrJamJImuc8WMoJED0sGZHFr
 yR/qgljTv8Tt/P4eqj9DH4TQojabz5oQOATTtUEkiwEqQShWcjfc+LGhG A==;
X-CSE-ConnectionGUID: Thi7yzSdQfmcMrnzf7dsZw==
X-CSE-MsgGUID: uRm8DFdHTOivN7/HGC5dLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5522052"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5522052"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:16:28 -0800
X-CSE-ConnectionGUID: r3bPPEAbRS2YypWXhnuiNQ==
X-CSE-MsgGUID: LbranercRliFgnrPv4L5wQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14911165"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 01:16:25 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4 0/4] drm/xe/ras: Suppress repeated DB-ECC reports
Date: Mon,  7 Dec 2026 14:46:21 +0530
Message-ID: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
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

v4:
- Rebase.
- Use is_page_hard_offline() in xe_ras_process_errors(). (Riana)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>

Aravind Iddamsetty (1):
  drm/xe/ras: Add helper to check hard-offlined pages

Mallesh Koujalagi (3):
  drm/xe/ras: Downgrade repeated page removal message to debug
  drm/xe/ras: Reduce log level for page actions
  drm/xe/ras: Skip reports for repeated DB-ECC errors

 drivers/gpu/drm/xe/xe_ras.c | 57 ++++++++++++++++++++++++++-----------
 1 file changed, 40 insertions(+), 17 deletions(-)

-- 
2.48.1

