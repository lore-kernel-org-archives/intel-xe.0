Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8DD606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hb6eBxPm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FA8F10EF35;
	Wed, 16 Dec 2026 21:58:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DCEB10EF31
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797458321; x=1828994321;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Ovc9TE1RlKvItlI8jxN0Sr2itQEt2Bq61zE2ZTrhdqM=;
 b=hb6eBxPm00xN47GfTuDBCAMYfiyy2b6un6NJq0zHLg7AubsfxOBXbx5J
 fGQCSVL95PRfjYxC7CB6AFm7Ue/rZK4tWJmEWfbPRKChSitugHy4JBIcF
 NUHzhrYssNRQfZU4hilcV0FR9ah8RMlpqwFJ7crdE5ohdLZttvRDJpJNk
 aIpjY44vEDFNX4J1srVVd4lLlKI8mCFQGfG18NhMX5pnhVh/85ED2+hYW
 +3f1+rZFfgVQ8N/6kimeo2AEnIQPSbE9B+xnP4f60oZ+MSK34UEXr9wMM
 j6lCehWFNTUpzaOOWZtAIg+isW/3nGCz+QLugNunuTbuYW3q3AGhKfqCA Q==;
X-CSE-ConnectionGUID: oFBIOQ0MQCqzI3C3fCwdqQ==
X-CSE-MsgGUID: aMpdbVvHQQWoVi6z+7RM9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569628"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569628"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: ckpXyFnRSaaj29NzZQ0Oig==
X-CSE-MsgGUID: i+0kXT1IQIihQ37Rzd8/jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17236942"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:58:40 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 0/3] Work around 52-bit limitation in CRI media
Date: Wed, 16 Dec 2026 21:58:37 +0000
Message-ID: <20261216215837.89235-5-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Casting a bit of a wide net on the review here since this workaround
is now touching a few things in the IOMMU subsystem. More details
on the overall series below. Let me know if there are any questions
or concerns here.

Previous revision is here: https://patchwork.freedesktop.org/series/181705/

Individual commits have the detail of the workaround. Essentially
we are now disabling media by default on CRI devices to give a more
consistent user experience given that media can only be used in
specific configurations. To enable, there is certain criteria
that must be met, but essentially this means host addresses above
46 bits must be translated down to within 46 bits before being
sent into the media IP. Compute GT address width is kept at 52 bits
where possible. If the KMD cannot guarantee this, media is disabled.

Where the IOMMU comes in to play here, we are relying on the IOMMU
to translate down to 46 bits for us and determining this with
use_dma_iommu(). Sashiko correctly called out that we can
hit a p2p case where a device with higher than 46 bits can be
added to the same PCI switch and the p2pdma sg list imported
in a device driver can forward an address that is essentially
invalid for the peer device.

I'm doing two things to solve this here - the first is in the
xe driver, in our sg buffer object allocation, I'm walking the
list and ensuring everything requested fits. This will at least
allow the device to work here. Then in a separate patch I'm adding
similar functionality to the p2pdma driver itself to prevent
forwarding these addresses (top patch in the series). This is
where I'm hoping to get feedback.

I'm hoping we can merge these first two patches early if there is
concern about the approach in p2pdma and I'll follow up with the
core subsystem separately. This also will allow us to more easily
add these changes to the various backport kernels supported for
CRI.

I tested this on a Xeon based CRI that was seeing the original
issue and confirmed this is no longer present with the workaround
and the appropriate changes in the IFWI.

The series overall was codeveloped with claude opus 5.5.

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
v8: Cover case where a device on the same PCI switch has a higher
    address width than 46 bits.

Stuart Summers (3):
  drm/xe: Only set up media interrupts on the primary GT when media
    exists
  drm/xe: Work around media 52-bit limitation on CRI
  PCI/P2PDMA: Reject bus addresses beyond the client DMA mask

 block/blk-mq-dma.c                            |  16 +-
 drivers/dma-buf/dma-buf-mapping.c             |   9 +-
 drivers/gpu/drm/xe/xe_bo.c                    |  36 +++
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
 drivers/iommu/dma-iommu.c                     |  16 +-
 include/linux/pci-p2pdma.h                    |  19 +-
 kernel/dma/direct.c                           |   6 +-
 mm/hmm.c                                      |   6 +-
 20 files changed, 588 insertions(+), 51 deletions(-)

-- 
2.43.0

