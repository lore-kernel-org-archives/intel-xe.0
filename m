Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015B9606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bpm3ZjkY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B705B10E25B;
	Fri, 11 Dec 2026 00:10:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9BA110E11D
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796947843; x=1828483843;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=zXmVFYS0fLuTpkDSnFru41EgxDkGXkNRcZCTqWROhhc=;
 b=bpm3ZjkYpiX6n+1LhW4QA9pO7XboPBL63wwA6hKBgh3PKqfgY1vf3dVo
 Id93MshYvVzRl4lakZ4QFFV2e1D4K3SqXHPsGr4ujglfvFb7gKXitsm4a
 AEgOGSoqa8G3oGEEPU3xXYmyvTPbo1DZu1sKPDKQ49VsMt5OxDGDIzIMV
 8egZaLfNKIkyEMlgxPQnRI30KpEMqonhZH9UZv5xlrgGelZnkXQEEbNML
 kLN1dfd4Ok4ECVBOwhJxI2+pfOvGqaWUBV9OnMFEZmGRBahgtIUqOeP8/
 eiRRCP++YgO90Msq8Ra+13WuoMWl9bBjxE4OSBT77lQ3jUYDVVkcJ0cuO g==;
X-CSE-ConnectionGUID: Xg2KgHC+SW+6FxjB3NHR8A==
X-CSE-MsgGUID: ARQCfJrpSMyTqgbZM5FRUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867140"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867140"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:10:43 -0800
X-CSE-ConnectionGUID: EQtEFOB4QuC521/h1esXtw==
X-CSE-MsgGUID: d5NHwv09TambXrenwtxtUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15829058"
Received: from dut6290acmr.fm.intel.com ([10.36.24.111])
 by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 16:10:42 -0800
From: Brian Nguyen <brian3.nguyen@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Brian Nguyen <brian3.nguyen@intel.com>
Subject: [PATCH v2 0/6] drm/xe: Decouple TLB invalidations from GT topology
Date: Thu, 10 Dec 2026 16:10:42 -0800
Message-ID: <20261211001041.2772922-8-brian3.nguyen@intel.com>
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

The Xe TLB invalidation framework was intended to separate the GT/GuC
specific logic in the backend from the generic, GT-agnostic code in the
frontend.

There are a few assumptions that break this divide:
 - Fence timeout devcoredump capture assumes a GT
 - Page reclamation is tied to the primary GT's TLB invalidation index
 - TLB invalidation state creation requires a GT
 - Exec queues are tied to the GT topology:
   - TLB invalidation state is indexed through
     XE_EXEC_QUEUE_TLB_INVAL_(PRIMARY/MEDIA)_GT plus a tile offset
   - Dependency schedulers are hard linked to primary_gt/media_gt
 - VM bind queues, direct PTE zaps and VM close derive the TLBs to
   invalidate from for_each_gt/tile walks
 - The CPU bind queue holds only the GTs' TLB invalidation states

This series removes these assumptions.

A list in xe_device keeps every TLB invalidation state of the device,
and a TLB invalidation state is referenced by its index in that list
rather than through a fixed topology of tiles with primary and media
GTs.

Each VM has a mask of the TLB invalidations that cache its page tables,
so walking a VM's TLB invalidations is done with for_each_vm_tlb_inval()
instead of iterating over the GTs.

The expectation is that nothing changes for the existing TLB
invalidations.

Patch 6 adds xe_vm_create_tlb_inval() in preparation for a future use
case, allowing a VM to be created with a specific set of TLB
invalidations. It has no in-tree user yet.

v2:
 - Rebase to latest.

Brian Nguyen (6):
  drm/xe: Allow TLB invalidation clients with a non-GT backend
  drm/xe: Move the TLB invalidation timeout capture to the backend
  drm/xe: Add a device-wide TLB invalidation list
  drm/xe: Add per-VM TLB invalidation mask
  drm/xe: Let the CPU bind queue hold every TLB invalidation
  drm/xe: Allow VMs to be created with their own TLB invalidations

 drivers/gpu/drm/xe/xe_cpu_bind.h         |   4 +-
 drivers/gpu/drm/xe/xe_device_types.h     |  12 ++
 drivers/gpu/drm/xe/xe_exec_queue.c       |  49 ++++----
 drivers/gpu/drm/xe/xe_exec_queue_types.h |   6 +-
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c    |  17 +++
 drivers/gpu/drm/xe/xe_pci.c              |   4 +-
 drivers/gpu/drm/xe/xe_pt.c               |  44 +++----
 drivers/gpu/drm/xe/xe_svm.c              |   2 +-
 drivers/gpu/drm/xe/xe_tlb_inval.c        | 151 +++++++++++++++--------
 drivers/gpu/drm/xe/xe_tlb_inval.h        |   7 ++
 drivers/gpu/drm/xe/xe_tlb_inval_types.h  |  16 ++-
 drivers/gpu/drm/xe/xe_vm.c               |  44 +++++--
 drivers/gpu/drm/xe/xe_vm.h               |   7 ++
 drivers/gpu/drm/xe/xe_vm_madvise.c       |   2 +-
 drivers/gpu/drm/xe/xe_vm_types.h         |   5 +
 15 files changed, 250 insertions(+), 120 deletions(-)


base-commit: 0147b8c90a9488056aa54a6db9f693bb82012cac
-- 
2.43.0

