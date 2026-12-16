Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8010606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:27 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ADBF112915;
	Wed, 16 Dec 2026 13:59:27 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88401112915;
 Wed, 16 Dec 2026 13:59:26 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Enable_GuC_log_and_debug_?=
 =?utf-8?q?error_state_capture_for_VF_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 13:59:26 -0000
Message-ID: <179742956655.11830.9926598080476938941@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
In-Reply-To: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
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

Series: Enable GuC log and debug error state capture for VF (rev2)
URL   : https://patchwork.freedesktop.org/series/180547/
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
commit 0ac3e7cfbce8b5e4c02853f640552eeda92e1c09
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Date:   Wed Dec 16 19:04:42 2026 +0530

    drm/xe/pf: Enable GuC error state capture for auto-provisioned VFs
    
    During initialization, a VF queries the GuC for the size of its error
    state capture buffer. If the PF has not enabled capture, the GuC returns
    zero and the VF skips buffer allocation and registration.
    
    Enable error state capture for auto-provisioned VFs if supported so that
    VFs can collect error state capture.
    
    Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
    Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
    Cc: Michał Winiarski <michal.winiarski@intel.com>
+ /mt/dim checkpatch 5f314f11902f6fe5d729924149f47b294a5c2421 drm-intel
214376d42bec drm/xe/pf: Allow VF access to GuC timestamp registers
e013c241a49d drm/xe/vf: Enable VF debug logging only on supported GUC versions
4649fdae3cd5 drm/xe/guc: Add GuC actions and KLV definitions for VF debug logs
907ae6af7c55 drm/xe/pf: Helper to get the VF debug log support
a5897ce1a419 drm/xe/pf: Add sysfs controls for VF GuC log access
ce06d5c621e5 drm/xe/pf: Handle VF GuC debug log feature during save/restore
61022bd326e9 drm/xe/vf: Query and register VF GuC log buffer
ed162454f22c drm/xe/guc: Request GuC log snapshots from VFs
4881c8c2e67c drm/xe/pf: Add sysfs controls for VF debug error capture
c4d6b7993ce8 drm/xe/pf: Handle VF debug error state capture during save/restore
afd5c01fb7b3 drm/xe/guc: Register VF-accessible registers for error capture
-:40: ERROR:COMPLEX_MACRO: Macros with complex values should be enclosed in parentheses
#40: FILE: drivers/gpu/drm/xe/xe_guc_capture.c:139:
+#define COMMON_BASE_ENGINE_INSTANCE_PF_ONLY \
+	{ RING_HWSTAM(0),               REG_32BIT,      0,      0,      0,      "HWSTAM"}, \
+	{ GFX_MODE(0),                  REG_32BIT,      0,      0,      0,      "GFX_MODE"}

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

total: 1 errors, 0 warnings, 0 checks, 146 lines checked
649b0a7be173 drm/xe/vf: Query and register debug state capture buffer
8750f7fb688a drm/xe/guc: Handle GuC debug state capture notification for VF
184a15a55b6a drm/xe/guc: Allow VF to process error state from captured list
0ac3e7cfbce8 drm/xe/pf: Enable GuC error state capture for auto-provisioned VFs


