Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB465606A33B
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 14:57:40 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7327310E9F2;
	Thu, 17 Dec 2026 14:57:40 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4980B10EE64;
 Thu, 17 Dec 2026 14:57:39 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Sticky_TT_+_related_bits_?=
 =?utf-8?q?=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matthew Auld" <matthew.auld@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 14:57:39 -0000
Message-ID: <179751945929.22211.15923854715114114123@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
In-Reply-To: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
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

Series: Sticky TT + related bits (rev2)
URL   : https://patchwork.freedesktop.org/series/181891/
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
commit 351b2ab8745a2b803201a6886dff2feb70e1af21
Author: Matthew Auld <matthew.auld@intel.com>
Date:   Thu Dec 17 13:35:02 2026 +0000

    drm/xe/vm: fix off-by-one in prefetch region assert
    
    region is used as an index into region_to_mem_type[], so
    op_lock_and_prep() should assert region < ARRAY_SIZE(region_to_mem_type)
    rather than <=.
    
    Fixes: 0a34c12449de ("drm/xe: Move migrate to prefetch to op_lock_and_prep function")
    Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
    Cc: Matthew Brost <matthew.brost@intel.com>
    Reviewed-by: Matthew Brost <matthew.brost@intel.com>
    Signed-off-by: Matthew Auld <matthew.auld@intel.com>
+ /mt/dim checkpatch a0df4f175387fd0fadcb95355be6ecd7e9909257 drm-intel
faa109096afb drm/xe/bo: check placement before early return in xe_bo_migrate()
844d6aa3c9b0 drm/xe/dma-buf: keep non-p2p imported buffers in system memory
e33d843899dc drm/xe/vm: make PREFETCH to TT sticky
-:29: WARNING:BAD_REPORTED_BY_LINK: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
#29: 
Reported-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Fixes: 5c87fee3c96c ("drm/xe: Attempt to bring bos back to VRAM after eviction")

total: 0 errors, 1 warnings, 0 checks, 89 lines checked
29ff27bb59c6 drm/xe/dma-buf: propagate xe_bo_pin_external() errors
eddba81fb5e8 drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers
351b2ab8745a drm/xe/vm: fix off-by-one in prefetch region assert


