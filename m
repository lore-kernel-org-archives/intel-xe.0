Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BA4606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYUVFmWb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A6A810E14F;
	Wed,  9 Dec 2026 02:28:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC3CA10E14F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 02:28:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 69FE1433BB;
 Wed,  9 Dec 2026 02:28:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B87C1F00936;
 Wed,  9 Dec 2026 02:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796783286;
 bh=4X6V+T5DFv2RiHpMm9XTDtfGrpl+2jKA2Dg1fZwEKAY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eYUVFmWbfu1A0d21ujUUQdcLMudDsHQ8SDJi1IOoZiZ+YZqTT9BF2Rd4Z7Ar3Cu6f
 x6K1F1fqoj26SPFmThLql6t6Lri6afn2buGuojKvaZlOCiY6kJJxFYAMlthdYQTmDa
 e628uAx2JPinuJ0XgsQsAkqgbtgMZscS1EaI/stuAA9Qzwqub7zRFau7Qs1UYkQytM
 3czpp4mxF89mM4rTtHHwHeNQn+rUl6i/rOrTQCAtCKjywR3DzJkMm/I1qe6GsAME1D
 HuK1GhCIh1QZl4He+QIwQG5Sp6YSR9nCNywZ3FEhapfXz92o3AzXGA1eNsOyfp7obP
 sVGlySQr0aZqQ==
Message-ID: <sashiko-outbox-257888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] drm/xe: Disable scheduling early on FD close to
 avoid CAT error cascade
To: "Daniel Charles" <daniel.charles@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209015854.144585-3-daniel.charles@intel.com>
References: <20261209015854.144585-1-daniel.charles@intel.com>
 <20261209015854.144585-3-daniel.charles@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:28:05 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] drm/xe: killing multi-queue secondary disables live primary
  scheduling
- [High] drm/xe: pause abort calls guc_exec_queue_kill() on
  zero-refcount queues
- [High] drm/xe: killing multi-queue primary disables group without
  group cleanup
- [High] drm/xe: async disable_scheduling() in kill msg races with
  suspend
- [Medium] drm/xe: fixed 5s kill wait ignores preempt_timeout_us scaling
- [Medium] drm/xe: redundant disable_scheduling() in
  guc_exec_queue_timedout_job()
- [Low] drm/xe: guc_exec_queue_kill() violates runtime PM on
  page-offline path
--

commit 471f63d5e0671d52ef6d450da88ad6b783d386dc
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Disable scheduling early on FD close to avoid CAT error cascade

This commit adds a KILL static scheduler message queued from
guc_exec_queue_kill() to disable GuC scheduling early instead of waiting for
the serialized TDR path.  It also allows killed queues to pass the state
assertion in guc_exec_queue_run_job().

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index bf04a6b186d15..6c938aa4e1545 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -2092,12 +2093,45 @@ static void __guc_exec_queue_process_msg_cgp_sync=
(struct xe_sched_msg *msg,
>  		guc_exec_queue_send_cgp_sync(q, 0);
>  }
> =20
> +static void __guc_exec_queue_process_msg_kill(struct xe_sched_msg *msg,
> +					      bool bound)
> +{
> +	struct xe_exec_queue *q =3D msg->private_data;
> +	struct xe_exec_queue *primary =3D xe_exec_queue_multi_queue_primary(q);
> +	struct xe_guc *guc =3D exec_queue_to_guc(primary);
> +	int ret;
> +
> +	/* At zero references, the queued CLEANUP message handles disabling. */
> +	if (!kref_read(&q->refcount) || !bound || exec_queue_wedged(q))
> +		return;
> +
> +	ret =3D wait_event_timeout(guc->ct.wq,
> +				 (!exec_queue_pending_enable(primary) &&
> +				  !exec_queue_pending_disable(primary)) ||
> +				 xe_guc_read_stopped(guc) ||
> +				 vf_recovery(guc), HZ * 5);
> +	if (!ret && !vf_recovery(guc)) {
> +		xe_gt_warn(primary->gt, "Pending enable/disable failed to respond on k=
ill, guc_id=3D%d\n",
> +			   primary->guc->id);
> +		xe_gt_reset_async(primary->gt);
> +		xe_sched_tdr_queue_imm(&q->guc->sched);
> +		return;
> +	}

[Severity: Medium]
Can this fixed 5-second wait trigger a spurious GT reset when
preempt_timeout_us is configured above 5 seconds?

__guc_exec_queue_process_msg_suspend() calls disable_scheduling(q, false),
which honors the sysfs-configurable preempt_timeout_us (up to 10 seconds,
XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX).  Unlike guc_exec_queue_wait_suspend_done=
(),
this wait does not add
usecs_to_jiffies(READ_ONCE(primary->sched_props.preempt_timeout_us)) to the
5-second base timeout, so a kill arriving during a legitimate suspend
preemption can time out and invoke xe_gt_reset_async(primary->gt).

> +
> +	if (xe_guc_read_stopped(guc) || vf_recovery(guc))
> +		return;
> +
> +	if (exec_queue_enabled(primary))
> +		disable_scheduling(primary, true);
> +}

