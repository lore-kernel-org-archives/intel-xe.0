Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F904606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PO450KMz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 272F61131EC;
	Thu, 17 Dec 2026 15:50:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E72A81131D3
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797522631; x=1829058631;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=Q4Rbb9wbT8kIPnNW335g1LpzWMdQRig6r7oD34jiQmQ=;
 b=PO450KMzfU8EVU09u2VDwibqATeCiPrp61on89XXK+iVXH6MugOTW67u
 SEmUe6ixY9FqxSJTmjlqWP68gaGeZIwVwH/yTJJDvHdabbbr5DwbWiTQB
 Pnh/HGVeAF4LYxK/UVSUs0qcpaxdzzo+pkxicWJziG4NPWh2jYcHr3NaH
 Ei6s5ZUIo28kzBOW13LOpupOJ5+4MIeh+GvFarwj7n05N0typ7jexJqf3
 0MqWDl5Pv1P60mpknj7Q3jpbdQ78ymsqppjUeDuYg3dgjBMmx0DcxIW63
 XrKh5324tbhwqTJSGF9ONgIiR8XQsxG+7GogiWqnZN8kXQJ8s474ZxP8Z g==;
X-CSE-ConnectionGUID: OAdPcWOXSAeSANsh82elYA==
X-CSE-MsgGUID: L0zwQNS3Raipen+Z0LkvzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6525827"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6525827"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:30 -0800
X-CSE-ConnectionGUID: DoSJG3XdT82ikr9GIzIuzg==
X-CSE-MsgGUID: jCBedEHRT+qO1h/H/ECyFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17591686"
Received: from zzombora-mobl1 (HELO [192.168.0.182]) ([10.245.244.46])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:30 -0800
From: Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH v3 0/6] Sticky TT + related bits
Date: Thu, 17 Dec 2026 15:49:31 +0000
Message-Id: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMyw6CMBBFf4XM2pp2CgVc+R/GRdOOMok80pJGQ
 /h3CxtJXJ6be84CkQJThEuxQKDEkcchgz4V4Do7PEmwzwwo0ShURvjQi5kn0VatNppacraB/J4
 CPfi9l273zB3HeQyfPZzUtv43khJSSFc1sjS1VcpfeZjpdXZjD1sj4dGrfx5mr7TaSHTa+AaP3
 rquX18eGInWAAAA
X-Change-ID: 20261216-drm-tip-959363e9eca8
To: intel-xe@lists.freedesktop.org
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Matthew Auld <matthew.auld@intel.com>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split out the first two patches from:
https://patchwork.freedesktop.org/series/175133/

Needed to rework the first patch, plus did add some more, due to flagged
issues.

---
Changes in v3:
- When an exernal unpin becomes unpinned, and we can move to VRAM, mark
  it for eviction, so it can be re-validated.
- Link to v2: https://lore.kernel.org/r/20261217-drm-tip-v2-0-4a3602c36d82@intel.com

Changes in v2:
- Convert sticky_tt to a u8 bitmask (XE_BO_STICKY_TT_DMABUF /
  XE_BO_STICKY_TT_PREFETCH) so dma-buf detach cannot clear userspace TT
  prefetch stickiness.
- Mark non-fault-mode drm_gpuvm_bo entries evicted in
  xe_bo_reset_sticky_placement() and on the last unpin in
  xe_bo_unpin_external() when all sticky bits are cleared and a
  VRAM-capable BO is still in XE_PL_TT, so subsequent submissions move
  it back to VRAM.
- Unwind newly set XE_BO_STICKY_TT_PREFETCH bits on VM_BIND failure or
  contention/OOM retry while the BO locks are still held.
- Link to v1: https://lore.kernel.org/r/20261216-drm-tip-v1-0-0c580467a11d@intel.com

---
Matthew Auld (6):
      drm/xe/bo: check placement before early return in xe_bo_migrate()
      drm/xe/dma-buf: keep non-p2p imported buffers in system memory
      drm/xe/vm: make PREFETCH to TT sticky
      drm/xe/dma-buf: propagate xe_bo_pin_external() errors
      drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers
      drm/xe/vm: fix off-by-one in prefetch region assert

 drivers/gpu/drm/xe/xe_bo.c       | 119 ++++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_bo.h       |   7 +++
 drivers/gpu/drm/xe/xe_bo_types.h |   7 +++
 drivers/gpu/drm/xe/xe_dma_buf.c  |  42 +++++++++-----
 drivers/gpu/drm/xe/xe_vm.c       |  45 +++++++++++++--
 drivers/gpu/drm/xe/xe_vm_types.h |   2 +
 6 files changed, 200 insertions(+), 22 deletions(-)
---
base-commit: 8edd09dce60210eccc19c11e1842f281183027a3
change-id: 20261216-drm-tip-959363e9eca8

