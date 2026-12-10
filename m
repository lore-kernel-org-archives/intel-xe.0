Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2D0606A32E
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 05:36:46 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9A2610E48B;
	Thu, 10 Dec 2026 05:36:45 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3B1E10E48B;
 Thu, 10 Dec 2026 05:36:44 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/display=3A_Sync_?=
 =?utf-8?q?tiled_displays_with_pipelock_=28rev7=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 10 Dec 2026 05:36:44 -0000
Message-ID: <179688100486.5835.2851659661885145504@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261210051705.3694851-1-suraj.kandpal@intel.com>
In-Reply-To: <20261210051705.3694851-1-suraj.kandpal@intel.com>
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

Series: drm/i915/display: Sync tiled displays with pipelock (rev7)
URL   : https://patchwork.freedesktop.org/series/179688/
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
commit 527f10eb32e2b0109511bf45e63a2b5689840325
Author: Suraj Kandpal <suraj.kandpal@intel.com>
Date:   Thu Dec 10 10:47:06 2026 +0530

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
+ /mt/dim checkpatch 18466e1bd5d581ae83f365a8fe4b9b3f0b7b4d80 drm-intel
c971c771c6bd drm/i915/display: Rename port sync master/slave to primary/secondary
d2915a4d1459 drm/i915/display: Add HAS_PIPELOCK()
10e06a279577 drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
a3844d36b44e drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
e94e68dc7891 drm/i915/ddi: Don't hold the DP link in idle with pipelock
0b282f0e8e03 drm/i915/display: Enable the pipelock primary before its secondaries
b4c955e66bc0 drm/i915/display: Read out and verify pipelock state
e30552a46eda drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
-:61: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#61: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 100 lines checked
8a4a449a687c drm/i915/pipelock: Document pipelock
-:26: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#26: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 69 lines checked
4ecddadfafb2 drm/i915/display: Add HAS_PORT_SYNC()
17d18566565f drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
13398c3e9566 drm/i915/pipelock: Compute pipelock groups for DP tiled displays
f1b621a2d79c drm/i915/vrr: Split out setting the guardband
2cb6f03f97fe drm/i915/pipelock: Equalize the guardband across a pipelock group
9a2773f0e53e drm/i915/dp: Apply link training fallback to the whole tile group
33c3d4a7baf2 drm/i915/display: Show transcoder sync state in i915_display_info
527f10eb32e2 drm/i915/display: Use pipelock & disable Port Sync PTL


