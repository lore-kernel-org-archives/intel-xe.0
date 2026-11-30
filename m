Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35809606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:11 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFBC310F05E;
	Mon, 30 Nov 2026 13:59:10 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AA8810F05E;
 Mon, 30 Nov 2026 13:59:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_mm/hmm=3A_fix_premature_-?=
 =?utf-8?q?EBUSY_in_hmm=5Frange=5Ffault=5Funlocked=5Ftimeout=28=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Nitin Gote" <nitin.r.gote@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 13:59:10 -0000
Message-ID: <179604715036.10781.6482973184440522895@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
In-Reply-To: <20261130143148.2164561-2-nitin.r.gote@intel.com>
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

Series: mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
URL   : https://patchwork.freedesktop.org/series/180014/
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
commit 013f2d3aa91a64904f644e88b98cf66563e8f6c1
Author: Nitin Gote <nitin.r.gote@intel.com>
Date:   Mon Nov 30 20:01:49 2026 +0530

    mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
    
    hmm_range_fault_unlocked_timeout() starts its retry deadline before
    mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
    before calling hmm_range_fault_locked(). Both calls can sleep for a
    long time if another thread is invalidating or holds mmap_lock for
    write. Today, if that sleep is longer than the timeout, we return
    -EBUSY without even trying the fault, although nothing invalidated
    our range.
    
    The open-coded loops that the helper replaced only checked the
    deadline after hmm_range_fault() had actually returned -EBUSY,
    so lock waits never consumed the retry budget.
    
    This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
    one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
    notifier waits for a hung job to time out. Another thread repinning
    its own userptr waits behind it for more than
    HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:
    
      xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
      xe/xe_ioctl-CRITICAL: error: -16 != 0
    
    Keep the retry timeout, but check it only when hmm_range_fault_locked()
    returns -EBUSY with mmap_lock still held, i.e. on a real invalidation
    collision. This restores the behaviour callers had before the
    conversion, and keeps the deadline reset when a fault drops mmap_lock.
    
    Assisted-by: LLM
    Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
    Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
    Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
    Cc: Jason Gunthorpe <jgg@ziepe.ca>
    Cc: Leon Romanovsky <leon@kernel.org>
    Cc: Andrew Morton <akpm@linux-foundation.org>
    Cc: Matthew Brost <matthew.brost@intel.com>
    Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
    Cc: linux-mm@kvack.org
    Cc: dri-devel@lists.freedesktop.org
    Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
+ /mt/dim checkpatch 2f6b228ab2d588b04a942ea8e113b60291ea895b drm-intel
013f2d3aa91a mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
-:33: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#33: 
Assisted-by: LLM

-:33: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#33: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 21 lines checked


