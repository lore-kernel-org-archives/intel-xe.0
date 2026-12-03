Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033B1606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 14:58:25 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B777911297E;
	Thu,  3 Dec 2026 14:58:24 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D645E11297E;
 Thu,  3 Dec 2026 14:58:23 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/intel=3A_add_intel-di?=
 =?utf-8?q?splay=2Eko_kernel_module?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 14:58:23 -0000
Message-ID: <179630990387.35279.615186064205428206@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <cover.1796304421.git.jani.nikula@intel.com>
In-Reply-To: <cover.1796304421.git.jani.nikula@intel.com>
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

Series: drm/intel: add intel-display.ko kernel module
URL   : https://patchwork.freedesktop.org/series/180420/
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
commit c5719cbef538adb212b686984b698e582150ab24
Author: Jani Nikula <jani.nikula@intel.com>
Date:   Thu Dec 3 15:31:00 2026 +0200

    drm/xe: remove compat i915 headers
    
    Signed-off-by: Jani Nikula <jani.nikula@intel.com>
+ /mt/dim checkpatch 946545d2d49339d96ce157b5036c3c246dfb5f61 drm-intel
a5c4c1475aba drm/xe: Enable unclaimed register detection on xe for pre-LNL
15950dc5889d drm/i915/de: Nuke driver_is_i915()
5ea3d6ef0021 drm/xe/display: remove xe display kunit tests
-:64: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#64: 
deleted file mode 100644

total: 0 errors, 1 warnings, 0 checks, 35 lines checked
bd0487b7b4b0 drm/intel-display: introduce new kernel module for Intel display
-:242: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#242: 
new file mode 100644

-:250: WARNING:CONFIG_DESCRIPTION: please write a help paragraph that fully describes the config symbol with at least 4 lines
#250: FILE: drivers/gpu/drm/i915/display/Kconfig:4:
+config DRM_INTEL_DISPLAY
+	tristate "Enable display support for i915 and xe drivers"
+	default m
+	help
+	  Display support for i915 and xe drivers.
+
+	  If in doubt, say "M".
+

total: 0 errors, 2 warnings, 0 checks, 1204 lines checked
df08f9a63b89 drm/intel-display: use intel_display for TRACE_SYSTEM
-:7: WARNING:COMMIT_MESSAGE: Missing commit description - Add an appropriate one

total: 0 errors, 1 warnings, 0 checks, 12 lines checked
6f31ada0face drm/i915/display: remove ifdef I915
66b8dd187992 drm/i915/display: highlight the places that still include from i915
c5719cbef538 drm/xe: remove compat i915 headers
-:7: WARNING:COMMIT_MESSAGE: Missing commit description - Add an appropriate one

-:30: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#30: 
deleted file mode 100644

total: 0 errors, 2 warnings, 0 checks, 15 lines checked


