Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEE8606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:23:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55AF210E5A4;
	Mon, 28 Dec 2026 13:23:23 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C90AE10E5A4;
 Mon, 28 Dec 2026 13:23:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Introduce_purpose-specifi?=
 =?utf-8?q?c_VRAM_pools_=28rev7=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 28 Dec 2026 13:23:21 -0000
Message-ID: <179846420181.64346.465535874672474544@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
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

Series: Introduce purpose-specific VRAM pools (rev7)
URL   : https://patchwork.freedesktop.org/series/175411/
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
commit 0cbbccd85a657a54a2e6e8ff637d272ba01651d9
Author: Piotr Piórkowski <piotr.piorkowski@intel.com>
Date:   Mon Dec 28 14:14:18 2026 +0100

    drm/xe/kunit: Test VRAM pool allocation
    
    Add KUnit coverage for the VRAM pools of a tile: the default general
    pool and the kernel pool aliasing it, carving out dedicated pools up to
    XE_TTM_VRAM_MGR_MAX_ZONES, also on small BAR, rejecting invalid pools,
    and fpfn/lpfn clamping in xe_vram_pool_place().
    
    v2:
     - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
       that the suite is not built into xe.ko when the KUnit tests are
       modular (Sashiko).
    v5:
     - Follow the move of the zone layout to the VRAM manager, finding the
       zone of an address is now tested with the manager (Matthew Auld).
     - Rename the test file to tests/xe_vram_kunit.c.
     - Test carving pools on a small BAR and the rejection of invalid pool
       purposes.
     - Keep the fake device data static and include the test headers with
       the tests/ prefix.
    v6:
     - Expect the new pool at the top of the region, unless on small BAR
       (Sashiko).
    
    Cc: Matthew Auld <matthew.auld@intel.com>
    Cc: Matthew Brost <matthew.brost@intel.com>
    Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
    Reviewed-by: Matthew Auld <matthew.auld@intel.com>
+ /mt/dim checkpatch 78c966a2e7f0bd843a462099370be13a308bee17 drm-intel
6f71f82d7253 drm/xe/ttm: Treat zero lpfn as unbounded in intersects/compatible
3251b97968b7 drm/xe: Define zoned VRAM manager types
bc56c2ab4013 drm/xe: Define VRAM regions and pools
1f1de8886244 drm/xe/vram: Make VRAM pools the allocation handle
1419e41f8a8d drm/xe/ttm: Back each VRAM zone with its own buddy allocator
334a29ce6f2d drm/xe/vram: Allow splitting a region into pools
255cdd3405f2 drm/xe/kunit: Test zoned VRAM manager
-:37: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#37: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 358 lines checked
0cbbccd85a65 drm/xe/kunit: Test VRAM pool allocation
-:36: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#36: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 214 lines checked


