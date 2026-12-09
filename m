Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3D4606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWPHrxBt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAB2810E66E;
	Wed,  9 Dec 2026 02:30:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E1EF10E66E
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 02:30:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5DAB4601F1;
 Wed,  9 Dec 2026 02:30:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4641F0092B;
 Wed,  9 Dec 2026 02:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796783436;
 bh=fpgtv+hWhe1yWvLB+tArKRJkuklvGh2hakM2mKOMsjc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PWPHrxBt0cR9aJiqQWx5isrFWPIKEYEVn9OIcynWeM9OHDmPUvDkUS3Rhudet1t4c
 8bjDeaLP4r4IrKrvg5m1FGvWIr5pkD4u4e/2Xe/813q0AlHvHBZYHG9oWjcHVRzokc
 lsQHCFGp5SMxvN2+uI67M0naI+7oX06v4YmFJB3hM08zgMvGzgoQQVX52AQgpfvnHQ
 r128hxBWIIuUj1e8atUY9XH9woxn3hl6mOVu4vwrURu3G+Srrt5gmrwtjhe5eBqNFH
 PCAH4uepUFha4ve6iY5CmJV8Yxwv9Ghd13BWcZZkoHGe+l2AO5udZ0BWB0VPP+9Ttp
 zXviYd7zAIp0Q==
Message-ID: <sashiko-outbox-257891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] drm/xe: Synchronously wait for queue kill on FD
 close
To: "Daniel Charles" <daniel.charles@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209015854.144585-4-daniel.charles@intel.com>
References: <20261209015854.144585-1-daniel.charles@intel.com>
 <20261209015854.144585-4-daniel.charles@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:30:35 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/xe: kill_sync() races with clear-before-set in
  disable_scheduling()
- [High] drm/xe: kill_sync() can return before in-flight run_job/resume
  enables GuC
- [High] drm/xe: guc_exec_queue_kill_sync() times out after VF migration
  recovery
- [High] drm/xe: killing a multi-queue secondary disables the live
  primary queue
- [High] drm/xe: guc_exec_queue_kill_sync() returns before pending GT
  reset halts GPU
- [Medium] drm/xe: fixed 5s kill_sync() timeout ignores
  preempt_timeout_us on suspend
- [Medium] drm/xe: missing vf_recovery and wedge guards in
  guc_exec_queue_kill_sync()
- [Medium] drm/xe: guc_exec_queue_kill_sync() exits early during VF
  migration recovery
- [Medium] drm/xe: missing unplug check in guc_exec_queue_kill_sync()
- [Medium] drm/xe: missing release-acquire on
  submission_state.initialized for kill_wq
- [Medium] drm/xe: spurious and GT-wide kill_wq broadcast wakeups in
  handle_sched_done()
- [Low] drm/xe: redundant kill_wq contradicts kerneldoc and adds
  spurious wakeups
--

commit e3640489da8086504ca44ac8221773cdf941f1fb
Author: Daniel Charles <daniel.charles@intel.com>

drm/xe: Synchronously wait for queue kill on FD close

This patch splits FD close teardown into two passes so all exec queues are
killed in parallel before waiting for GuC scheduling to stop via a new
xe_exec_queue_kill_sync() callback backed by a dedicated kill_wq wait queue.

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index 0f3309c7a3f1a..9a8c13180db69 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -196,8 +196,13 @@ static void xe_file_close(struct drm_device *dev, st=
ruct drm_file *file)
>  		if (q->vm && q->hwe->hw_engine_group)
>  			xe_hw_engine_group_del_exec_queue(q->hwe->hw_engine_group, q);
>  		xe_exec_queue_kill(q);
> +	}
> +
> +	xa_for_each(&xef->exec_queue.xa, idx, q) {
> +		xe_exec_queue_kill_sync(q);
>  		xe_exec_queue_put(q);
>  	}
> +
>  	xa_for_each(&xef->vm.xa, idx, vm)
>  		xe_vm_close_and_put(vm);

