Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB2D606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:18:11 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E6C5112898;
	Wed, 16 Dec 2026 13:18:11 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1EC5112898;
 Wed, 16 Dec 2026 13:18:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/prime=3A_Respect_the_?=
 =?utf-8?q?max_segment_size_in_drm=5Fprime=5Fpages=5Fto=5Fsg=28=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Bagus Hanindhito via B4 Relay" <devnull+hanindhito.bagus.my.id@kernel.org>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 13:18:09 -0000
Message-ID: <179742708998.11394.13796816291213100272@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
In-Reply-To: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/prime: Respect the max segment size in drm_prime_pages_to_sg()
URL   : https://patchwork.freedesktop.org/series/181831/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
f56d643d727e9ff0d3bb67916b2e0ac33290c04c
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit bb9261be58dca6fca3da3b9bdcee37320257733a
Author: Bagus Hanindhito <hanindhito@bagus.my.id>
Date:   Wed Dec 16 03:49:12 2026 +0000

    drm/prime: Respect the max segment size in drm_prime_pages_to_sg()
    
    drm_prime_pages_to_sg() limits the segments of the sg table it builds
    with dma_max_mapping_size(). That is the largest mapping the DMA backend
    can handle, and the direct and IOMMU backends return SIZE_MAX for it
    unless swiotlb bounce buffering is used. The segment size limit that
    drivers set with dma_set_max_seg_size() is not used, so physically
    contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
    
    xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
    padding that iommu_dma_map_sg() adds for the segment boundary can
    overflow the 32-bit sg->length. Its dma-buf exports of system memory
    BOs did not get the limit, and a second GPU behind an IOMMU failed to
    import BOs larger than 4 GiB. A pending xe fix builds that sg table
    itself [1].
    
    Use the smaller of the two limits, min_not_zero() of
    dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
    the same code in videobuf2 [2].
    
    Drivers that do not call dma_set_max_seg_size() get the default limit
    of 64 KiB, which is also the PCI default, so their exported sg tables
    can have more and smaller segments than before.
    
    [1] https://lore.kernel.org/all/20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id/
    [2] https://lore.kernel.org/all/deb735ce-7de1-e59a-9de4-1365b374b417@arm.com/
    
    Suggested-by: Matthew Brost <matthew.brost@intel.com>
    Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
+ /mt/dim checkpatch 9f3a8912eec69a21a04d10b3b390233b454e3628 drm-intel
bb9261be58dc drm/prime: Respect the max segment size in drm_prime_pages_to_sg()
-:29: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#29: 
[1] https://lore.kernel.org/all/20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id/

total: 0 errors, 1 warnings, 0 checks, 19 lines checked