[Severity: Critical]
When a multi-queue secondary queue is destroyed via
xe_exec_queue_destroy_ioctl(), does this disable scheduling on the live,
non-killed primary queue?

In __guc_exec_queue_process_msg_kill(), resolving q to primary via
xe_exec_queue_multi_queue_primary(q) and calling disable_scheduling(primary,
true) clears EXEC_QUEUE_STATE_ENABLED on the healthy primary while
EXEC_QUEUE_STATE_PENDING_DISABLE is still in flight.  On an LR VM, a
concurrent SUSPEND on primary in __guc_exec_queue_process_msg_suspend() sees
!exec_queue_enabled(primary), skips waiting for GuC preemption, and
immediately calls suspend_fence_signal(primary), causing
preempt_fence_work_func() to signal the preemption dma_fence while the GPU =
is
still executing DMA against backing pages being evicted (use-after-free).

On non-LR groups, disabling primary also stalls active primary and sibling
secondary workloads until TDR falsely bans the group, and can trip
xe_gt_assert() in guc_exec_queue_run_job() or send GUC_CONTEXT_ENABLE while
DISABLE is still in flight.  This path also checks exec_queue_wedged(q)
instead of primary, and if q's refcount drops to zero while sleeping in
wait_event_timeout(), xe_guc_exec_queue_group_stop() skips stopping q's
scheduler, allowing a concurrent disable_scheduling(primary, ...) race with
primary TDR.

[Severity: High]
Does returning immediately from disable_scheduling(primary, true) while
EXEC_QUEUE_STATE_PENDING_DISABLE is still set race with SUSPEND and
handle_sched_done()?

