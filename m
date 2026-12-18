Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF1D606A32F
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:06:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98B4D1135C4;
	Fri, 18 Dec 2026 11:06:01 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 989D41135C2;
 Fri, 18 Dec 2026 11:06:00 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_series_starting_with_=5Bv?=
 =?utf-8?q?4=2C1/2=5D_gpu/buddy=3A_track_the_dirty_ranges_of_partially_clear?=
 =?utf-8?q?_blocks?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arunpravin Paneer Selvam" <arunpravin.paneerselvam@amd.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 18 Dec 2026 11:06:00 -0000
Message-ID: <179759196062.28736.7197156508670167326@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218104101.2322000-1-Arunpravin.PaneerSelvam@amd.com>
In-Reply-To: <20261218104101.2322000-1-Arunpravin.PaneerSelvam@amd.com>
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

Series: series starting with [v4,1/2] gpu/buddy: track the dirty ranges of partially clear blocks
URL   : https://patchwork.freedesktop.org/series/182158/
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
commit c3e23acf6464ecff6619ac3e5235862cbe259f8d
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Date:   Fri Dec 18 16:11:01 2026 +0530

    drm/amdgpu: clear only the dirty ranges of partially clear blocks
    
    A partially clear VRAM block is cleared in full, even if only a small
    part of it is dirty.
    
    Walk the dirty ranges with gpu_buddy_dirty_range_first() and _next()
    to clear only those, with one job per 256MiB window, carrying the range
    cursor from one window of a block to the next. If selective clearing
    would take more fill packets than both one 256 byte IB pool slot and
    filling the whole window, clear the whole window instead.
    
    A move into VRAM overwrites the new memory without clearing it, so
    free its dirty ranges once the move is done.
    
    v4:
      - Free the dirty ranges after a move into VRAM (sashiko).
    v3:
      - Floor max_packets at the whole-window packet count (sashiko).
      - Carry a dirty-range cursor across a block's 256MiB windows (sashiko).
      - Free the job if amdgpu_ttm_prepare_job() fails (sashiko).
    v2:
      - Split out of the buddy patch.
      - Use gpu_buddy_for_each_dirty_range().
      - Fill the whole window if the packets do not fit in one IB slot.
    
    Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
+ /mt/dim checkpatch 256a588fc338fd97806e00c44a33cab97e837c24 drm-intel
ea48f14c024d gpu/buddy: track the dirty ranges of partially clear blocks
-:829: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'range' - possible side-effects?
#829: FILE: include/linux/gpu_buddy.h:432:
+#define gpu_buddy_for_each_dirty_range(mm, block, range)		\
+	for (gpu_buddy_dirty_range_first((mm), (block), (range));	\
+	     (range)->start < (range)->end;				\
+	     gpu_buddy_dirty_range_next((range)))

total: 0 errors, 0 warnings, 1 checks, 769 lines checked
c3e23acf6464 drm/amdgpu: clear only the dirty ranges of partially clear blocks


