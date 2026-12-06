Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78062606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jI7YbLo8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3762810E636;
	Sun,  6 Dec 2026 10:27:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5A8B10E242
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796552819; x=1828088819;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=9Hxnx1a0VDxEVE+lqYmwBFDeYcS+sMV8FMYoMp4F+uQ=;
 b=jI7YbLo81Ui7zCIIEn5Hgl9COgxB15O6rrQEs0XOMCYtUfsDMW2TTbpA
 GSwr/41V6lOyFft/PKS08w3WQkG1lzVB8Ueurq5MSF7IapX8sGlaTdUVy
 ZCRpNhHGRcDuOeR99qIrOaeyMz62YS10DfvovQ5sv2zSmjsnyY9i24HPZ
 kU4fnZ0dS5k7mAGXolfKXftOVud1EDpVSVxSPp67KGyn4YqqjZ54fv6q7
 9vzJbyeqGb0g5CAZkZ/rpQqLZWeUdyoMEKebzfzv8LPxOxUWWPC5mv+YI
 j/K1VaVgUFbCPBfL8mVC4KJSHOO2m7YwPlkBYonP87hC7zjnY55q4vlLI w==;
X-CSE-ConnectionGUID: fLB8A9adSBqsprxJN/thTg==
X-CSE-MsgGUID: nMRtgpn7RW+GnHBgfUyMYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5483112"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5483112"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:26:59 -0800
X-CSE-ConnectionGUID: XbPQx61GSPG1FKi6EyjWZg==
X-CSE-MsgGUID: 8RLckdr4RFum73oV6Vo4bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14665593"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:26:58 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 lukasz.laguna@intel.com, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [RFC 0/6] drm/xe: Report and retire bad VRAM pages in VF LMEM
Date: Sun,  6 Dec 2026 15:56:46 +0530
Message-ID: <20261206102648.274371-8-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series extends Xe's RAS bad-page handling to SR-IOV VFs.

Today, when the PF discovers a bad VRAM page it purges the owning BO
and reserves the page in its own VRAM manager so it's never allocated
again. That flow assumes the page belongs to PF-managed memory. It
does not, however, when the page falls inside an LMEM range that has
already been provisioned to a VF: that range is no longer under the
PF's VRAM manager, and only the VF itself can retire the page from its
own allocator. Today the PF has no way to even tell the VF such a page
exists, so the VF keeps using it until its next probe, reset or FLR.

This series adds a small GuC Relay VF/PF ABI extension (bumped to
1.1, backward compatible with 1.0 VFs) so the PF can:

 - let a VF query the list of bad pages in its own LMEM at init time
   (VF2PF_QUERY_BAD_PAGES), paginated via START/LIMIT so arbitrarily
   large lists can be retrieved across multiple requests;

 - push newly discovered bad pages to an already-running VF as soon
   as they're found, instead of waiting for the VF's next init
   (PF2VF_OFFLINE_PAGE);

 - let the VF report back the final retirement status of a page for
   PF-side RAS telemetry (VF2PF_PAGE_OFFLINE_DONE). The VF is not
   trusted, so this status is only ever used for telemetry - the PF
   never makes policy decisions based on what a VF reports.

Patch breakdown:

 1/6 - abi: define the VF2PF_QUERY_BAD_PAGES relay message
 2/6 - abi: bump GuC Relay VF/PF ABI to 1.1 to gate the new actions
 3/6 - abi: define PF2VF_OFFLINE_PAGE and VF2PF_PAGE_OFFLINE_DONE
 4/6 - pf: detect bad pages that fall in VF LMEM during the existing
       reservation path and record {VF, VF-relative PFN} instead of
       purging/reserving in the PF's own VRAM manager; a repeated
       report of the same page is surfaced as -EEXIST so the existing
       RAS flow still promotes it to a permanent firmware offline
 5/6 - pf: answer VF2PF_QUERY_BAD_PAGES with the recorded pages
 6/6 - pf: push newly recorded pages to running VFs via
       PF2VF_OFFLINE_PAGE from a worker (outside the RAS path), and
       handle the VF's VF2PF_PAGE_OFFLINE_DONE / pending-page replies

Tejas Upadhyay (3):
  drm/xe/abi: Add PF2VF_OFFLINE_PAGE and VF2PF_PAGE_OFFLINE_DONE relay
    actions
  drm/xe/pf: Track bad pages in VF LMEM
  drm/xe/pf: Notify VFs about new bad pages in their LMEM

Lukasz Laguna (3):
  drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action definitions
  drm/xe/abi: Bump GuC Relay VF/PF ABI version to 1.1
  drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action

 drivers/gpu/drm/xe/Makefile                       |   1 +
 drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h     | 195 +++++++++++++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c                |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c      | 398 +++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h      |  39 ++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h|  49 +++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c         |  23 +++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h         |   2 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c        |  89 +++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h        |   9 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h          |   3 +
 drivers/gpu/drm/xe/xe_guc_relay.c                  |   2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c               |  15 ++
 13 files changed, 832 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h

-- 
2.52.0