[Severity: High]
Can killing a multi-queue secondary queue here (or in
xe_exec_queue_destroy_ioctl()) disable a still-live primary queue?

Deferring xe_exec_queue_put() to the second loop leaves q->refcount non-zero
when STATIC_MSG_KILL runs, exposing __guc_exec_queue_process_msg_kill() from
commit "drm/xe: Disable scheduling early on FD close to avoid CAT error
cascade".  That handler resolves primary =3D xe_exec_queue_multi_queue_prim=
ary(q)
unconditionally and calls disable_scheduling(primary, true) even when only a
secondary was killed.

That overwrites the live primary's preemption timeout to 1 us, trips the
!exec_queue_pending_disable(q) assertion in guc_exec_queue_run_job(), and
causes submit_exec_queue() to send GUC_CONTEXT_ENABLE while
GUC_CONTEXT_DISABLE is still pending.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_=
gt_sriov_vf.c
> index f28af714e7849..3241a7e261005 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -981,6 +981,7 @@ static void vf_start_migration_recovery(struct xe_gt =
*gt)
>  		smp_wmb();	/* Ensure above writes visible before wake */
> =20
>  		xe_guc_ct_wake_waiters(&gt->uc.guc.ct);
> +		xe_guc_submit_wake_kill_waiters(&gt->uc.guc);

[Severity: Medium]
Should VF migration recovery wake guc_exec_queue_kill_sync() and let it exit
early via vf_recovery(guc)?

Unlike a GT reset or device wedge, VF migration preserves GuC contexts and
vf_post_migration_recovery() resumes them via GUC_ACTION_VF2GUC_RESFIX_DONE
before vf_post_migration_kickstart() unpauses schedulers to run CLEANUP or
TDR.  If xe_file_close() exits kill_sync early on a long-running VM,
xe_vm_close() does not wait on job fences or CT TLB invalidations (which
return -ECANCELED during recovery) and frees the page tables before
RESFIX_DONE, letting GuC schedule the migrated context against freed memory.

Note that waiting across VF recovery also requires replaying KILL on unpause
so idle killed queues do not time out once recovery finishes.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 6c938aa4e1545..bf220b98c26fc 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -326,6 +326,7 @@ int xe_guc_submit_init(struct xe_guc *guc)
>  	gt->exec_queue_ops =3D &guc_exec_queue_ops;
> =20
>  	xa_init(&guc->submission_state.exec_queue_lookup);
> +	init_waitqueue_head(&guc->submission_state.kill_wq);
> =20
>  	primelockdep(guc);
> =20
> @@ -560,6 +561,26 @@ static bool vf_recovery(struct xe_guc *guc)
>  	return xe_gt_recovery_pending(guc_to_gt(guc));
>  }
> =20
> +static void guc_wake_kill_waiters(struct xe_guc *guc)
> +{
> +	/* wq_has_sleeper() implies a full barrier, pairing with the waiter */
> +	if (wq_has_sleeper(&guc->submission_state.kill_wq))
> +		wake_up_all(&guc->submission_state.kill_wq);
> +}
> +
> +/**
> + * xe_guc_submit_wake_kill_waiters() - Wake exec queue kill_sync waiters
> + * @guc: the &xe_guc
> + *
> + * Wake any exec queue kill_sync waiters so they re-evaluate their wait
> + * condition, e.g. after VF migration recovery has started.
> + */
> +void xe_guc_submit_wake_kill_waiters(struct xe_guc *guc)
> +{
> +	if (guc->submission_state.initialized)
> +		guc_wake_kill_waiters(guc);
> +}

[Severity: Medium]
Does xe_guc_submit_wake_kill_waiters() need acquire-release ordering on
guc->submission_state.initialized?

