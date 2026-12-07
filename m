Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E77606A31C
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 20:14:02 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFFB310E08D;
	Mon,  7 Dec 2026 20:14:01 +0000 (UTC)
Received: from 04efc21d0ff1 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34DE110EA11;
 Mon,  7 Dec 2026 20:14:00 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Introduce_purpose-specifi?=
 =?utf-8?q?c_VRAM_pools_=28rev5=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 07 Dec 2026 20:14:00 -0000
Message-ID: <179667444021.6666.6593818203652345980@04efc21d0ff1>
X-Patchwork-Hint: ignore
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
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

Series: Introduce purpose-specific VRAM pools (rev5)
URL   : https://patchwork.freedesktop.org/series/175411/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
25040e3654c74c4727bd167bb14eb5499593d6b0
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 7167bf6fab0111a2d191514687a39308bd35263f
Author: Piotr Piórkowski <piotr.piorkowski@intel.com>
Date:   Mon Dec 7 15:37:00 2026 +0100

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
    
    Cc: Matthew Auld <matthew.auld@intel.com>
    Cc: Matthew Brost <matthew.brost@intel.com>
    Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
+ /mt/dim checkpatch 5a55058c058ba45969c5f8d02b5eb53f7d2154f9 drm-intel
9b959d52871e drm/xe/ttm: Treat zero lpfn as unbounded in intersects/compatible
4145bf341dfc drm/xe: Define zoned VRAM manager types
4673792be63e drm/xe: Define VRAM regions and pools
064ff5b159b1 drm/xe/vram: Make VRAM pools the allocation handle
8c026593a2b6 drm/xe/ttm: Back each VRAM zone with its own buddy allocator
64b4d68849d9 drm/xe/vram: Allow splitting a region into pools
fc62ab988489 drm/xe/kunit: Test zoned VRAM manager
-:34: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#34: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 322 lines checked
7167bf6fab01 drm/xe/kunit: Test VRAM pool allocation
-:32: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#32: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 211 lines checked


