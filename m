Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914D7606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:16:07 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55C5D1120CF;
	Wed,  9 Dec 2026 10:16:07 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FA771120CF;
 Wed,  9 Dec 2026 10:16:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/display=3A_Sync_?=
 =?utf-8?q?tiled_displays_with_pipelock_=28rev5=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 10:16:06 -0000
Message-ID: <179681136638.10406.14139352192233012182@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
In-Reply-To: <20261209090645.3316236-1-suraj.kandpal@intel.com>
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

Series: drm/i915/display: Sync tiled displays with pipelock (rev5)
URL   : https://patchwork.freedesktop.org/series/179688/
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
commit 04e5df3520f63a231fb69944c2c0681b8d39005c
Author: Suraj Kandpal <suraj.kandpal@intel.com>
Date:   Wed Dec 9 14:36:45 2026 +0530

    drm/i915/display: Use pipelock & disable Port Sync PTL
    
    The pipelock fields of TRANS_DDI_FUNC_CTL2 are there since Xe3, so PTL
    can sync the tiles of a tiled display with pipelock, the same way as
    NVL. Enable it on PTL as well, which replaces port sync there.
    PTL uses the C10/C20 PHYs, so also keep SSC off for pipelock tiles in
    the CX0 PLL code.
    Now that Pipelock is present on PTL we can go ahead and disable
    Port Sync on PTL.
    
    Bspec: 69965, 73521
    Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
+ /mt/dim checkpatch f6ba808c16e4df404be444015ea0f8496c2f749b drm-intel
ca272a370be1 drm/i915/display: Rename port sync master/slave to primary/secondary
45d223fff57a drm/i915/display: Add HAS_PIPELOCK()
a3974b189ff2 drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
4b6b8932d870 drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
3704c8bfa4ac drm/i915/ddi: Don't hold the DP link in idle with pipelock
7023b936d5a4 drm/i915/display: Enable the pipelock primary before its secondaries
2bd833ad25c1 drm/i915/display: Read out and verify pipelock state
fce3f29fdb2a drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
-:61: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#61: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 100 lines checked
e15b1cf1a342 drm/i915/pipelock: Document pipelock
-:26: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#26: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 69 lines checked
4eb69f521508 drm/i915/display: Add HAS_PORT_SYNC()
e5e3728f47bc drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
fa2e051f3464 drm/i915/pipelock: Compute pipelock groups for DP tiled displays
b32980595129 drm/i915/vrr: Split out setting the guardband
a353037764be drm/i915/pipelock: Equalize the guardband across a pipelock group
4a7e8f68a10f drm/i915/dp: Apply link training fallback to the whole tile group
cab881c97b2c drm/i915/display: Show transcoder sync state in i915_display_info
04e5df3520f6 drm/i915/display: Use pipelock & disable Port Sync PTL


