Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72830606A690
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 13:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iY9UBYQt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38E7610E54E;
	Thu, 17 Dec 2026 13:35:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FA9810E54E
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 13:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797514535; x=1829050535;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=pXcewBMFcdtMm3BrwvrCMciaFM9rTorFosO1mC8i6ok=;
 b=iY9UBYQtFEvYkwOS4aev6AygyCGqZP5YfRcvH+ng5piazGQZsfShgtH3
 7DTov9osU7W7O8cAHHHba8/WKgSUJLbJhXoRJt3WpcgHIGSinGCK08NMY
 +TUmZvG3+mVn+jgIbqvlrFa2KPdP0Ukf6RpDSn8oCD+hqHXExlEoxGxqa
 nEOdVJEcAD31etFojf5JzJx8ru1nBhO5kmJhHYkuz2lXMKhkwWmoz53od
 cyg+yo4/wMIcFtipLap9V6tNq/p9eJnWRaUXWEUKvlyLTjVrYonMLQ98i
 feGhWhpXal4XwcZgcdpfZuAtJffDTmCW1tfgaeXefB4+mJkseNe5rHpff g==;
X-CSE-ConnectionGUID: WJlXgOHYRzyRfWs04yMD3A==
X-CSE-MsgGUID: 5addj8aARyqvvDPOERhWaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="170295"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="170295"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:35:34 -0800
X-CSE-ConnectionGUID: u8K4VTz3R7y2upq5ZmNRMw==
X-CSE-MsgGUID: Om5Ma83RSPmoxPoHED4QXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19330271"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:35:33 -0800
From: Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH v2 0/6] Sticky TT + related bits
Date: Thu, 17 Dec 2026 13:34:56 +0000
Message-Id: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XMQQ7CIBCF4as0sxYD1GLpynuYLgiMdhILDRCia
 bi72K3L/+Xl2yFhJEwwdTtELJQo+Bby1IFdjH8iI9caJJdKSKGYiyvLtDE96F71qNGaEdp7i/i
 g9yHd59YLpRzi54CL+K3/RhGMM26HkV/U1QjhbuQzvs42rDDXWr9WiDoqngAAAA==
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
Changes in v2:
- Convert sticky_tt to a u8 bitmask (XE_BO_STICKY_TT_DMABUF /
  XE_BO_STICKY_TT_PREFETCH) so dma-buf detach cannot clear userspace TT
  prefetch stickiness.
- Mark non-fault-mode drm_gpuvm_bo entries evicted in
  xe_bo_reset_sticky_placement() when all sticky bits are cleared while
  the BO is still unpinned in XE_PL_TT, so subsequent submissions move it
  back to VRAM.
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

 drivers/gpu/drm/xe/xe_bo.c       | 109 +++++++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_bo.h       |   7 +++
 drivers/gpu/drm/xe/xe_bo_types.h |   7 +++
 drivers/gpu/drm/xe/xe_dma_buf.c  |  42 ++++++++++-----
 drivers/gpu/drm/xe/xe_vm.c       |  45 ++++++++++++++--
 drivers/gpu/drm/xe/xe_vm_types.h |   2 +
 6 files changed, 190 insertions(+), 22 deletions(-)
---
base-commit: 1f52f7d3c6920cad554e834827b5d66aece98244
change-id: 20261216-drm-tip-959363e9eca8

