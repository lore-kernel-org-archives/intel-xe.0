Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F71606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:41:06 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FBA710F46D;
	Mon, 14 Dec 2026 10:41:06 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE2AC10F462;
 Mon, 14 Dec 2026 10:41:04 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_series_starting_with_=5Bv?=
 =?utf-8?q?2=2C1/2=5D_gpu/buddy=3A_track_the_dirty_ranges_of_partially_clear?=
 =?utf-8?q?_blocks?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arunpravin Paneer Selvam" <arunpravin.paneerselvam@amd.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 10:41:04 -0000
Message-ID: <179724486483.6451.6470939230986504911@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
In-Reply-To: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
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

Series: series starting with [v2,1/2] gpu/buddy: track the dirty ranges of partially clear blocks
URL   : https://patchwork.freedesktop.org/series/181443/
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
commit 6bb38cd98ce2a7803f197aa9604cd03025b45377
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Date:   Mon Dec 14 15:29:33 2026 +0530

    drm/amdgpu: clear only the dirty ranges of partially clear blocks
    
    A partially clear VRAM block is cleared in full, even if only a small
    part of it is dirty.
    
    Use gpu_buddy_for_each_dirty_range() to clear only the dirty ranges,
    with one job per 256MiB window. If the ranges need more fill packets
    than fit in one 256 byte IB pool slot, clear the whole window instead.
    
    v2: Split out of the buddy patch. Use gpu_buddy_for_each_dirty_range()
        and fill the whole window if the packets do not fit in one IB slot.
    
    Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
+ /mt/dim checkpatch 7bc395bf8abeb9ec31bb60b5c7767c6d40523b11 drm-intel
4ffc79c27a35 gpu/buddy: track the dirty ranges of partially clear blocks
-:789: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'range' - possible side-effects?
#789: FILE: include/linux/gpu_buddy.h:432:
+#define gpu_buddy_for_each_dirty_range(mm, block, range)		\
+	for (gpu_buddy_dirty_range_first((mm), (block), (range));	\
+	     (range)->start < (range)->end;				\
+	     gpu_buddy_dirty_range_next((range)))

total: 0 errors, 0 warnings, 1 checks, 736 lines checked
6bb38cd98ce2 drm/amdgpu: clear only the dirty ranges of partially clear blocks