During VF probe, xe_irq_install() and xe_memirq_init_guc() run before
xe_guc_submit_init(), so vf_mem_irq_handler() can invoke
vf_start_migration_recovery() -> xe_guc_submit_wake_kill_waiters() in
hardirq context concurrently with xe_guc_submit_init().  When CONFIG_LOCKDEP
is disabled, primelockdep() is a no-op and there is no release barrier
between init_waitqueue_head(&guc->submission_state.kill_wq) and
guc->submission_state.initialized =3D true.

On weakly ordered architectures, the IRQ handler can observe
initialized =3D=3D true while kill_wq.head.next is still NULL, making
waitqueue_active() return true and crashing in __wake_up_common().  Using
smp_store_release() and smp_load_acquire() on initialized (or initializing
kill_wq before xe_irq_install()) would close this race.

[ ... ]

> @@ -2347,6 +2369,28 @@ static void guc_exec_queue_kill(struct xe_exec_que=
ue *q)
>  	xe_guc_exec_queue_trigger_cleanup(q);
>  }
> =20
> +static void guc_exec_queue_kill_sync(struct xe_exec_queue *q)
> +{
> +	struct xe_exec_queue *primary =3D xe_exec_queue_multi_queue_primary(q);
> +	struct xe_guc *guc =3D exec_queue_to_guc(primary);
> +	long ret;
> +
> +	xe_assert(guc_to_xe(guc), exec_queue_killed(q));
> +
> +	ret =3D wait_event_timeout(guc->submission_state.kill_wq,
> +				 (!exec_queue_enabled(primary) &&
> +				  !exec_queue_pending_disable(primary) &&
> +				  !exec_queue_pending_enable(primary)) ||
> +				 xe_guc_read_stopped(guc) ||
> +				 vf_recovery(guc) ||
> +				 exec_queue_wedged(primary), HZ * 5);

[Severity: High]
Can guc_exec_queue_kill_sync() return prematurely during the window between
clear_exec_queue_enabled() and set_exec_queue_pending_disable()?

Both disable_scheduling() and disable_scheduling_deregister() clear
EXEC_QUEUE_STATE_ENABLED before setting EXEC_QUEUE_STATE_PENDING_DISABLE:

CPU0 (xe_file_close)                CPU1 (submit_wq)
xe_exec_queue_kill(q)
guc_exec_queue_kill_sync(q)
                                    disable_scheduling(primary, true)
                                      clear_exec_queue_enabled(primary)
  wait_event_timeout() sees all 3
    scheduling bits 0               <-- premature return
  xe_vm_close_and_put(vm)             set_exec_queue_pending_disable(primar=
y)
    xe_vm_pt_destroy(vm)              xe_guc_ct_send(GUC_CONTEXT_DISABLE)

This lets xe_file_close() tear down VM page tables before GuC has even been
sent GUC_CONTEXT_DISABLE, reproducing the CAT errors and engine resets (and
on LR preempt-fence VMs, xe_exec_queue_kill() already signals q->lr.pfence
with -ENOENT).  Setting PENDING_DISABLE before clearing ENABLED and testing
all three bits in one atomic_read() would avoid the transient all-zero stat=
e.

[Severity: High]
Can guc_exec_queue_kill_sync() also return while an in-flight
guc_exec_queue_run_job() or __guc_exec_queue_process_msg_resume() is about
to enable scheduling?

guc_exec_queue_run_job() checks exec_queue_killed() only once before
register_exec_queue() and emit_job(), and submit_exec_queue() never
re-checks it before sending GUC_CONTEXT_ENABLE:

CPU0 (xe_file_close)                CPU1 (submit_wq)
                                    guc_exec_queue_run_job(job)
                                      checks !killed (still false)
                                      register_exec_queue() ...
xe_exec_queue_kill(q)
  queues STATIC_MSG_KILL
guc_exec_queue_kill_sync(q)
  all 3 scheduling bits are 0       <-- returns before KILL runs
xe_vm_close_and_put(vm)
  xe_vm_pt_destroy(vm)
                                      submit_exec_queue(q, job)
                                        send GUC_CONTEXT_ENABLE

Because submit_wq is ordered, STATIC_MSG_KILL sits behind the active run_job
or RESUME item while all three scheduling bits are still 0, allowing page
tables to be destroyed before GuC enables the context.

[Severity: High]
Will guc_exec_queue_kill_sync() time out after VF migration recovery
completes on an idle, previously enabled queue?

If VF migration starts between xe_exec_queue_kill() and
xe_exec_queue_kill_sync(), __guc_exec_queue_process_msg_kill() drops
STATIC_MSG_KILL on vf_recovery(guc) (or
guc_exec_queue_revert_pending_state_change() reverts PENDING_DISABLE back to
EXEC_QUEUE_STATE_ENABLED without marking a KILL replay).  When recovery
finishes, guc_exec_queue_unpause() has no KILL replay and
xe_guc_exec_queue_trigger_cleanup() is a no-op with an empty pending_list.

guc_exec_queue_kill_sync() then stalls for 5 seconds per affected queue,
triggers a spurious GT reset, and returns with the queue still enabled.

[Severity: Medium]
What happens if xe_file_close() runs after drm_dev_unplug() in
xe_device_remove() and before devres_release_all() runs guc_submit_fini()?

Once dev->unplugged is set, __guc_exec_queue_process_msg_kill() returns
early on !bound and guc_exec_queue_timedout_job() returns early on
!drm_dev_enter(), leaving EXEC_QUEUE_STATE_ENABLED set with no kill_wq
wakeup.  If xe_bo_pci_dev_remove_all() takes 5 seconds or more,
guc_exec_queue_kill_sync() times out and calls xe_gt_reset_async(q->gt) on
the unplugged device, where gt_reset_worker() runs MMIO forcewake and
do_gt_reset() without checking drm_dev_enter().  Checking
drm_dev_is_unplugged() here and waking kill_wq after drm_dev_unplug() would
avoid this.

[Severity: High]
Is it safe for guc_exec_queue_kill_sync() to return as soon as
xe_guc_read_stopped(guc) is set or xe_gt_reset_async() is queued, without
waiting for do_gt_reset() to halt the GPU?

guc_submit_reset_prepare() sets submission_state.stopped and wakes kill_wq
before gt->reset.worker even runs.  For long-running and fault-mode VMs,
xe_vm_resv(vm) holds no unsignaled job or preempt fences after
xe_exec_queue_kill(), so xe_file_close() immediately runs xe_pt_clear() and
xe_vm_pt_destroy() to free page-table and user BO backing memory while the
un-reset GPU is still executing the context, causing GPU DMA use-after-free
and CAT/IOMMU faults.  Waiting for the reset (for example via
xe_gt_wait_for_reset() or xe_guc_submit_reset_wait()) would ensure hardware
execution has stopped before VM teardown.

> +	if (!ret) {
> +		xe_gt_warn(q->gt, "Queue kill failed to respond, guc_id=3D%d\n",
> +			   primary->guc->id);
> +		xe_gt_reset_async(q->gt);
> +	}
> +}

