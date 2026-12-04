Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8040606A69A
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:56:35 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D07611300B;
	Fri,  4 Dec 2026 14:56:35 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F9CC113009;
 Fri,  4 Dec 2026 14:56:34 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Enable_GuC_log_and_debug_?=
 =?utf-8?q?error_state_capture_for_VF?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 04 Dec 2026 14:56:34 -0000
Message-ID: <179639619419.42760.15758059215776816127@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
In-Reply-To: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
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

Series: Enable GuC log and debug error state capture for VF
URL   : https://patchwork.freedesktop.org/series/180547/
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
commit f31a53ac78f8bdca81e70b3ce86994eeff03000c
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Date:   Fri Dec 4 20:17:24 2026 +0530

    drm/xe/guc: Process VF GuC error state captures
    
    Process the debug error state capture snapshot received from GuC for a VF.
    Initialize the capture preallocated nodes for VFs and allow coredump
    matching and engine snapshot collection to consume captures reported
    for VF queues.
    
    Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
    Cc: Michał Winiarski <michal.winiarski@intel.com>
    Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
    Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
+ /mt/dim checkpatch a6654a9826252d6fb3e62c97eda441704d6591c1 drm-intel
c8ba5bf54a5b drm/xe/pf: Allow VF access to GuC timestamp registers
7175ac448bf3 drm/xe/vf: Enable VF debug logging only on supported GUC versions
cbc0010d4f3f drm/xe/guc: Add KLV definitions for GuC log and debug state capture
5265a1f785cf drm/xe/pf: Enable VF debug logging only on supported GUC versions
a43c412a424f drm/xe/pf: Enable VF Guc log and debug state capture
3c0e3422d9d6 drm/xe/vf: Query and allocate VF GuC log and debug capture buffers
58ecf538be48 drm/xe/vf: Register VF GuC log and debug state capture buffers
b96ae6aa19b5 drm/xe/vf: Initialize GuC logging buffers during GuC setup
5c9410ad01e5 drm/xe/guc: Register VF-accessible registers for error capture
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
aa46afba42e7 drm/xe/guc: Handle GuC debug state capture notifications for VF
f31a53ac78f8 drm/xe/guc: Process VF GuC error state captures


