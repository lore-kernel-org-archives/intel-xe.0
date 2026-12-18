Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0128D606A331
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:54:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9C7010E385;
	Fri, 18 Dec 2026 08:54:56 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DC8410E13B;
 Fri, 18 Dec 2026 08:54:56 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/display=3A_Sync_?=
 =?utf-8?q?tiled_displays_with_pipelock_=28rev11=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 18 Dec 2026 08:54:56 -0000
Message-ID: <179758409631.27366.4874515521245442233@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
In-Reply-To: <20261218082039.3337621-1-suraj.kandpal@intel.com>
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

Series: drm/i915/display: Sync tiled displays with pipelock (rev11)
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
commit ebd99b05610f5c48c965d5e0919a04046c7ce7b8
Author: Suraj Kandpal <suraj.kandpal@intel.com>
Date:   Fri Dec 18 13:50:39 2026 +0530

    drm/i915/display: Show transcoder sync state in i915_display_info
    
    Print whether a CRTC is a port sync or pipelock primary or secondary,
    and the pipelock config of a secondary. This lets IGT check that the
    tiles of a tiled display are actually synced.
    
    Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
    Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
+ /mt/dim checkpatch 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e drm-intel
64a6f3d0ab19 drm/i915/display: Rename port sync master/slave to primary/secondary
0dc80ff194ee drm/i915/display: Add HAS_PIPELOCK()
509f45f595ea drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
23f251de0174 drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
ba438b9b1712 drm/i915/ddi: Don't hold the DP link in idle with pipelock
96c1f462a2b2 drm/i915/display: Enable the pipelock primary before its secondaries
a11dc96209bc drm/i915/display: Read out and verify pipelock state
19b4fe236db9 drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
-:62: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#62: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 100 lines checked
a8603a4eddd1 drm/i915/pipelock: Document pipelock
-:26: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#26: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 73 lines checked
11592d2d9437 drm/i915/display: Add HAS_PORT_SYNC()
4468962a8d8b drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
3751d1395576 drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked CRTCs
f89dadee1fd1 drm/i915/pipelock: Compute pipelock groups for DP tiled displays
ccbbecb6859f drm/i915/pipelock: Allow pipelock on Type-C ports
54be18e9818e drm/i915/vrr: Split out setting the guardband
6cf38f92ccab drm/i915/pipelock: Equalize the guardband across a pipelock group
179723b5a500 drm/i915/dp: Apply link training fallback to the whole tile group
ebd99b05610f drm/i915/display: Show transcoder sync state in i915_display_info


