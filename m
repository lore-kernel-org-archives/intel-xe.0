Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38445606A327
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 10:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NXonS34k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC0DE10E2BB;
	Tue, 15 Dec 2026 10:42:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A22310E275
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 10:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797331322; x=1828867322;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=50lZN5KoaEphWXfu7rcEajgDFTwdiSrdnzGacQK3kJc=;
 b=NXonS34kYR1hxBxGT1PvCYgmAIfRvkyyEJbXAov2mDJc7lmwfcdLyDKl
 Dl7JoSl/kA1JmMVEm5JF9V3OnetZYCMgij7onEBqD2fY0U0uDYVZDaW+T
 ED6umwzIMhTyRNPbHOXehbmlmjFBIBW/U3A1DDqyasUkLIHHP7nEr+hwz
 sjUcewpmUdEMGkRNAXJRE1UMYbrqo6OFeHrDsRFxrQbIat28VUhFWOnbb
 d/bKXA1gNI6wyW/M5GBwbfXuPbqGk2HWouDArXZw8MZETqYaK/ufCG3iJ
 HHeIaR5a1iFrxLDWVSqWglFnM/EWqVYP1Kcff8yA2Ltb8EPYgdRiNFaZg A==;
X-CSE-ConnectionGUID: upcBurkrQkqgIXGcoGCGGg==
X-CSE-MsgGUID: 5UigNt8MQ+u44ty3iqXwsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6271771"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6271771"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:42:01 -0800
X-CSE-ConnectionGUID: 2DQzmgGhR7Or7izV03PFrw==
X-CSE-MsgGUID: pp7G6pg0SJ+Gh0Q5ANJt7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17216871"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:42:01 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Subject: [PATCH v5 0/2] drm/xe: Fix device teardown from the final VM put
Date: Tue, 15 Dec 2026 16:07:46 +0530
Message-ID: <cover.1797222296.git.sanjay.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Since drm_gpuvm holds a device reference, the final VM put can drop the
last device reference and run device teardown in a worker that teardown
itself waits for, like the async BO free worker flushed by
xe_bo_dev_fini(), or the TTM delayed delete worker drained by
ttm_device_fini().

Patch 1 adds an xe_vm reference count, so that xe holds its GPUVM
reference until the VM destroy worker does the final GPUVM put on the
module-lifetime xe_destroy_wq.

Patch 2 does the parent BO and VM puts last in xe_ttm_bo_destroy(), as
the device must not be used after them.

v5:
- Drop the drm_gpuvm change and hold the GPUVM reference in an xe_vm
  reference count instead (Danilo).
- Add Cc: stable (Matt).

Sanjay Yadav (2):
  drm/xe/vm: Do the final GPUVM put from the VM destroy worker
  drm/xe/bo: Put the parent BO and VM last in xe_ttm_bo_destroy()

 drivers/gpu/drm/xe/xe_bo.c       | 13 +++++++----
 drivers/gpu/drm/xe/xe_vm.c       | 38 ++++++++++++++++++++++----------
 drivers/gpu/drm/xe/xe_vm.h       |  6 +++--
 drivers/gpu/drm/xe/xe_vm_types.h | 13 ++++++++---
 4 files changed, 49 insertions(+), 21 deletions(-)

-- 
2.43.0

