Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C5A606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QIGfEhGq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D28810E8FC;
	Wed,  9 Dec 2026 02:04:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA00A10E8FC
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 02:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796781858; x=1828317858;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=KMeY2ZXVYdtdzugaQgeBr8tzit+RMPELrymt0FwRdBY=;
 b=QIGfEhGqchncg26nLYMU2l+1Jos1q2RYbheRgy21WTvWTiTu7JRC5Rtt
 JAJqAryY3UdDP9GkWbfS8Z0A9WV76ppH67gosLsmXB1WLY97lcNlRM/qy
 poXzvUQGDmU0gR9zjEBnFBmENSt4V+AV1ivbDPIDOlsfPnnwlrmE8y14O
 utrExAVQ/Nt5P5EX/NLnTIw3R8cA2pi/8vVBqUqV84OCMR6Bx632SDILO
 qFZGwMxor3+2/OyLzHY35yaERZD3KGk0LWCxjdLA8AtCyVeU+LPmYTFGh
 YhbEya8knBR88BOv/G30HvH8e+F3S0mwNLJ6MihS97qaWZ38wRczPpshL w==;
X-CSE-ConnectionGUID: dPRUaOscSXG6etOEIfgVFg==
X-CSE-MsgGUID: qdLdysWtS/GSVfxNoLHtsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5659001"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5659001"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:03:29 -0800
X-CSE-ConnectionGUID: bARULiQNQ825BEeYT3rMQw==
X-CSE-MsgGUID: IzTKJ9/hTKG5KNHwS4B/FA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15287183"
Received: from danielcm-desk1.jf.intel.com ([10.24.81.120])
 by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 18:03:29 -0800
From: Daniel Charles <daniel.charles@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: x.wang@intel.com, jia.yao@intel.com, matthew.brost@intel.com,
 jonathan.cavitt@intel.com, Daniel Charles <daniel.charles@intel.com>
Subject: [PATCH v7 0/3] FD close cleanup for XE
Date: Tue,  8 Dec 2026 17:58:51 -0800
Message-ID: <20261209015854.144585-1-daniel.charles@intel.com>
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

On FD close, serialized TDR cleanup can lag behind VM teardown. GuC
may continue scheduling contexts while their page tables are being
torn down, leading to CAT errors and repeated engine resets.

This series keeps the early scheduling disable outside the serialized
TDR path and makes FD close wait before releasing queue references.
FD close first kills all queues, then waits for each queue before
dropping its reference.

Changes since v6:
 - Return to the three-patch v4 approach, rebased onto drm-tip
   696b8e84e041 (2026-12-08).
 - Fold the killed-queue run_job assertion change into patch 2.
 - Drop the per-queue scheduling-state waitqueue, primary-only early
   DISABLE, TDR recheck and KILL-acknowledgement changes from v5/v6.
 - Update patch 3's waitqueue description for existing ct.wq wakeups.

v6: https://patchwork.freedesktop.org/series/175996/#rev6
v4: https://patchwork.freedesktop.org/series/175996/#rev4

Daniel Charles (1):
  drm/xe: Synchronously wait for queue kill on FD close

Matthew Brost (2):
  drm/xe: Read scheduler message opcode under lock
  drm/xe: Disable scheduling early on FD close to avoid CAT error
    cascade

 drivers/gpu/drm/xe/xe_device.c               |   5 +
 drivers/gpu/drm/xe/xe_exec_queue.c           |  13 ++
 drivers/gpu/drm/xe/xe_exec_queue.h           |   1 +
 drivers/gpu/drm/xe/xe_exec_queue_types.h     |   2 +
 drivers/gpu/drm/xe/xe_gpu_scheduler.c        |  13 +-
 drivers/gpu/drm/xe/xe_gpu_scheduler_types.h  |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c          |   1 +
 drivers/gpu/drm/xe/xe_guc_exec_queue_types.h |   2 +-
 drivers/gpu/drm/xe/xe_guc_submit.c           | 128 +++++++++++++++++--
 drivers/gpu/drm/xe/xe_guc_submit.h           |   1 +
 drivers/gpu/drm/xe/xe_guc_types.h            |   6 +
 11 files changed, 160 insertions(+), 14 deletions(-)

-- 
2.43.0

