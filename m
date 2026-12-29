Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D546E606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:35:25 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F4A810F564;
	Tue, 29 Dec 2026 11:35:25 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A77A510F564;
 Tue, 29 Dec 2026 11:35:24 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Enable_GuC_log_and_debug_?=
 =?utf-8?q?error_state_capture_for_VF_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 29 Dec 2026 11:35:24 -0000
Message-ID: <179854412467.68166.12402062940300197772@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
In-Reply-To: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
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

Series: Enable GuC log and debug error state capture for VF (rev3)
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
commit 677f53e8673594a99ab3ef7a5a3a6cc926cbcb0e
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Date:   Tue Dec 29 16:57:57 2026 +0530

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
+ /mt/dim checkpatch 78c966a2e7f0bd843a462099370be13a308bee17 drm-intel
9935d6d4d202 drm/xe/guc: Skip GuC timestamp reads on VFs for unsupported GFX families
2f65ad4752bc drm/xe/guc: Add GuC actions and KLV definitions for VF debug logs
33d0eb93b9b8 drm/xe/pf: Add sysfs controls for VF GuC log access
0dfccb334896 drm/xe/vf: Query and register VF GuC log buffer
9f8c99d92fe6 drm/xe/guc: Request GuC log snapshots from VFs
fbc993c778c2 drm/xe/pf: Add sysfs controls for VF debug error
0295764d3919 drm/xe/guc: Register VF-accessible registers for error capture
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

total: 1 errors, 0 warnings, 0 checks, 141 lines checked
43e1378ab527 drm/xe/vf: Query and register debug state capture buffer
1d3508922100 drm/xe/guc: Handle debug state capture notifications for VFs
5a88e2491ba5 drm/xe/guc: Allow VF to process error state from captured list
677f53e86735 drm/xe/pf: Enable GuC error state capture for auto-provisioned VFs


