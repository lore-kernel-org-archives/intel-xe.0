Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18927606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 23:52:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D474310ECE9;
	Mon, 14 Dec 2026 23:52:56 +0000 (UTC)
Received: from 795f4a84a88a (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5937E10ECE9;
 Mon, 14 Dec 2026 23:52:56 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Handle_media_engine_=3C-?=
 =?utf-8?q?=3E_scmi_relationship_more_clearly_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matt Roper" <matthew.d.roper@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 23:52:56 -0000
Message-ID: <179729237636.229.12724660894153584304@795f4a84a88a>
X-Patchwork-Hint: ignore
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
In-Reply-To: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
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

Series: Handle media engine <-> scmi relationship more clearly (rev3)
URL   : https://patchwork.freedesktop.org/series/181065/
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
commit 61b30725b3d6cd334e6bd4ed95f814d0034b6cbb
Author: Matt Roper <matthew.d.roper@intel.com>
Date:   Fri Dec 11 10:40:01 2026 -0800

    drm/xe: Assign media engine logical IDs by SCMI
    
    Media engine multi-lrc operation (i.e., parallel exec_queues with
    width > 1) requires that the engines involved be logically contiguous.
    Apparently there's also a requirement (undocumented?) that the engines
    come from separate SCMIs.  Xe's current assigns logical IDs in a
    depth-first manner; change this assignment to a breadth-first assignment
    so that consecutive logical IDs are more likely to be suitable partners
    for multi-lrc execution.
    
    Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
    Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
+ /mt/dim checkpatch 2adb902e67553993bad547b974bdb8c868554055 drm-intel
f9760993a8c6 drm/xe: Track # of media engines per SCMI in IP descriptor
cedab2a9be4c drm/xe/oa: Assign OAM unit according to SCMI
cbc606355d70 drm/xe/gt_idle: Don't hardcode SCMI engines
8c604ba1783c drm/xe/mcr: Determine OADDRM steering from first engine's SCMI
61b30725b3d6 drm/xe: Assign media engine logical IDs by SCMI
-:54: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'gt' - possible side-effects?
#54: FILE: drivers/gpu/drm/xe/xe_hw_engine.c:774:
+#define SETUP_MEDIA_LOGICAL_ORDER(gt, type, num_per_scmi) \
+	__setup_media_logical_order(gt, XE_HW_ENGINE_##type##_MASK, \
+				    type##_INSTANCES(gt), \
+				    num_per_scmi)

total: 0 errors, 0 warnings, 1 checks, 59 lines checked


