Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC21606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 03:03:18 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0E4510E15F;
	Wed, 16 Dec 2026 03:03:17 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 102F910E15F;
 Wed, 16 Dec 2026 03:03:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/guc=3A_Fix_crash_d?=
 =?utf-8?q?ump_chunk_overrun_and_lower_chunk_size?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ryan Neph" <ryanneph@google.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 03:03:16 -0000
Message-ID: <179739019606.6610.11049730388039856372@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
In-Reply-To: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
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

Series: drm/xe/guc: Fix crash dump chunk overrun and lower chunk size
URL   : https://patchwork.freedesktop.org/series/181736/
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
commit 5b384d989f0588899c57fe6d96d2139e777f7243
Author: Ryan Neph <ryanneph@google.com>
Date:   Tue Dec 15 18:56:12 2026 -0800

    drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB
    
    xe_guc_log_snapshot_alloc() allocates GuC log snapshot buffers in
    GUC_LOG_CHUNK_SIZE (SZ_2M) chunks. During GPU hang devcoredump capture,
    this runs in atomic context (GFP_ATOMIC), where order-9 (2 MiB)
    contiguous allocations frequently fail under memory fragmentation
    because direct reclaim and compaction cannot run, resulting in lost GuC
    logs in devcoredumps.
    
    Reduce GUC_LOG_CHUNK_SIZE to SZ_16K, keeping each chunk buffer and the
    snapshot->copy pointer array below PAGE_ALLOC_COSTLY_ORDER (order-3).
    
    Add compile-time assertions ensuring GUC_LOG_CHUNK_SIZE remains large
    enough for the 4 KiB GuC log state header read from snapshot->copy[0]
    and stays below PAGE_ALLOC_COSTLY_ORDER. Also pass __GFP_RETRY_MAYFAIL
    for non-atomic GFP_KERNEL snapshot allocations so diagnostic log
    capture avoids invoking the OOM killer under severe memory pressure.
    
    Fixes: d8ce1a977226 ("drm/xe/guc: Use a two stage dump for GuC logs and add more info")
    Assisted-by: Gemini
    Signed-off-by: Ryan Neph <ryanneph@google.com>
+ /mt/dim checkpatch 6704e6d33f95290217f94b141319a9c80ae4d01d drm-intel
934dab6b8906 drm/xe/guc: Fix chunk boundary overrun in crash dump check
-:24: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#24: 
Assisted-by: Gemini

-:24: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'Gemini'
#24: 
Assisted-by: Gemini

total: 1 errors, 1 warnings, 0 checks, 90 lines checked
20ff8b24bfdf drm/xe/tests: Add KUnit tests for GuC log crash dump
-:16: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#16: 
Assisted-by: Gemini

-:16: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'Gemini'
#16: 
Assisted-by: Gemini

-:20: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#20: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 206 lines checked
5b384d989f05 drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB
-:23: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#23: 
Assisted-by: Gemini

-:23: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'Gemini'
#23: 
Assisted-by: Gemini

total: 1 errors, 1 warnings, 0 checks, 57 lines checked