[Severity: Medium]
Is a hardcoded HZ * 5 timeout sufficient when a SUSPEND message is already
in flight on submit_wq?

__guc_exec_queue_process_msg_suspend() can sleep for up to
q->vm->preempt.min_run_period_ms and then calls disable_scheduling(q, false=
),
which honors q->sched_props.preempt_timeout_us (configurable up to 10
seconds via sysfs).  When their sum exceeds 5 seconds,
guc_exec_queue_kill_sync() times out spuriously and triggers a GT reset
disrupting unrelated workloads.  Accounting for both values as
guc_exec_queue_wait_suspend_done() does would avoid false timeouts.

[Severity: Medium]
Should this timeout path guard xe_gt_reset_async() with !vf_recovery(guc)
and !exec_queue_wedged(primary)?

If vf_recovery(guc) becomes true right at timeout, xe_gt_reset_async() calls
xe_guc_submit_reset_prepare(), which hits xe_gt_WARN_ON(guc_to_gt(guc),
vf_recovery(guc)) and returns 0 without setting submission_state.stopped.
xe_gt_reset_async() then queues gt->reset.worker with stopped =3D=3D 0, tri=
pping
the stopped =3D=3D 1 assertions in xe_guc_submit_stop()/xe_guc_submit_start=
()
and underflowing stopped to -1.

