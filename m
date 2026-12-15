Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBED606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 19:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cwDwOl5l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D98CB112260;
	Tue, 15 Dec 2026 19:59:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4536210E023
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 19:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797364738; x=1828900738;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=b42n2WcDzxy45T0/RZL9wPkyLCGu2XNPmPPpreXp4mU=;
 b=cwDwOl5l97R11is3CnF3v5uq1Y9h8YF24tPLGZDD9JxmJ/qtcXtxU1bv
 0fSi8wy5uLPqwp+u+SY5oq+yIH7qcx6KyLdpYGN/oe9JAn3rxQZrqbfCg
 clZMtYQroTc1A1ZENz8zFzQS3kOPVzkG9vIBKJDrCwAynah94r3peM3gV
 6ZnJtUWslIS72UNaQ6f5RSdRGE7m7HRdj4YFGb5z7XC+mDxRlm5JTvCT7
 2RzrIclCu6wFbo2PFIGtRtDaYAgLRDaV7MjguMktJDGMyl/CE+fnn7/7f
 6DrHuKLz9PitRxNz0N9SYAHxMmheTiJhqZKy2TqAt0WB/hHqMJxG1aE07 w==;
X-CSE-ConnectionGUID: 7JvyOUcwTrat12eEMx8GeQ==
X-CSE-MsgGUID: 8F4MpRM6S2+USJrc9KmTBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6457651"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6457651"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:58:58 -0800
X-CSE-ConnectionGUID: Xz6x4utPS5SDt1LB8iQ4Vg==
X-CSE-MsgGUID: 29GSrSLzSby08qOZkcVw1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="16954249"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:58:58 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, thomas.hellstrom@linux.intel.com,
 rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com,
 fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com,
 matthew.d.roper@intel.com, Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 0/2] Work around 52-bit limitation in CRI media
Date: Tue, 15 Dec 2026 19:58:55 +0000
Message-ID: <20261215195855.43321-4-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Individual commits have the detail of the workaround. Essentially
we are now disabling media by default to give a more consistent
user experience for CRI given that media can only be used in
specific configurations. To enable, there is certain criteria
that must be met, but essentially this means host addresses above
46 bits must be translated down to within 46 bits before being
sent into the media IP. If the KMD cannot guarantee this, media
is disabled.

I had submitted a version of this series already which had
some extra preliminiary patches (which have now been merged)
and some patches I was using for debug. For some reason patchworks
isn't working for me. This series just takes the most critical
patches for the workaround. The for-debug patches from that
other series I'll submit and review separately.

I tested this on a Xeon based CRI that was seeing the original
issue and confirmed this is no longer present with the workaround
and the appropriate changes in the IFWI.

v2: Addressed the review feedback from Rodrigo and Sashiko.
    I decided to go with an upleveled macro for the architecture
    physical limit.
    Using the GMD ID instead of the media_gt structure to
    determine media presence now.
    Moved a few of the logs from xe_info to xe_dbg. I had
    them mistakenly as info for debugging, but no need to
    spam here.
    I didn't remove the module parameter for now. I know
    there is still some ongoing discussion there. I'd like
    to conclude on that before making any changes.
    Retested all the basic cases here on a 52-bit system
    that was previously hitting the issue and it isn't
    reproducible.
v3: Address more review feedback from Rodrigo and Sashiko.
    For the max physical address, I'm using iomem_resource.end
    and checking for the encryption bits now as recommended
    by Sashiko. This should ensure we are covered here over
    the previous macro.
    Handle the invalid parameter flag from the gfsp response
    message.
    Still keeping the module parameter while that discussion
    concludes on the first series revision...
v4: More sashiko feedback addressed.
    Dropped the modparam patch after some internal discussion.
    This required moving the configfs for the gt_types_allowed
    around a bit to support the CRI defaults.
v5: Address more sashiko review feedback:
    - Send ATS disable on teardown to re-enable media so it
      doesn't get stuck behind an SBR.
    - Reorder some of the error logging so it shows up consistently
      on VF and PF.
    - Send media disable on every resume now just to simplify the
      code without the need for extra documentation on the expected
      FW/HW behavior.
v6: More sashiko feedback... The most interesting change here is
    a move to use the use_dma_iommu() function over the previous
    "device uses the IOMMU" check. The main reason I was avoiding
    this previously is because of a worry about using an inline
    function from the iommu driver, even though it is available
    from the header. I don't think the corner cases Sashiko was
    bringing up were really valid for CRI, but just to avoid
    those cases in the potential future we do need them, going
    with this approach for now.
v7: Use the correct WA number and split the change for MEDIA_VER == 0
    from the engine fuse check into it's own patch.
    Also now send the media ATS disable system controller message
    on teardown for a best effort to re-enable media for the next
    driver load.

Stuart Summers (2):
  drm/xe: Only set up media interrupts on the primary GT when media
    exists
  drm/xe: Work around media 52-bit limitation on CRI

 drivers/gpu/drm/xe/xe_configfs.c              |  59 +++-
 drivers/gpu/drm/xe/xe_configfs.h              |   4 +-
 drivers/gpu/drm/xe/xe_device.c                |  26 ++
 drivers/gpu/drm/xe/xe_device.h                |   1 +
 drivers/gpu/drm/xe/xe_device_types.h          |   2 +
 drivers/gpu/drm/xe/xe_device_wa_oob.rules     |   1 +
 drivers/gpu/drm/xe/xe_irq.c                   |  26 +-
 drivers/gpu/drm/xe/xe_pci.c                   | 100 ++++++-
 drivers/gpu/drm/xe/xe_pm.c                    |  17 +-
 drivers/gpu/drm/xe/xe_sysctrl.c               | 251 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sysctrl.h               |   3 +
 drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  35 +++
 drivers/gpu/drm/xe/xe_sysctrl_types.h         |   6 +
 13 files changed, 494 insertions(+), 37 deletions(-)

-- 
2.43.0

