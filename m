Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2560C606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 20:26:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAC021133C4;
	Thu, 17 Dec 2026 20:26:41 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F00DC1133AA;
 Thu, 17 Dec 2026 20:26:39 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/intel=3A_add_intel-di?=
 =?utf-8?q?splay=2Eko_kernel_module_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 20:26:39 -0000
Message-ID: <179753919997.24705.9459793470005349802@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <cover.1797528775.git.jani.nikula@intel.com>
In-Reply-To: <cover.1797528775.git.jani.nikula@intel.com>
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

Series: drm/intel: add intel-display.ko kernel module (rev3)
URL   : https://patchwork.freedesktop.org/series/180420/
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
commit 12f47c5b15fc3cbbecd2ae3fd32a0416df68817a
Author: Jani Nikula <jani.nikula@intel.com>
Date:   Thu Dec 17 19:36:16 2026 +0200

    drm/i915/display: remove ifdef I915
    
    Now that all the display files are built into the intel-display.ko
    module, remove the ifdef I915.
    
    $ unifdef -m -D I915 $(git ls-files -- drivers/gpu/drm/i915/display/)
    
    Signed-off-by: Jani Nikula <jani.nikula@intel.com>
+ /mt/dim checkpatch e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1 drm-intel
53c05ef0a836 drm/xe/display: remove xe display kunit tests
-:61: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#61: 
deleted file mode 100644

total: 0 errors, 1 warnings, 0 checks, 38 lines checked
4106c9ac6fbd drm: Add Kconfig.transitional for transitional Kconfig symbols
-:27: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#27: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 15 lines checked
822cbd2e73fc drm/intel-display: introduce new kernel module for Intel display
-:388: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#388: 
new file mode 100644

-:428: WARNING:EMBEDDED_FILENAME: It's generally not useful to have the filename in the file
#428: FILE: drivers/gpu/drm/i915/display/Kconfig:36:
+	source "drivers/gpu/drm/i915/display/Kconfig.debug"

total: 0 errors, 2 warnings, 0 checks, 1455 lines checked
12f47c5b15fc drm/i915/display: remove ifdef I915


