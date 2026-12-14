Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB75606A32C
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 19:34:51 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6453010EC51;
	Mon, 14 Dec 2026 19:34:51 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E07910EC43;
 Mon, 14 Dec 2026 19:34:51 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm=2C_i915_=26_xe=3A_rem?=
 =?utf-8?q?ove_local_Makefile_header_tests?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 19:34:51 -0000
Message-ID: <179727689104.10661.9716390160896837270@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <cover.1797275828.git.jani.nikula@intel.com>
In-Reply-To: <cover.1797275828.git.jani.nikula@intel.com>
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

Series: drm, i915 & xe: remove local Makefile header tests
URL   : https://patchwork.freedesktop.org/series/181559/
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
commit aee1062c4f80a4992ef010de0ca95f6a17bb293d
Author: Jani Nikula <jani.nikula@intel.com>
Date:   Mon Dec 14 21:22:25 2026 +0200

    drm: remove local Makefile header test and Kconfig
    
    Since commit 26d665bef44f ("kbuild: add header check facility as a
    manually run static analyzer"), there's no need to carry local Makefile
    hacks to run header checks. Remove them, along with the DRM_HEADER_TEST
    kconfig option, and the recursion into include/drm/Makefile. Linus added
    the depends on BROKEN to the DRM_HEADER_TEST due to the generated
    dependency tracking files.
    
    For the same effect, run:
    
    $ make HEADER_CHECK="$(find drivers/gpu/drm -maxdepth 1 -type f -name '*.h') drivers/gpu/drm/display include/drm" headercheck
    
    The upside is that the above is generic and part of the kbuild
    Makefiles. The downside is that you have to run it separately, as it's
    not part of the regular build.
    
    Cc: Nathan Chancellor <nathan@kernel.org>
    Cc: Nicolas Schier <nsc@kernel.org>
    Cc: linux-kbuild@vger.kernel.org
    Signed-off-by: Jani Nikula <jani.nikula@intel.com>
+ /mt/dim checkpatch a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f drm-intel
2e2613262bd6 drm/i915: remove local Makefile header test
-:12: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#12: 
$ make HEADER_CHECK="$(find drivers/gpu/drm/i915/ -type f -name '*.h' -not -name 'intel_vbt_defs.h')" headercheck

-:28: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#28: 
deleted file mode 100644

total: 0 errors, 2 warnings, 0 checks, 3 lines checked
ec04191f6775 drm/xe: remove local Makefile header test
-:12: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#12: 
$ make HEADER_CHECK="$(find drivers/gpu/drm/xe/ -type f -name '*.h' -not -name 'xe_rtp_helpers.h')" headercheck

total: 0 errors, 1 warnings, 0 checks, 8 lines checked
aee1062c4f80 drm: remove local Makefile header test and Kconfig
-:15: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#15: 
$ make HEADER_CHECK="$(find drivers/gpu/drm -maxdepth 1 -type f -name '*.h') drivers/gpu/drm/display include/drm" headercheck

-:84: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#84: 
deleted file mode 100644

total: 0 errors, 2 warnings, 0 checks, 23 lines checked


