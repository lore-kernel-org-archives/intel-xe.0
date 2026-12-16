Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E754D606A329
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhDHU5c/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3638010EEF0;
	Wed, 16 Dec 2026 21:46:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F080C10E9F8
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797457597; x=1828993597;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=VGo1KIsjnOn7NxEeOcE8UtD+L/gS/lsc5AOlLEnXWl0=;
 b=EhDHU5c/aDWBq05t0uYviONamspdo87YsYAnMBuiUlRDBfK3iK+Kgamq
 KUB94jiKjZannRV3qnGB73dTcqzyqGHf8Esuk+oqBQUS3FRx5l8hX9UCk
 F0r6gnCKwf3ZLzDxb/BhaTtN6ELP+o0X4z9nzeGAyvEoS9s8EC7ZVMNl4
 Yw2Earx/uoAIuJiwrGclOj8ZvlND0K/DJ1q4gE3dqsfhDVMp2LuZgvHXe
 G+sgSljhYV9vStpyp89pEtsw9gMT1Ix+VhBCNIs06A5I1DZe0lLPS3/PC
 F092H6hoa7ENTJrFG42XtOOXsV5hxq26a0pcaFoV6IuCqBg1FbC5k+YWY Q==;
X-CSE-ConnectionGUID: vl687DsGTByxIR6r0z9DTg==
X-CSE-MsgGUID: La0OEadtS+iXXqc0EoQzTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6489142"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6489142"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:36 -0800
X-CSE-ConnectionGUID: 1asWIS1hRGCbSl7oS3KY9A==
X-CSE-MsgGUID: zAk/IxerQLihH1m5EqYRpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17343827"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.146])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:36 -0800
From: Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH 0/6] Sticky TT + related bits
Date: Wed, 16 Dec 2026 21:44:13 +0000
Message-Id: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3ZSiXN2SzAJdS1NLYzPjVMvU5EQLJaDqgqLUtMwKsEnRsbW1AF0
 ifThZAAAA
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Matthew Auld (6):
      drm/xe/bo: check placement before early return in xe_bo_migrate()
      drm/xe/dma-buf: keep non-p2p imported buffers in system memory
      drm/xe/vm: make PREFETCH to TT sticky
      drm/xe/dma-buf: propagate xe_bo_pin_external() errors
      drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers
      drm/xe/vm: fix off-by-one in prefetch region assert

 drivers/gpu/drm/xe/xe_bo.c       | 90 ++++++++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_bo.h       |  3 ++
 drivers/gpu/drm/xe/xe_bo_types.h |  7 ++++
 drivers/gpu/drm/xe/xe_dma_buf.c  | 40 +++++++++++-------
 drivers/gpu/drm/xe/xe_vm.c       |  7 +++-
 5 files changed, 128 insertions(+), 19 deletions(-)
---
base-commit: 94cb7c3fb20081cd23dd84c570b5a245911e1ea5
change-id: 20261216-drm-tip-959363e9eca8

