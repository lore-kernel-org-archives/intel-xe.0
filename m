Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D233E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 01:04:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AC1310E027;
	Thu, 10 Dec 2026 01:04:16 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35B4D10E027;
 Thu, 10 Dec 2026 01:04:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Identity_map_an?=
 =?utf-8?q?d_memtest_each_usable_VRAM_region?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "David Meriin" <david.meriin@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 10 Dec 2026 01:04:15 -0000
Message-ID: <179686465521.4679.1492437083456253470@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261209235015.638254-1-david.meriin@intel.com>
In-Reply-To: <20261209235015.638254-1-david.meriin@intel.com>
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

Series: drm/xe: Identity map and memtest each usable VRAM region
URL   : https://patchwork.freedesktop.org/series/181064/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
c593932d3e7102ad0c425e48a633ca82ece28500
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 3f314842a5399df5c44a7983338e49fa513bd1d8
Author: David Meriin <david.meriin@intel.com>
Date:   Thu Dec 10 01:50:15 2026 +0200

    drm/xe/vram: Check the last page of each usable VRAM region
    
    Run the VRAM memtest on the last page of each usable VRAM region,
    including a separate kernel VRAM region, and keep the memtest BO in the
    region instead of the tile.
    
    The memtest reserves a kernel BO at the end of the main VRAM region of
    each tile. When the tile has a separate kernel VRAM region, kernel BOs
    are placed there, the reservation at that offset fails and the memtest
    does not run.
    
    Reserve the BO in the main region with XE_BO_FLAG_FORCE_USER_VRAM and
    keep the CCS overlap check on the main VRAM of tile 0. Also skip regions
    smaller than the 64K BO, and check the last byte of the BO after the GPU
    clear.
    
    Cc: Matthew Auld <matthew.auld@intel.com>
    Signed-off-by: David Meriin <david.meriin@intel.com>
+ /mt/dim checkpatch 18466e1bd5d581ae83f365a8fe4b9b3f0b7b4d80 drm-intel
4814ab955751 drm/xe/migrate: Identity map each usable VRAM region
-:601: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'index' - possible side-effects?
#601: FILE: drivers/gpu/drm/xe/xe_vram.h:21:
+#define for_each_vram_region(vram, xe, index) \
+	for ((index) = 0; ((vram) = xe_vram_region_next((xe), &(index))); )

total: 0 errors, 0 warnings, 1 checks, 535 lines checked
3f314842a539 drm/xe/vram: Check the last page of each usable VRAM region


