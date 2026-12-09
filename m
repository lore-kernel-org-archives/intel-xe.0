Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A027606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:14:27 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0297D10FF8B;
	Wed,  9 Dec 2026 02:14:27 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D57910FF89;
 Wed,  9 Dec 2026 02:14:26 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_FD_close_cleanup_for_XE_?=
 =?utf-8?q?=28rev7=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Daniel Charles" <daniel.charles@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 02:14:26 -0000
Message-ID: <179678246616.7924.14669973929861338212@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261209015854.144585-1-daniel.charles@intel.com>
In-Reply-To: <20261209015854.144585-1-daniel.charles@intel.com>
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

Series: FD close cleanup for XE (rev7)
URL   : https://patchwork.freedesktop.org/series/175996/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
25040e3654c74c4727bd167bb14eb5499593d6b0
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 881265ecaf228d5404a14a54019d5616f46480e3
Author: Daniel Charles <daniel.charles@intel.com>
Date:   Tue Dec 8 17:58:54 2026 -0800

    drm/xe: Synchronously wait for queue kill on FD close
    
    The early KILL message disables GuC scheduling outside the serialized
    TDR path, but xe_file_close() does not wait for it to complete before
    dropping queue references. GuC may still schedule contexts whose page
    tables are being torn down, producing CAT errors and engine resets.
    
    Split FD close teardown into two passes: first kill every queue so all
    KILL messages are queued in parallel, then call the new
    xe_exec_queue_kill_sync() and drop the reference for each queue.
    
    The GuC backend implementation waits, with a timeout, for scheduling to
    be disabled with no pending enable/disable. The wait also completes when
    GuC submission is stopped, VF recovery is in progress, or the queue is
    wedged. If GuC does not respond within the timeout, a GT reset is
    triggered to stop GuC scheduling.
    
    The kill_sync waiters use a dedicated kill_wq instead of sharing ct.wq
    with other GuC waiters. SCHED_DONE handling wakes kill_wq after updating
    scheduling state; submission stop, wedge and VF migration recovery also
    wake it when there are sleepers. The existing ct.wq wakeups are retained
    for their other users, including after a scheduling-disable response.
    
    v2:
     - Bound the wait with a timeout, GT reset on timeout (Sashiko, Matt B)
     - Drop the flush_work() loop (Matt B)
     - Use xe_assert() for the killed-queue check (Matt B)
     - Merge the put loop into the kill_sync loop (Matt B)
    v3:
     - Wait on a dedicated kill_wq instead of waking ct.wq on every
       scheduling-disable SCHED_DONE (CI)
    
    v7:
     - Update the waitqueue description for existing ct.wq wakeups.
    
    Assisted-by: LLM
    Signed-off-by: Daniel Charles <daniel.charles@intel.com>
+ /mt/dim checkpatch 9a127e5ca2e96a49838dc1ee8fd35f65976f4a97 drm-intel
5044ff669d05 drm/xe: Read scheduler message opcode under lock
-:12: WARNING:BAD_STABLE_ADDRESS_STYLE: Invalid email format for stable: 'stable <stable@kernel.org>', prefer 'stable@kernel.org'
#12: 
Cc: stable <stable@kernel.org>

total: 0 errors, 1 warnings, 0 checks, 65 lines checked
77601c72ac73 drm/xe: Disable scheduling early on FD close to avoid CAT error cascade
-:33: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#33: 
Assisted-by: LLM

-:33: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#33: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 125 lines checked
881265ecaf22 drm/xe: Synchronously wait for queue kill on FD close
-:39: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#39: 
Assisted-by: LLM

-:39: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#39: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 169 lines checked


