Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00611606A336
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4WOXdkb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA9451128C7;
	Wed, 16 Dec 2026 13:34:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1BC510E968
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428076; x=1828964076;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=B6fyAT2J0WHd+2jFrGnx3TSljm3s0tLPFB96k80gHgI=;
 b=b4WOXdkbHbiX9mBuQ/1I2HSv5H2+l0gE70bXJ2ryJJ6Eig0LFBmkk0QJ
 0JdiDLjlRYP6hsboaY5n0OziHRz9O4ZwENOvvMeojJ5+dInqY/IQP7IkK
 kJEZ88n2dl4tjypfo5zVzvEB/MFQ2K5Plgn0K/QlrZvrIVQAQRh9dA2jS
 Zf/gX0Np5P6SGsQf0gEKXSR/Vtul7Zzp514q0ksgGdVwi04ieghrRKc5U
 AUKQRZWFFz3ByeQrPkwD5b245Gam7PhILd01PTZNjLHOpSQW35YcIVgsQ
 0pHVe61Yg/LHz1xMxtDalbwGSE3WRGinqez4tYXJSloRCnko/f/miM862 w==;
X-CSE-ConnectionGUID: SBK0cZ+sTEiTvD+5VMEo4A==
X-CSE-MsgGUID: +PfWTaivQVqgW++KAmtBWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418722"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418722"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:35 -0800
X-CSE-ConnectionGUID: IMJ8nyNzRtGWtiVtcLyC3A==
X-CSE-MsgGUID: nqwu96aWTZ+NGd5O90Mc8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069223"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:33 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 00/15] Enable GuC log and debug error state capture for VF
Date: Wed, 16 Dec 2026 19:04:27 +0530
Message-ID: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
typically triggered by specific error events. GuC log need to be enabled
using sysfs hooks and error state capture is enabled by default in the
auto provisioning mode and can be enabled using sysfs in the custom
provision mode. The sysfs hooks are
echo <0/1> | sudo tee
/sys/class/drm/<card>/device/sriov_admin/<vf>/profile/vf_debug_log
echo <0/1> | sudo tee
/sys/class/drm/<card>/device/sriov_admin/<vf>/profile/error_capture

The GuC version is still unknown where this support will be available but,
for now it is assumed the Guc version 70.85.0 supports it which is not
correct. The version will be updated once the correct GuC version supporting
this feature is known.

This series is sent for early review comments and for pre-merge results.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Satyanarayana K V P (15):
  drm/xe/pf: Allow VF access to GuC timestamp registers
  drm/xe/vf: Enable VF debug logging only on supported GUC versions
  drm/xe/guc: Add GuC actions and KLV definitions for VF debug logs
  drm/xe/pf: Helper to get the VF debug log support
  drm/xe/pf: Add sysfs controls for VF GuC log access
  drm/xe/pf: Handle VF GuC debug log feature during save/restore
  drm/xe/vf: Query and register VF GuC log buffer
  drm/xe/guc: Request GuC log snapshots from VFs
  drm/xe/pf: Add sysfs controls for VF debug error capture
  drm/xe/pf: Handle VF debug error state capture during save/restore
  drm/xe/guc: Register VF-accessible registers for error capture
  drm/xe/vf: Query and register debug state capture buffer
  drm/xe/guc: Handle GuC debug state capture notification for VF
  drm/xe/guc: Allow VF to process error state from captured list
  drm/xe/pf: Enable GuC error state capture for auto-provisioned VFs

 .../ABI/testing/sysfs-driver-intel-xe-sriov   |  51 ++++
 .../gpu/drm/xe/abi/guc_actions_sriov_abi.h    | 128 +++++++++
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h         |  59 +++++
 drivers/gpu/drm/xe/abi/guc_log_abi.h          |  97 ++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 149 ++++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   7 +
 .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h   |   6 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |   2 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c           |  90 +++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h           |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h     |  17 ++
 drivers/gpu/drm/xe/xe_guc.c                   |   8 +
 drivers/gpu/drm/xe/xe_guc_capture.c           | 190 +++++++++++++-
 drivers/gpu/drm/xe/xe_guc_capture.h           |   2 +
 drivers/gpu/drm/xe/xe_guc_ct.c                |   4 +
 drivers/gpu/drm/xe/xe_guc_debugfs.c           |   5 +-
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |   8 +
 drivers/gpu/drm/xe/xe_guc_log.c               | 245 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_log.h               |   7 +-
 drivers/gpu/drm/xe/xe_guc_log_types.h         |   6 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 205 +++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  10 +
 drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        |  12 +
 drivers/gpu/drm/xe/xe_uc.c                    |  10 +-
 25 files changed, 1307 insertions(+), 25 deletions(-)

-- 
2.53.0

