Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DC1606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 18:37:15 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1556710E9BA;
	Wed,  9 Dec 2026 18:37:15 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5628F10E9BA;
 Wed,  9 Dec 2026 18:37:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/guc=3A_Fix_engine_?=
 =?utf-8?q?activity_counters_across_VF_mode_switches_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Marcin Bernatowicz" <marcin.bernatowicz@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 18:37:14 -0000
Message-ID: <179684143434.2091.12596194879118988221@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261209141748.3248864-1-marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261209141748.3248864-1-marcin.bernatowicz@linux.intel.com>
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

Series: drm/xe/guc: Fix engine activity counters across VF mode switches (rev2)
URL   : https://patchwork.freedesktop.org/series/180974/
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
commit 6873cc261675852fc7fadd7eb8ca50f65693b14f
Author: Marcin Bernatowicz <marcin.bernatowicz@intel.com>
Date:   Wed Dec 9 15:17:45 2026 +0100

    drm/xe/guc: Test engine activity source selection and cache reset
    
    Add KUnit tests for the per-source engine activity caches:
    
     - the cache and buffer are selected together: the device source is
       used only for function 0 with no function buffer registered, the
       function source otherwise, and switching back restores the untouched
       device cache;
     - a VF without an entry in the function buffer is not read from it,
       also when only some of the VFs are enabled;
     - registering a function buffer resets the raw caches of all functions
       (cached GuC records, change numbers, running state, quanta remainder),
       keeps the accumulated totals monotonic including the in-flight
       estimate already reported, and leaves the device cache alone, so a
       recycled change number cannot hide an update of the new buffer.
    
    Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@intel.com>
    Cc: Riana Tauro <riana.tauro@intel.com>
    Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
+ /mt/dim checkpatch b841fa3ee2ecdcd28da10327e886c22058464112 drm-intel
5987e744dd0c drm/xe/guc: Serialize engine activity reads with function buffer changes
7b4c49d17098 drm/xe/guc: Use separate engine activity caches per counter source
6873cc261675 drm/xe/guc: Test engine activity source selection and cache reset
-:26: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#26: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 141 lines checked


