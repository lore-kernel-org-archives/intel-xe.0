Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C0F606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:25:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B727010EBA7;
	Mon, 14 Dec 2026 05:25:09 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 066A510E76F;
 Mon, 14 Dec 2026 05:25:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/display=3A_Sync_?=
 =?utf-8?q?tiled_displays_with_pipelock_=28rev9=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 05:25:08 -0000
Message-ID: <179722590802.4645.15044705417016677609@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
In-Reply-To: <20261214050503.1231136-1-suraj.kandpal@intel.com>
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

Series: drm/i915/display: Sync tiled displays with pipelock (rev9)
URL   : https://patchwork.freedesktop.org/series/179688/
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
commit 24a46f452dbaf461960dc29cc3b7705363b72615
Author: Suraj Kandpal <suraj.kandpal@intel.com>
Date:   Mon Dec 14 10:35:04 2026 +0530

    drm/i915/display: Show transcoder sync state in i915_display_info
    
    Print whether a CRTC is a port sync or pipelock primary or secondary,
    and the pipelock config of a secondary. This lets IGT check that the
    tiles of a tiled display are actually synced.
    
    Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
    Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
+ /mt/dim checkpatch 3a454572bff94eafc06b0d9969dac9f244d2001f drm-intel
7c471c7b5644 drm/i915/display: Rename port sync master/slave to primary/secondary
0c79160b7fcb drm/i915/display: Add HAS_PIPELOCK()
57f26def7cdf drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
d31d4281c6c9 drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
2a87131c6ae9 drm/i915/ddi: Don't hold the DP link in idle with pipelock
927ee131e91e drm/i915/display: Enable the pipelock primary before its secondaries
dae674ab5847 drm/i915/display: Read out and verify pipelock state
7d336e0c83ee drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
-:62: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#62: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 100 lines checked
03c9b3e4ba63 drm/i915/pipelock: Document pipelock
-:26: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#26: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 73 lines checked
7e3f6e36c494 drm/i915/display: Add HAS_PORT_SYNC()
0a2eb9c5965a drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
d164c03cb093 drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked CRTCs
737b702ade98 drm/i915/pipelock: Compute pipelock groups for DP tiled displays
3c1a6319fe50 drm/i915/pipelock: Allow pipelock on Type-C ports
88f603ee248b drm/i915/vrr: Split out setting the guardband
396c15a6d75b drm/i915/pipelock: Equalize the guardband across a pipelock group
201c38a84ab0 drm/i915/dp: Apply link training fallback to the whole tile group
24a46f452dba drm/i915/display: Show transcoder sync state in i915_display_info


