Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB38606A32F
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vldd7KKc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2236F112FDD;
	Fri,  4 Dec 2026 14:47:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFA22112FDD
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395641; x=1827931641;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=SaONh88ONCpMyuQ1aHxYWUu3IwMvPkysGqUcE8zAKrk=;
 b=Vldd7KKcg9ZvX7k8sy+J23QT6jOTW9yFb1wbaRDQXfvCddeEPO8jcWrf
 cXVOugZuxYvLyj1MncxvSM1fyXtqTm0CVlNHjAgurKAYuAgVCfMu4egr1
 lvC2rsujaXa7QGJKbJFpHRXPEf0847g2f5aG8VrAjXm/itv3y4EVxKRQ/
 t7jw5Bhvb13fK38DWl2t57FkFh+RYxu5hOioOwlglCbNH696Xjm6KKHbr
 3jViunrMaaekhxe1dmBm+iHOdASYZ3CtXgS1xt8dcOouJYJk5iqvUk2bk
 2ZJAXoGs8RF2KewbX3IDJGWb78lGhEpZKbMCa6VIV+5NeMESYvGQAbIVc g==;
X-CSE-ConnectionGUID: 5dktuc0RQuSBaxPZTrqjDQ==
X-CSE-MsgGUID: o5dAFb9yQTWNc4QNN3gu6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235269"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235269"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:21 -0800
X-CSE-ConnectionGUID: 2DjE/4ZJRBqg/VtftUPH2Q==
X-CSE-MsgGUID: Q+3dZfrFTZCoUeKTLm+ThQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095715"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:20 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [RFC 00/11] Enable GuC log and debug error state capture for VF
Date: Fri,  4 Dec 2026 20:17:13 +0530
Message-ID: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We do not have any infrastructure to debug critical isues from VF. This
series adds support to capture guc log and debug error state capture from
VF.

VF KMD queries sizes of BOs required for GuC log and debug state capture
and allocates them accordingly. Then it registers these BOs with the GuC
so that the GuC can write log and debug state information into them.

GuC log can be queried by user on demand, but debug state capture is
typically triggered by specific error events.

The GuC version is still unknown where this support will be available but,
for now it is assumed the Guc version 70.84.0 supports it which is not
correct. The version will be updated once the correct GuC version supporting
this feature is known.

This series is sent for early review comments and for pre-merge results.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Satyanarayana K V P (11):
  drm/xe/pf: Allow VF access to GuC timestamp registers
  drm/xe/vf: Enable VF debug logging only on supported GUC versions
  drm/xe/guc: Add KLV definitions for GuC log and debug state capture
  drm/xe/pf: Enable VF debug logging only on supported GUC versions
  drm/xe/pf: Enable VF Guc log and debug state capture
  drm/xe/vf: Query and allocate VF GuC log and debug capture buffers
  drm/xe/vf: Register VF GuC log and debug state capture buffers
  drm/xe/vf: Initialize GuC logging buffers during GuC setup
  drm/xe/guc: Register VF-accessible registers for error capture
  drm/xe/guc: Handle GuC debug state capture notifications for VF
  drm/xe/guc: Process VF GuC error state captures

 drivers/gpu/drm/xe/abi/guc_actions_abi.h    |   4 +
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h       |  56 +++++-
 drivers/gpu/drm/xe/abi/guc_log_abi.h        |  97 ++++++++-
 drivers/gpu/drm/xe/xe_devcoredump.c         |   4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c         |  15 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c  |  30 +++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h  |   4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h |  15 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c |   2 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h   |  11 ++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c         |  72 +++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h         |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h   |  12 ++
 drivers/gpu/drm/xe/xe_guc.c                 |  72 ++++++-
 drivers/gpu/drm/xe/xe_guc_ads.c             |  71 ++++++-
 drivers/gpu/drm/xe/xe_guc_ads.h             |   2 +
 drivers/gpu/drm/xe/xe_guc_capture.c         | 162 ++++++++++++++--
 drivers/gpu/drm/xe/xe_guc_capture.h         |   1 +
 drivers/gpu/drm/xe/xe_guc_ct.c              |   7 +
 drivers/gpu/drm/xe/xe_guc_debugfs.c         |  35 ++++
 drivers/gpu/drm/xe/xe_guc_log.c             | 205 +++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_log.h             |   6 +
 drivers/gpu/drm/xe/xe_guc_log_types.h       |   6 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c  |  22 +++
 drivers/gpu/drm/xe/xe_sriov_vf.c            |  31 +++
 drivers/gpu/drm/xe/xe_sriov_vf.h            |   2 +
 drivers/gpu/drm/xe/xe_sriov_vf_types.h      |   9 +
 drivers/gpu/drm/xe/xe_uc.c                  |  10 +
 28 files changed, 939 insertions(+), 31 deletions(-)

-- 
2.53.0

