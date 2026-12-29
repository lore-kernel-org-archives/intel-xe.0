Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A73606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 10:33:08 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D60610F4DE;
	Tue, 29 Dec 2026 10:33:08 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66CA410EDC1;
 Tue, 29 Dec 2026 10:33:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/dp=3A_Add_suppor?=
 =?utf-8?q?t_for_the_DP_symbol_based_timing_generator_=28rev9=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arun R Murthy" <arun.r.murthy@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 29 Dec 2026 10:33:07 -0000
Message-ID: <179854038741.67149.5722563083862724929@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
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

Series: drm/i915/dp: Add support for the DP symbol based timing generator (rev9)
URL   : https://patchwork.freedesktop.org/series/177001/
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
commit 3d5c7f03b599a4150bc0a05e524cfd08df01e7a2
Author: Arun R Murthy <arun.r.murthy@intel.com>
Date:   Tue Dec 29 15:48:44 2026 +0530

    drm/i915/dp: Add a connector debugfs knob to disable the DP symbol TG
    
    Add the i915_dp_disable_symbol_tg debugfs file to the DP connectors, to
    use the pixel based timing generator instead of the symbol based one for
    the stream of that connector. This allows testing and falling back per
    connector, for instance for a single MST stream or sink.
    
    v6: The global knob was dropped (Jani N), see the enable patch
    v8: Add the knob back as a per connector one, as it allows testing and
        falling back per connector (Chaitanya)
    v9: Create the knob only on platforms with the symbol TG
        Write the knob under the connection mutex, to serialize it against
        the atomic checks
        Calculate the initial DP tunnel BW of an active stream with the timing
        generator the stream uses, not with the current knob state (Sashiko)
    
    Bspec: 68922
    Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
+ /mt/dim checkpatch 78c966a2e7f0bd843a462099370be13a308bee17 drm-intel
be7c77853ae5 drm/i915/dp: Factor out the DSC slice count and link bpp lookup
d9a00d36cc8f drm/i915/display: Add the DP link layer symbol timing generator registers
0d6ddbd32c15 drm/i915/display: Add the DP symbol timing generator crtc state
-:51: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'name' - possible side-effects?
#51: FILE: drivers/gpu/drm/i915/display/intel_display.c:5317:
+#define PIPE_CONF_CHECK_LLX(name) do { \
+	if (current_config->name != pipe_config->name) { \
+		pipe_config_mismatch(&p, fastset, crtc, __stringify(name), \
+				     "(expected 0x%016llx, found 0x%016llx)", \
+				     current_config->name, \
+				     pipe_config->name); \
+		ret = false; \
+	} \
+} while (0)

-:51: CHECK:MACRO_ARG_PRECEDENCE: Macro argument 'name' may be better as '(name)' to avoid precedence issues
#51: FILE: drivers/gpu/drm/i915/display/intel_display.c:5317:
+#define PIPE_CONF_CHECK_LLX(name) do { \
+	if (current_config->name != pipe_config->name) { \
+		pipe_config_mismatch(&p, fastset, crtc, __stringify(name), \
+				     "(expected 0x%016llx, found 0x%016llx)", \
+				     current_config->name, \
+				     pipe_config->name); \
+		ret = false; \
+	} \
+} while (0)

total: 0 errors, 0 warnings, 2 checks, 85 lines checked
56f60e75b39b drm/i915/display: Add HAS_DP_SYMBOL_TG()
62b5889f9b71 drm/dp: Add a helper for the DP BW margin overhead
1d97586d1549 drm/i915/dp: Pass the stream timings to the BW calculations
75bca6953f74 drm/i915/dp: Account for the symbol TG in the SST BW calculations
7e4e57cd2bfa drm/i915/dp: Check the symbol TG fit in the remaining SST BW paths
eb8c86ce1ce9 drm/i915/dp: Account for the symbol TG in the MST BW calculations
637015e41909 drm/i915/dp: Compute the DP symbol based timing generator parameters
1eeaf98459df drm/i915/dp: Don't compute the Min Hblank with the symbol TG
c90996125809 drm/i915/dpll: Add a hook to query if a DPLL state has SSC enabled
96474d6318a6 drm/i915/dp: Select the symbol TG Data M/N matching the active PLL
8e43ed64eaed drm/i915/display: Keep the symbol TG Data M/N across fastsets
43f6cc8d1c1c drm/i915/display: Program the DP symbol based timing generator
6610639393d2 drm/i915/audio: Program the Hblank Early count for the symbol TG
f2790238924c drm/i915/dp: Don't limit the Link M/N ratio with the symbol TG
aa0734b2a0f4 drm/i915/dp: Enable the DP symbol TG
3d5c7f03b599 drm/i915/dp: Add a connector debugfs knob to disable the DP symbol TG