Similarly, if exec_queue_wedged(primary) is set in no-reset wedge mode at
timeout, xe_gt_reset_async() sets stopped =3D 1 before gt_reset_worker() ex=
its
early on xe_wedged(), leaving submission_state.stopped stuck at 1.

[ ... ]

> @@ -3482,6 +3528,7 @@ static void handle_sched_done(struct xe_guc *guc, s=
truct xe_exec_queue *q,
>  		clear_exec_queue_pending_enable(q);
>  		smp_wmb();
>  		wake_up_all(&guc->ct.wq);
> +		guc_wake_kill_waiters(guc);
>  	} else {
>  		bool was_pending;
> =20
> @@ -3527,6 +3574,7 @@ static void handle_sched_done(struct xe_guc *guc, s=
truct xe_exec_queue *q,
>  		 */
>  		smp_wmb();
>  		wake_up_all(&guc->ct.wq);
> +		guc_wake_kill_waiters(guc);
>  	}
>  }

[Severity: Medium]
Does calling guc_wake_kill_waiters() unconditionally in both branches of
handle_sched_done() cause spurious wakeups and lock contention under
ct->lock?

In the runnable_state =3D=3D 1 branch, EXEC_QUEUE_STATE_ENABLED remains set=
 so
guc_exec_queue_kill_sync()'s wait condition cannot become true; every enable
G2H while any FD is closing triggers a spurious broadcast wakeup of kill_wq.
In the runnable_state =3D=3D 0 branch, broadcasting wake_up_all() on a sing=
le
GT-wide kill_wq for every disable G2H (including non-killed LR suspends and
secondary queues) wakes all M concurrently closing processes while ct->lock
is held by receive_g2h(), causing O(M^2 * K) wakeups and kill_wq.lock
contention that stalls GT CT traffic.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_types.h b/drivers/gpu/drm/xe/xe_gu=
c_types.h
> index 6da43691e54c5..0f8d1a5e3aea7 100644
> --- a/drivers/gpu/drm/xe/xe_guc_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_types.h
> @@ -93,6 +93,12 @@ struct xe_guc {
>  		atomic_t reset_blocked;
>  		/** @submission_state.lock: protects submission state */
>  		struct mutex lock;
> +		/**
> +		 * @submission_state.kill_wq: wait queue for exec queue kill_sync
> +		 * waiters, kept separate from &xe_guc_ct.wq so that waking them
> +		 * from the G2H handler does not wake every CT waiter.
> +		 */
> +		wait_queue_head_t kill_wq;

[Severity: Low]
As reported by Matthew Brost on v3 [1], is a dedicated kill_wq needed here
instead of reusing guc->ct.wq?

The kerneldoc comment says kill_wq is kept separate so waking kill_sync
waiters from the G2H handler does not wake every CT waiter, but
handle_sched_done() still unconditionally calls wake_up_all(&guc->ct.wq)
immediately before guc_wake_kill_waiters(guc) in both branches (as do
guc_submit_reset_prepare() and vf_start_migration_recovery()).  Every other
scheduling-state waiter in xe_guc_submit.c waits on guc->ct.wq, and
xe_gt_wedge_declare() already wakes guc->ct.wq via
guc_submit_reset_prepare().

[1] https://lore.kernel.org/r/atJPKWl8hPAfPm3k@gsse-cloud1.jf.intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209015854.1445=
85-1-daniel.charles@intel.com?part=3D3
