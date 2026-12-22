Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11760606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8FF610FC05;
	Tue, 22 Dec 2026 18:54:42 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BE1510FBE9;
 Tue, 22 Dec 2026 18:54:42 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Enable_DP2=2E1_alpm_=28re?=
 =?utf-8?q?v8=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Animesh Manna" <animesh.manna@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 22 Dec 2026 18:54:42 -0000
Message-ID: <179796568217.49710.2260204173214446302@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261222183110.3466923-1-animesh.manna@intel.com>
In-Reply-To: <20261222183110.3466923-1-animesh.manna@intel.com>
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

Series: Enable DP2.1 alpm (rev8)
URL   : https://patchwork.freedesktop.org/series/156416/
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
commit 7c31f030ecf6d43292003d5cd667c62d5445027a
Author: Animesh Manna <animesh.manna@intel.com>
Date:   Wed Dec 23 00:00:26 2026 +0530

    drm/i915/dp: Enable AS SDP for DP Panel Replay with AUX-less ALPM
    
    AS SDP for Panel Replay with AUX-less ALPM and the related
    DP_FIXED_VTOTAL_AS_SDP_EN_IN_PR_ACTIVE setting are limited to eDP by
    intel_psr_needs_alpm_aux_less(). DP Panel Replay can now use AUX-less
    ALPM as well, so base these on the ALPM state instead.
    
    has_alpm is decided only in the late compute config, after AS SDP has
    been computed. Use alpm_state.aux_less_possible to decide whether AS
    SDP is needed, and has_alpm for the link training DPCD setting, which
    happens with the final state.
    
    intel_psr_needs_alpm_aux_less() is now used only within intel_psr.c,
    so make it static.
    
    Cc: Jouni Högander <jouni.hogander@intel.com>
    Signed-off-by: Animesh Manna <animesh.manna@intel.com>
    Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
+ /mt/dim checkpatch e01fa3523da0eecd03ae028b0ad9f5114de8580a drm-intel
7bc44a40be4d drm/i915/alpm: Program zero-based LFPS half cycle duration
-:60: WARNING:LONG_LINE: line length of 139 exceeds 100 columns
#60: FILE: drivers/gpu/drm/i915/display/intel_psr_regs.h:343:
+#define  PORT_ALPM_LFPS_CTL_LFPS_HALF_CYCLE_DURATION(val)	REG_FIELD_PREP(PORT_ALPM_LFPS_CTL_LFPS_HALF_CYCLE_DURATION_MASK, (val) - 1)

-:63: WARNING:LONG_LINE: line length of 145 exceeds 100 columns
#63: FILE: drivers/gpu/drm/i915/display/intel_psr_regs.h:345:
+#define  PORT_ALPM_LFPS_CTL_FIRST_LFPS_HALF_CYCLE_DURATION(val)	REG_FIELD_PREP(PORT_ALPM_LFPS_CTL_FIRST_LFPS_HALF_CYCLE_DURATION_MASK, (val) - 1)

-:66: WARNING:LONG_LINE: line length of 144 exceeds 100 columns
#66: FILE: drivers/gpu/drm/i915/display/intel_psr_regs.h:347:
+#define  PORT_ALPM_LFPS_CTL_LAST_LFPS_HALF_CYCLE_DURATION(val)	REG_FIELD_PREP(PORT_ALPM_LFPS_CTL_LAST_LFPS_HALF_CYCLE_DURATION_MASK, (val) - 1)

total: 0 errors, 3 warnings, 0 checks, 27 lines checked
8a8173a464b1 drm/i915/alpm: Program zero-based silence period
-:54: WARNING:LONG_LINE: line length of 108 exceeds 100 columns
#54: FILE: drivers/gpu/drm/i915/display/intel_psr_regs.h:333:
+#define  PORT_ALPM_CTL_SILENCE_PERIOD(val)	REG_FIELD_PREP(PORT_ALPM_CTL_SILENCE_PERIOD_MASK, (val) - 1)

total: 0 errors, 1 warnings, 0 checks, 22 lines checked
5d4b4a968108 drm/dp: Add DPCD definitions for DP2.1 ALPM capability
189b2e76ce00 drm/dp: Add DPCD definition for USB4 CL1 exit time
4d59f99b2afb drm/i915/alpm: Move alpm sink capability readout into a separate function
0ebd0c1b2f49 drm/i915/alpm: alpm_init() for DP2.1
1b89423c7c9f drm/i915/alpm: Enable debugfs for DP2.1
b2fbe001c6d1 drm/i915/alpm: Refactor Auxless wake time calculation
ad554a07d312 drm/i915/alpm: Auxless wake time calculation for Xe3p
9166786327cf drm/i915/alpm: Modify AUX_LESS_WAKE_TIME bitfield for Xe3p
-:97: WARNING:LONG_LINE: line length of 114 exceeds 100 columns
#97: FILE: drivers/gpu/drm/i915/display/intel_psr_regs.h:306:
+#define  ALPM_CTL_AUX_LESS_WAKE_TIME_XE3P(val)		REG_FIELD_PREP(ALPM_CTL_AUX_LESS_WAKE_TIME_MASK_XE3P, val)

total: 0 errors, 1 warnings, 0 checks, 57 lines checked
ff7e45bd9395 drm/i915/alpm: Account for USB4 CL1 exit time in AUX-less wake time
47a860cb99ad drm/i915/alpm: Half LFPS cycle calculation
77055fb73461 drm/i915/alpm: Modify LFPS_CYCLE_COUNT bitfield for Xe3p
-:58: WARNING:LONG_LINE: line length of 174 exceeds 100 columns
#58: FILE: drivers/gpu/drm/i915/display/intel_psr_regs.h:345:
+#define  PORT_ALPM_LFPS_CTL_LFPS_CYCLE_COUNT_XE3P(val)		REG_FIELD_PREP(PORT_ALPM_LFPS_CTL_LFPS_CYCLE_COUNT_MASK_XE3P, (val) - PORT_ALPM_LFPS_CTL_LFPS_CYCLE_COUNT_MIN)

total: 0 errors, 1 warnings, 0 checks, 31 lines checked
325af5ee1883 drm/i915/alpm: Program LTTPR count for DP 2.1 ALPM
49271089a183 drm/i915/alpm: Enable MAC Transmitting LFPS for LT PHY
5119221b6e9b drm/i915/alpm: Compute and program switch to active latency
121ea1b0900b drm/i915/alpm: Replace is_edp() with alpm_is_possible()
0f88466121d8 drm/i915/alpm: Compute ALPM config before PSR config
9c9dec91d676 drm/i915/alpm: Introduce has_alpm to decouple from pr/psr2/lobf
7c31f030ecf6 drm/i915/dp: Enable AS SDP for DP Panel Replay with AUX-less ALPM


