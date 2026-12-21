Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D91606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fOveyJ2R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09ACF10E4A7;
	Mon, 21 Dec 2026 15:51:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF75710E991
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797868279; x=1829404279;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=ZRADgwviz6CAgu/YgAKHKDb+vIOVYqBC4LWfvl6L0+4=;
 b=fOveyJ2RDRfUrNb5SBpClrzmxO9+QEYmLl0Mf6poJvwlCpufMuJ11m1K
 9wTZ/dzJPJedimeuX6XEizF8BFOHacDTifogfDCs3EdntoyA+FJAZkT0t
 kvUKdiNN937NhDWff12r+hTER7dZzV2GkVMwdb22ah7mf1bhLHJEU9Rqc
 cirC4v/45XsnullV/CoLB4PbzJvK8AAomAzwL3boWN1D+DVZ9ebEo9oOE
 r3Q7NFMxYwOkPnobj28WdxaBNK9YsyQHnyn4OnTT9VBn8wVNSzOuP2pUQ
 4UvWCoaSVAPkoCUtuu0qB9ZpttHMzp1cORlJcphOqED3YnFXfCzbkpZYk Q==;
X-CSE-ConnectionGUID: dLJqaA4fTCa/oJJjaH4ntw==
X-CSE-MsgGUID: UVDMxGZdSTKBGCgpDMTv7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6933862"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933862"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:19 -0800
X-CSE-ConnectionGUID: +CeSCmOzTieYJ8e4TCdLpA==
X-CSE-MsgGUID: WYEmowz4RZyr+hpGOwEcIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18844826"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:18 -0800
From: Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH 0/6] NUMA userptr fault-mode + fault fixes
Date: Mon, 21 Dec 2026 15:49:27 +0000
Message-Id: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avErBtQ+yG6SrSQZqqBstCMQLp70
 vItvpcgsBcO0BcJPN8S5HA5dFnAtFq3MArlBqNMq43u0MXdYszqvDzONm4X7gcxNkpVHVHVUK0
 h69PzLM9/Hsb3/QCJd9E6aQAAAA==
X-Change-ID: 20261218-numa-userptr-fault-mode-50038dd35d41
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org, Matthew Auld <matthew.auld@intel.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

First two patches:

1. Ensure we queue the fault handler related stuff with
queue_work_node(), like how we do for the rebind worker. That way NUMA
migrations are hopefully not triggered if the fault worker is run from
the same NUMA node as the device.

2. Improve the existing -EAGAIN hmm fault handling in the fault handler,
such that we now backoff and drop the locks when doing a retry, like how
we do in other paths when triggering this.

The remaining patches/fixes were flagged during review.

---
Matthew Auld (6):
      drm/xe/pagefault: drop vm->lock across -EAGAIN retries
      drm/xe: run pagefault and prefetch workers on device NUMA node
      drm/xe/pagefault: mask access_type for read-only VMA check
      drm/xe/pagefault: invalidate local cache on failed prefetch faults
      drm/xe/pagefault: free unchained slot after requeuing
      drm/xe/pagefault: track tile in local pagefault cache

 drivers/gpu/drm/xe/xe_pagefault.c | 136 +++++++++++++++++++++-----------------
 drivers/gpu/drm/xe/xe_vm.c        |   3 +-
 2 files changed, 78 insertions(+), 61 deletions(-)
---
base-commit: a61d928afb0fc86f3a2de18ce44de1f24fedc17b
change-id: 20261218-numa-userptr-fault-mode-50038dd35d41

