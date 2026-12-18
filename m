Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C915D606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:13:12 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 917A910EB05;
	Fri, 18 Dec 2026 08:13:12 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F8C510EB05;
 Fri, 18 Dec 2026 08:13:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Fix_the_BIOS_FB_takeover_?=
 =?utf-8?q?and_handover_commit?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 18 Dec 2026 08:13:11 -0000
Message-ID: <179758159118.26892.8725177154975072928@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218080618.3325585-1-suraj.kandpal@intel.com>
In-Reply-To: <20261218080618.3325585-1-suraj.kandpal@intel.com>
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

Series: Fix the BIOS FB takeover and handover commit
URL   : https://patchwork.freedesktop.org/series/182118/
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
commit c16398c909bd9491ed5d0a178bff0c8763e0c479
Author: Suraj Kandpal <suraj.kandpal@intel.com>
Date:   Fri Dec 18 13:36:18 2026 +0530

    drm/i915/dp: Recompute after the handover kept the firmware eDP mode
    
    When the handover commit keeps the fixed mode the firmware is using
    instead of the requested one, the hardware ends up running a different
    mode than the requested mode recorded in the CRTC state. Whether a
    commit counts as a mode change is decided against the requested mode,
    so a later commit asking for that same mode again is not recomputed: it
    passes even though the mode doesn't fit into the available pipes, the
    panel silently stays at the firmware refresh rate, and a later forced
    recompute (eg. on resume) fails.
    
    Remember that the firmware fixed mode was used and force a full
    recompute on the next commit touching the CRTC, so that whoever asks for
    the requested mode gets a real answer. The flag is not carried over by a
    full recompute, so it goes away as soon as one succeeds.
    
    Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
+ /mt/dim checkpatch 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e drm-intel
2cf9728c3bf9 drm/xe: Derive the initial FB stolen offset from its GGTT PTE
-:13: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#13: 
  Failed to create bo phys_base=0x00000000fdc00000 size 33177600 with flags 430: -12

total: 0 errors, 1 warnings, 0 checks, 40 lines checked
1ea21c145385 drm/i915/dp: Don't fail the handover commit over eDP joiner pipes
-:19: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#19: 
[CRTC:368:pipe B] secondary is enabled as normal CRTC, but [CRTC:200:pipe A] claiming this CRTC for joiner.

total: 0 errors, 1 warnings, 0 checks, 64 lines checked
c16398c909bd drm/i915/dp: Recompute after the handover kept the firmware eDP mode