guc_exec_queue_suspend() checks exec_queue_killed_or_banned_or_wedged(q)
without holding sched->msg_lock, so STATIC_MSG_SUSPEND can be queued right
behind STATIC_MSG_KILL on sched->msgs (and on a multi-queue primary, SUSPEND
can be queued legitimately while a secondary's KILL disable is in flight).
Because __guc_exec_queue_process_msg_kill() does not wait for SCHED_DONE(0),
__guc_exec_queue_process_msg_suspend() runs next on submit_wq concurrently
with handle_sched_done() on ct->g2h_wq:

submit_wq                           ct->g2h_wq
__guc_exec_queue_process_msg_kill()
  disable_scheduling(primary, true)
    clear ENABLED, set PENDING_DISABLE
__guc_exec_queue_process_msg_suspend()
  /* !ENABLED, so skips pending wait */
  set_exec_queue_suspended(q)
                                    handle_sched_done()
                                      xe_sched_msg_lock()
                                      suspend_pending && suspended
                                      clear PENDING_DISABLE
                                      suspend_fence_signal(q)
  suspend_fence_signal(q)           <-- trips assert(suspend_pending)

Both paths can call suspend_fence_signal(q), tripping
xe_gt_assert(guc_to_gt(guc), q->guc->suspend_pending).  On a live primary,
this also lets suspend_wait() return before GuC finishes preempting hardwar=
e,
and during SR-IOV VF migration recovery
guc_exec_queue_revert_pending_state_change() misattributes the in-flight
PENDING_DISABLE + SUSPENDED state and queues a spurious SUSPEND replay.

[ ... ]

>  static void guc_exec_queue_kill(struct xe_exec_queue *q)
>  {
> +	struct xe_sched_msg *msg =3D q->guc->static_msgs + STATIC_MSG_KILL;
> +
> +	xe_gt_assert(q->gt, kref_read(&q->refcount));

[Severity: High]
Can xe_guc_submit_pause_abort() reach guc_exec_queue_kill() with
q->refcount =3D=3D 0?

An exec queue remains in guc->submission_state.exec_queue_lookup at zero
refcount until guc_exec_queue_fini() -> release_guc_id() acquires
guc->submission_state.lock (for example, guc_submit_fini() drops the wedge
refcount via xe_exec_queue_put(q) immediately before calling
xe_guc_submit_pause_abort()).  Because xe_guc_submit_pause_abort() does not
check kref_read(&q->refcount) or take a reference, it trips the new
xe_gt_assert(q->gt, kref_read(&q->refcount)).

For a non-wedged zero-refcount queue, guc_exec_queue_kill() also enqueues
STATIC_MSG_KILL with a runtime PM reference (MSG_PM_REF) that is permanently
leaked when guc_exec_queue_fini() -> xe_sched_fini() cancels work_process_m=
sg
without draining sched->msgs, preventing runtime suspend.

[ ... ]

> +	if (!exec_queue_wedged(q)) {
> +		struct xe_gpu_scheduler *sched =3D &q->guc->sched;
> +
> +		xe_sched_msg_lock(sched);
> +		guc_exec_queue_try_add_msg(q, msg, KILL);
> +		xe_sched_msg_unlock(sched);
> +	}
> +
>  	xe_guc_exec_queue_trigger_cleanup(q);
>  }

[Severity: High]
When an idle multi-queue primary is destroyed while secondary queues have
in-flight jobs, does this disable the group's shared GuC context without
triggering group cleanup?

Each secondary holds a reference on primary from
xe_exec_queue_group_validate(), so kref_read(&primary->refcount) stays
non-zero and __guc_exec_queue_process_msg_kill() calls
disable_scheduling(primary, true).  If primary's pending_list is empty,
xe_guc_exec_queue_trigger_cleanup(primary) is a no-op, so group->banned is
never set and secondary queues are never cleaned up; LR secondary jobs hang
indefinitely and non-LR secondary jobs hit normal job timeout in
guc_exec_queue_timedout_job() with skip_timeout_check =3D=3D false, causing
false GPU hang reports and spurious GT resets.

[Severity: Medium]
Does queuing STATIC_MSG_KILL immediately before
xe_guc_exec_queue_trigger_cleanup() cause guc_exec_queue_timedout_job() to
issue a redundant second disable_scheduling() on every active queue teardow=
n?

When KILL runs disable_scheduling(primary, true) before TDR cancels
work_process_msg, guc_exec_queue_timedout_job() enters the
(exec_queue_enabled(primary) || exec_queue_pending_disable(primary)) block,
waits for KILL's SCHED_DONE(0) to clear pending_disable, and then
unconditionally calls disable_scheduling(primary, skip_timeout_check) again
even though exec_queue_enabled(primary) is already false.  This sends a
redundant second H2G pair and blocks the GT-global gt->ordered_wq in a seco=
nd
wait_event_timeout(); guarding that call with if (exec_queue_enabled(primar=
y))
avoids the extra round-trip.

[Severity: Low]
Does calling guc_exec_queue_try_add_msg(q, msg, KILL) ->
xe_pm_runtime_get_noresume(xe) here break callers of xe_exec_queue_kill()
that do not hold an outer runtime PM reference?

On XE_CRESCENTISLAND PF during D3hot runtime suspend,
inject_mempage_offline_trigger() -> xe_ttm_vram_handle_addr_fault() ->
xe_ttm_vram_purge_page() calls xe_exec_queue_kill() on an idle non-LR exec
queue's LRC BO without runtime PM protection.  This triggers
drm_WARN("Missing outer runtime PM protection") in
xe_pm_runtime_get_noresume() and bumps usage_count while the device remains
RPM_SUSPENDED and the stopped scheduler leaves the KILL message queued until
a later resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209015854.1445=
85-1-daniel.charles@intel.com?part=3D2
