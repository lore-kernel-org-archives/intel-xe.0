Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AFF606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jb5slLdC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAC2310E1DC;
	Mon, 30 Nov 2026 15:03:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D751D10E1DC
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 15:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796051014; x=1827587014;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=1qn0or41T79t0pIo+o//mzouGKI/kj+OHBCHVHK/pFA=;
 b=Jb5slLdCeiDmY0RqzfQ6LikVeKJnMSO/X5qYL+bQ5cnTZ/CcxoRnvRFR
 I/hBD1GkUFv3MxDGbM79ZTwxD+EzQy6YK+wsaxJqv01vVY1zQW0hLaxRX
 FevDhq5ZAAA5Nnq85OA4nPiZm46Hb5oD0rATp6W6ZrJL7+/AUPMsTfYv+
 9+b7/Lpn9KS+6ta9JQpV8HO3n0ROAl0Dvr1dzeEY9/wO9tbVv2KuXMmjL
 FUpVEvFeKc9hN5i4zrZNnoBRbUHaYh796jfEWpsY9lrg1xt3wzcqzb/wd
 Zuu9ujdxXE6b9Z8rEx9g7PMQ2pzg5tEg3YwXD4etyLG+m5Jp8hiN1iqTw A==;
X-CSE-ConnectionGUID: JMsnsRh0S5Wol4oRi43iSg==
X-CSE-MsgGUID: /fiCdRzBRGqEJ+KFcSEreg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4765909"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4765909"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:33 -0800
X-CSE-ConnectionGUID: IWa5RkfNSdWKKm0eL73t3A==
X-CSE-MsgGUID: bIv/CWgfTO+sneY1hAZCWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12827840"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:32 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, satyanarayana.k.v.p@intel.com,
 tomasz.lis@intel.com, raag.jadav@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 0/5] drm/xe/pf: Support PCIe FLR when VFs are enabled
Date: Mon, 30 Nov 2026 16:03:10 +0100
Message-ID: <20261130150315.1954064-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable PCIe FLR handling on the PF when VFs are enabled.

After PF FLR, the VF-related state set up by the PF is lost, including
VF GGTT ownership and LMTT. This also applies to VFs that are
provisioned but not enabled.

The PF recovers this state from the existing VF provisioning during
device re-initialization, before the GTs resume. The VF configurations
are then pushed to GuC by the PF restart workers, and the FLR completes
once they finish. A failure to recover VF state only affects the VFs
and doesn't fail the PF FLR.

There are two limitations on the PCI core side:

- .reset_prepare() and .reset_done() are currently not automatically
  triggered on VFs when the PF is reset, so after PF FLR each VF needs
  a VF FLR to recover.

- On PF FLR, the PCI core doesn't preserve the config space of enabled
  VFs. This is handled on the xe side by "drm/xe/pf: Preserve VF PCI
  config space across PF FLR".

Both should be handled by the PCI core and are addressed in series [1].
As it's a broader PCI core change that may take some time to land, keep
the VF config space preservation on the xe side and drop it once [1]
is merged. This is also how other PCI drivers (e.g. i40e) currently
handle it.

[1] https://lore.kernel.org/linux-pci/20261027160446.858300-1-lukasz.laguna@intel.com/

Lukasz Laguna (5):
  drm/xe/pf: Add helper to rewrite VF LMTT page table tree
  drm/xe/pf: Extract VF LMTT pages population into helper
  drm/xe/pf: Recover VF state after PF FLR
  drm/xe/pf: Preserve VF PCI config space across PF FLR
  drm/xe/pf: Support PCIe FLR when VFs are enabled

 drivers/gpu/drm/xe/xe_device.c             |   8 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 128 ++++++++++++++++++---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h |   1 +
 drivers/gpu/drm/xe/xe_lmtt.c               |  60 ++++++++++
 drivers/gpu/drm/xe/xe_lmtt.h               |   1 +
 drivers/gpu/drm/xe/xe_pci_error.c          |   4 +-
 drivers/gpu/drm/xe/xe_pci_sriov.c          |  38 ++++++
 drivers/gpu/drm/xe/xe_pci_sriov.h          |  10 ++
 drivers/gpu/drm/xe/xe_sriov.c              |  17 +++
 drivers/gpu/drm/xe/xe_sriov.h              |   1 +
 drivers/gpu/drm/xe/xe_sriov_pf.c           |  52 +++++++--
 drivers/gpu/drm/xe/xe_sriov_pf.h           |   4 +
 12 files changed, 298 insertions(+), 26 deletions(-)

-- 
2.43.0

