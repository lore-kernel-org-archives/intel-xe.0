Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D426606A69C
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:33 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1614A1122DE;
	Wed,  9 Dec 2026 14:20:33 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DC4B1122DE;
 Wed,  9 Dec 2026 14:20:32 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_series_starting_with_=5B1?=
 =?utf-8?q?/2=5D_drm/i915=3A_add_shared_register_definition_file_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 14:20:32 -0000
Message-ID: <179682603205.431.16048074597522842823@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261209105209.1546943-1-jani.nikula@intel.com>
In-Reply-To: <20261209105209.1546943-1-jani.nikula@intel.com>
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

Series: series starting with [1/2] drm/i915: add shared register definition file (rev2)
URL   : https://patchwork.freedesktop.org/series/180975/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
c593932d3e7102ad0c425e48a633ca82ece28500
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 961cd0f85e0d34af6ac569d9e7180f8679a40f23
Author: Jani Nikula <jani.nikula@intel.com>
Date:   Wed Dec 9 13:08:05 2026 +0200

    drm/xe: remove final compat i915 header
    
    Now that the last compat header user has been removed, remove the final
    i915_reg_defs.h compat header, and all references to the subdirectory.
    
    This is a small victory in the long saga of making display independent
    of the i915 and xe core drivers. Yay! \o/
    
    v2: Also remove compat-i915-headers from MAINTAINERS (Sashiko)
    
    Signed-off-by: Jani Nikula <jani.nikula@intel.com>
+ /mt/dim checkpatch b841fa3ee2ecdcd28da10327e886c22058464112 drm-intel
a4c8987d6c70 drm/i915: add shared register definition file
-:33: WARNING:NEW_TYPEDEFS: do not add new typedefs
#33: FILE: drivers/gpu/drm/i915/display/intel_display_reg_defs.h:14:
+typedef __intel_reg_t intel_reg_t;

-:53: WARNING:NEW_TYPEDEFS: do not add new typedefs
#53: FILE: drivers/gpu/drm/i915/i915_reg_defs.h:14:
+typedef __intel_reg_t i915_reg_t;

-:58: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#58: 
new file mode 100644

-:71: WARNING:NEW_TYPEDEFS: do not add new typedefs
#71: FILE: include/drm/intel/reg_type.h:9:
+typedef struct {

total: 0 errors, 4 warnings, 0 checks, 44 lines checked
961cd0f85e0d drm/xe: remove final compat i915 header
-:50: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#50: 
deleted file mode 100644

total: 0 errors, 1 warnings, 0 checks, 22 lines checked


