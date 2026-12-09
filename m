Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D41D606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HvLg813I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 549221120EF;
	Wed,  9 Dec 2026 10:03:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E451210E4C3
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796810629; x=1828346629;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=6Uai5WCT5EyUVYCvhQ0DLU2qEx3NIPyxeKTgOIsqe3U=;
 b=HvLg813ICWiphGg4+LYjyZXSo2NcIT8wowZUm+zOywdB2G6iMJIkqHn/
 lqwnrNdxIL4RZdlZJUZfZkyDvZgiW8uYYxqKsTGefhfcJrRmfNed91c5x
 PiluJMwXTdqm1ov5YK2ziEUgziDRUSIpzsTTqV+DCoBb2tvbd9sC0fRU2
 CrCUIs+FnG8mEu1gTw8wwQtfD94j+1S4wPzqML+nB6jFCFVClanj8wWwv
 523ft8iCYNJQc/GhDVk3dk6wTFTn1fIAn4/JWDJ9BL2rsz4ofxLfEmKM4
 4EBujleqiY/v8siMWKeE0vSL+3LrN3ln6WrJfxlbzUhSbJub1ClJIp4Sl A==;
X-CSE-ConnectionGUID: /6X+wUxPRT2dCg80gs872Q==
X-CSE-MsgGUID: y97/N7btTdiJ9EjSyKYvfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793264"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793264"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:03:48 -0800
X-CSE-ConnectionGUID: kiAxO6WpSO21eQcB5lDsCw==
X-CSE-MsgGUID: 1ElO8JkfSnqJymdtWWggbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15446318"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa001.jf.intel.com with ESMTP; 09 Dec 2026 02:03:46 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v5 0/2] drm/xe/ras: Suppress repeated DB-ECC reports
Date: Wed,  9 Dec 2026 15:33:00 +0530
Message-ID: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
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

v5:
- Add is_page_hard_offlined() function and remove first patch. (Riana)
- Move xe_log_comp() CPER emit function in handle_page_offline().

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>

Mallesh Koujalagi (2):
  drm/xe/ras: Downgrade repeated page removal message to debug
  drm/xe/ras: Skip reports for repeated DB-ECC errors

 drivers/gpu/drm/xe/xe_ras.c | 36 +++++++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 11 deletions(-)

-- 
2.48.1

