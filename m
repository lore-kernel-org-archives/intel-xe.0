Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F77606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 10:36:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4351510E08B;
	Mon, 30 Nov 2026 10:36:09 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3141D10E08B;
 Mon, 30 Nov 2026 10:36:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Hold_VM_referen?=
 =?utf-8?q?ce_in_preempt_rebind_worker?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 10:36:08 -0000
Message-ID: <179603496819.9626.4472943157067841306@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
In-Reply-To: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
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

Series: drm/xe: Hold VM reference in preempt rebind worker
URL   : https://patchwork.freedesktop.org/series/179998/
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
commit 2ca96d5e88ac1d8809b811c62d36b8b97adc49b8
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>
Date:   Mon Nov 30 15:58:38 2026 +0530

    drm/xe: Hold VM reference in preempt rebind worker
    
    vm_destroy_work_func() runs on a WQ_MEM_RECLAIM workqueue and currently
    flushes vm->preempt.rebind_work, which is queued on the non-reclaim
    rebind_wq. This triggers a workqueue flush dependency warning:
    
      workqueue: WQ_MEM_RECLAIM xe-destroy-wq:vm_destroy_work_func [xe] is flushing !WQ_MEM_RECLAIM xe-ordered-wq:preempt_rebind_work_func [xe]
      WARNING: kernel/workqueue.c:3921 at check_flush_dependency.part.0+0xd9/0x110
    
    Take a VM reference when queuing vm->preempt.rebind_work and drop it
    when preempt_rebind_work_func() exits. Since the VM cannot be destroyed
    while rebind_work is pending or running, drop the redundant flush_work()
    from vm_destroy_work_func().
    
    Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
+ /mt/dim checkpatch 0b5346358f32a8db281b9cb68e953dda79c9c1b0 drm-intel
2ca96d5e88ac drm/xe: Hold VM reference in preempt rebind worker
-:10: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#10: 
  workqueue: WQ_MEM_RECLAIM xe-destroy-wq:vm_destroy_work_func [xe] is flushing !WQ_MEM_RECLAIM xe-ordered-wq:preempt_rebind_work_func [xe]

total: 0 errors, 1 warnings, 0 checks, 52 lines checked


