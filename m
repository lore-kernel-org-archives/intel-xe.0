Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066ED606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 05:03:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C478110E2CF;
	Mon, 30 Nov 2026 05:03:22 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFB3F10E2CF;
 Mon, 30 Nov 2026 05:03:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/dp=3A_Add_the_MS?=
 =?utf-8?q?A_placement_Data_M/N_WA_=28Wa=5F14027342164=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 05:03:21 -0000
Message-ID: <179601500197.8142.3955584632195473457@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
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

Series: drm/i915/dp: Add the MSA placement Data M/N WA (Wa_14027342164)
URL   : https://patchwork.freedesktop.org/series/179977/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 5ddd76c42fd0f813df6ecb8375e4cf9094f09f55
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Date:   Mon Nov 30 10:02:47 2026 +0530

    drm/i915/dp: Add a debugfs knob to disable the MSA placement WA
    
    Add a per-connector "intel_msa_wa_enable" debugfs file, set by default, to
    allow disabling Wa_14027342164 at runtime. This makes it possible to
    reproduce the issue the WA addresses, to verify the WA, and to debug in
    case a sink does not tolerate it.
    
    The WA is evaluated during the link configuration and mode validation, so
    the new setting takes effect on the next modeset of the connector.
    
    The file is created only for non-MST DP connectors, since the WA doesn't
    apply to eDP or MST.
    
    Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
+ /mt/dim checkpatch 87312a33227c3d67b5dd786d81e093ca7a0cba56 drm-intel
9bfdfd24589e drm/i915/dp: Add the MSA placement Data M/N WA computation
060c469993b1 drm/i915/kunit: Export the MSA placement WA Data M/N helper for testing
-:85: WARNING:MULTISTATEMENT_MACRO_USE_DO_WHILE: Non-declarative macros with multiple statements should be enclosed in a do - while loop
#85: FILE: drivers/gpu/drm/i915/display/intel_dp.h:262:
+#define __DECLARE_MEMBER(__name, __fn) \
+	typeof(__fn) *__name;

BUT SEE:

   do {} while (0) advice is over-stated in a few situations:

   The more obvious case is macros, like MODULE_PARM_DESC, invoked at
   file-scope, where C disallows code (it must be in functions).  See
   $exceptions if you have one to add by name.

   More troublesome is declarative macros used at top of new scope,
   like DECLARE_PER_CPU.  These might just compile with a do-while-0
   wrapper, but would be incorrect.  Most of these are handled by
   detecting struct,union,etc declaration primitives in $exceptions.

   Theres also macros called inside an if (block), which "return" an
   expression.  These cannot do-while, and need a ({}) wrapper.

   Enjoy this qualification while we work to improve our heuristics.

-:85: CHECK:MACRO_ARG_PRECEDENCE: Macro argument '__name' may be better as '(__name)' to avoid precedence issues
#85: FILE: drivers/gpu/drm/i915/display/intel_dp.h:262:
+#define __DECLARE_MEMBER(__name, __fn) \
+	typeof(__fn) *__name;

-:85: WARNING:TRAILING_SEMICOLON: macros should not use a trailing semicolon
#85: FILE: drivers/gpu/drm/i915/display/intel_dp.h:262:
+#define __DECLARE_MEMBER(__name, __fn) \
+	typeof(__fn) *__name;

total: 0 errors, 2 warnings, 1 checks, 70 lines checked
0d7a8b218519 drm/i915/kunit: Add MSA placement WA Data M/N tests
-:39: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#39: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 195 lines checked
82bc7efa1ba5 drm/xe/kunit: Build the MSA placement WA display tests
372bbcbed70d drm/i915/audio: Rename enable_audio_dsc_wa()
97037d0d76a3 drm/i915/audio: Program Hblank Early for the MSA WA shift left
2074db247ce8 drm/i915/dp: Move intel_dp_has_audio() and intel_dp_port_has_audio() up
96867092b37d drm/i915/dp: Account for the MSA WA in SST link config selection
4c6f18cff3fd drm/i915/dp: Prune uncompressed modes failing the MSA WA
911ad96e3264 drm/i915/dp: Move intel_dp_mode_valid_format() and intel_dp_mode_valid() down
f937944ac6f2 drm/i915/dp: Account for the MSA WA in DSC mode validation
9fffe8e2188c drm/i915/dp: Apply the MSA WA to the Data M/N
054ac55d7e03 drm/i915/display: Enable Wa_14027342164 on Xe3p
5ddd76c42fd0 drm/i915/dp: Add a debugfs knob to disable the MSA placement WA


