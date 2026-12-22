Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DDE606A338
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:35:14 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE46E10FBD7;
	Tue, 22 Dec 2026 17:35:13 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B81C610FBC8;
 Tue, 22 Dec 2026 17:35:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/pps=3A_Don=27t_u?=
 =?utf-8?q?se_a_tiny_BIOS_power_up_delay_before_the_panel_type_is_known?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Eriksen Xie" <xiaolu.xie@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 22 Dec 2026 17:35:12 -0000
Message-ID: <179796091274.49710.6690665279963340753@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261222165646.1990539-1-xiaolu.xie@intel.com>
In-Reply-To: <20261222165646.1990539-1-xiaolu.xie@intel.com>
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

Series: drm/i915/pps: Don't use a tiny BIOS power up delay before the panel type is known
URL   : https://patchwork.freedesktop.org/series/182488/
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
commit 19357aa0c67f3815908e951e3b482169aaab30ec
Author: Eriksen Xie <xiaolu.xie@intel.com>
Date:   Wed Dec 23 00:56:46 2026 +0800

    drm/i915/pps: Don't use a tiny BIOS power up delay before the panel type is known
    
    When the panel type can't be determined from the VBT alone, the panel
    specific VBT PPS delays are not available during the first
    pps_init_delays() call, as the panel type fallback needs the EDID or
    the PNPID, which in turn needs the panel to be powered up. In that case
    the delays are the max() of the values read out from the PPS registers
    and zero, and intel_pps_init_late() recalculates them once the panel
    type is known.
    
    The registers are only meaningful if the firmware has actually
    programmed them for this panel. On a Panther Lake laptop that boots
    with the lid closed, the firmware leaves the panel off and the PPS
    registers with a power up delay of 0.1 ms (and the same for the
    backlight delays). The driver then turns VDD on and waits only 1 ms
    (msecs rounded up) for the panel to power up before the first DPCD
    read. The read fails, intel_edp_init_dpcd() gives up and eDP gets
    disabled for the rest of the session:
    
     Selected panel type (fallback): -1
     [ENCODER:515:DDI A/PHY A] no initial power sequencer, assuming PPS 0
     bios power_up 1 backlight_on 1 backlight_off 1 power_down 500 power_cycle 5000
     panel power up delay 1, power down delay 50, power cycle delay 500
     PPS 0 panel power wasn't enabled
     AUX A/DDI A/PHY A: Too many retries, giving up. First error: -5
     failed to retrieve link info, disabling eDP
    
    With the lid open the panel is powered by the firmware, the DPCD read
    works, the panel type is resolved via the PNPID, and the VBT power up
    delay of 200 ms is used afterwards.
    
    While the VBT delays are unavailable and the PPS is being initialized,
    don't use a power up delay shorter than the spec limit. This only
    affects the first VDD on during PPS initialization, and only when the
    panel power is not already enabled (intel_pps_vdd_on_unlocked() skips
    the wait in that case). The delays are recalculated by
    intel_pps_init_late() as before, so the steady state delays are
    unchanged. When the VBT delays are available, or the panel is
    initialized from the VBT alone, nothing changes.
    
    This has not been tested on hardware. It is based on the debug logs
    attached to the report.
    
    Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
+ /mt/dim checkpatch 7c6e1a769c31a769ccbd6a9a14a5e9a7eb8335a7 drm-intel
19357aa0c67f drm/i915/pps: Don't use a tiny BIOS power up delay before the panel type is known
-:26: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#26: 
 bios power_up 1 backlight_on 1 backlight_off 1 power_down 500 power_cycle 5000

total: 0 errors, 1 warnings, 0 checks, 19 lines checked


