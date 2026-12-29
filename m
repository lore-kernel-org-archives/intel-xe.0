Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0365606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLwF6MBt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A570D10EBE4;
	Tue, 29 Dec 2026 11:28:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1091810EBE4
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543679; x=1830079679;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2bTrVhzR/8l8rnPZC7tHgigr5+svV70NIp/7yYQweQs=;
 b=SLwF6MBtCTATLDBZ/2JdM6LxwrYEQh+43HaTdQbwFLiXu8mxhNU9qgbB
 QzesgZ8HbGN/pqyacbHKPbLH5gQXYOgrLA0O5cZmE0LnYj0dAbYmCRaiD
 CBpKO1RC80Szm9IfoBp2tdfpmaM3S6cEdWchekt17O0h308GoiuHc7jG6
 YkRxd6a6C2IWUkjSd0ESxC5i6gvO+TqxO1q6Fu2TqMIn5kj2gDZYdCL93
 gOigUaoGDI3z3t4jLKL5sdyMSI34jCfvTq0AUcY6yCMn9ozOC/oUy9FzX
 zRCiZTL+Utd9eVNymjhrDeNGTQwX67aUSpGn3h2gS5Ntj4/bBOiluAFrs Q==;
X-CSE-ConnectionGUID: VHZQXViJTNq8LCqf3vA0ZQ==
X-CSE-MsgGUID: OyCx2HjsRuS/AKHe3mVaiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476576"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476576"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:27:59 -0800
X-CSE-ConnectionGUID: sbcfwHVdRN+r83Ou0ZZ3dQ==
X-CSE-MsgGUID: jFc3lLDWShCxNM7U4PGf4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392405"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:27:55 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC v3 00/11] Enable GuC log and debug error state capture for VF
Date: Tue, 29 Dec 2026 16:57:46 +0530
Message-ID: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
correct. The version will be updated once the correct GuC version
supporting this feature is known.

This series is sent for early review comments and for pre-merge results.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Satyanarayana K V P (11):
  drm/xe/guc: Skip GuC timestamp reads on VFs for unsupported GFX
    families
  drm/xe/guc: Add GuC actions and KLV definitions for VF debug logs
  drm/xe/pf: Add sysfs controls for VF GuC log access
  drm/xe/vf: Query and register VF GuC log buffer
  drm/xe/guc: Request GuC log snapshots from VFs
  drm/xe/pf: Add sysfs controls for VF debug error
  drm/xe/guc: Register VF-accessible registers for error capture
  drm/xe/vf: Query and register debug state capture buffer
  drm/xe/guc: Handle debug state capture notifications for VFs
  drm/xe/guc: Allow VF to process error state from captured list
  drm/xe/pf: Enable GuC error state capture for auto-provisioned VFs

 .../ABI/testing/sysfs-driver-intel-xe-sriov   |  63 ++++
 .../gpu/drm/xe/abi/guc_actions_sriov_abi.h    | 134 ++++++++
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h         |  54 ++++
 drivers/gpu/drm/xe/abi/guc_log_abi.h          |  97 +++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 159 ++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   7 +
 .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h   |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c           | 129 ++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h           |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h     |  15 +
 drivers/gpu/drm/xe/xe_guc.c                   |  29 +-
 drivers/gpu/drm/xe/xe_guc_capture.c           | 306 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_capture.h           |   2 +
 drivers/gpu/drm/xe/xe_guc_ct.c                |   4 +
 drivers/gpu/drm/xe/xe_guc_debugfs.c           |   5 +-
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |   8 +
 drivers/gpu/drm/xe/xe_guc_log.c               | 277 +++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_log.h               |   8 +-
 drivers/gpu/drm/xe/xe_guc_log_types.h         |   6 +
 drivers/gpu/drm/xe/xe_hw_engine.c             |   8 +-
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 215 ++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  10 +
 drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        |  44 +++
 drivers/gpu/drm/xe/xe_uc.c                    |   8 +-
 25 files changed, 1573 insertions(+), 36 deletions(-)

-- 
2.53.0

