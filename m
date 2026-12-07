Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F15E606A333
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 05:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAB4pW8G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2510A10E39F;
	Mon,  7 Dec 2026 05:18:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D93F10E39F
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 05:17:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CF6161B4A;
 Mon,  7 Dec 2026 05:17:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246C41F00A17;
 Mon,  7 Dec 2026 05:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796620672;
 bh=VkhMFYzxdZ3nuZFLhv3DHPm90JRD9AFNURKatsRjDEQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oAB4pW8GCiPaDIDexRFmqfpKPqvRckBY1dOQMUyVyKPn8h7NbeXPuiy/FGtQ+yEIw
 KjIVkW6B3V02nf6Z7/xI/WKbH8+dYk3JJUyG/L8IBonScw5MwLOFk/bMrGlWomeomx
 EnOZh0nWnLsE+RzyWvp9hecOUe4ticbWGk9ebDynKjNkHzEHq/IErby/cNfyTvEZ5m
 fbcMpWyFMD7yaVvUdQTTunjIgEm3qKvMAIqJD9apRf6MgaisJ98jyqyz3KbhrVH/KK
 rLaGen0rYARVAO0zKCSeOu1wYGjp7ltTZThllZQUvyVkK/EQTxRnxXcPptVtJ33qs/
 XCNeOIgNFfJMg==
Message-ID: <sashiko-outbox-253334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207045630.313395-1-krishnaiah.bommu@intel.com>
References: <20261207045630.313395-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:17:51 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: infinite retry and deadlock in
  guc_exec_queue_wait_suspend_done()
- [Medium] drm/xe: VF suspend_wait_blocking() still returns early when
  GuC is stopped
- [Medium] drm/xe: spurious queue ban in
  guc_exec_queue_wait_suspend_done() after reset
- [Medium] drm/xe: unbounded stopped retry loop in
  guc_exec_queue_wait_suspend_done()
--

commit 467117ea052a753f923ecdf92916f5c2878b87fd
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit makes hw_engine_group_resume_lr_jobs_func() wait for pending
suspends with suspend_wait_blocking() before resuming each queue, and
updates bare-metal blocking waits in guc_exec_queue_wait_suspend_done()
to keep waiting while the GuC is stopped during a GT reset.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..d40ff6e7f9b2f 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -2592,16 +2594,16 @@ static int guc_exec_queue_wait_suspend_done(struc=
t xe_exec_queue *q, bool blocki
>  	 * on the hardware, so exec_queue_killed() is what ends the wait in that
>  	 * case and the queue is torn down asynchronously.
>  	 */
> -#define WAIT_COND \
> -	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
> -	 xe_guc_read_stopped(guc))
> +#define WAIT_DONE \
> +	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q))
> +#define WAIT_COND (WAIT_DONE || xe_guc_read_stopped(guc))
> =20
>  retry:
>  	if (blocking) {
>  		if (IS_SRIOV_VF(xe))
>  			ret =3D wait_event_timeout(guc->ct.wq, WAIT_COND, timeout);

[Severity: Medium]
Does suspend_wait_blocking() still return early on SR-IOV VFs while the
GuC is stopped for a GT reset?

SR-IOV VFs run GT resets through gt_reset_worker() -> do_gt_reset() ->
xe_gt_sriov_vf_reset(), leaving guc->submission_state.stopped set until
xe_uc_start().  Because the blocking VF branch still waits on WAIT_COND,
it returns 0 while suspend_pending is still set.

hw_engine_group_resume_lr_jobs_func() then calls resume() prematurely,
tripping the !ge->suspend_pending assertion in __guc_exec_queue_resume()
and contradicting the updated xe_exec_queue_ops kernel-doc.

Since suspend_wait_wake() already wakes guc->ct.wq on VF, the blocking VF
branch could wait on WAIT_DONE and share the stopped-retry path.

>  		else
> -			ret =3D wait_event_timeout(q->guc->suspend_wait, WAIT_COND,
> +			ret =3D wait_event_timeout(q->guc->suspend_wait, WAIT_DONE,
>  						 timeout);

[ ... ]

> @@ -2614,6 +2616,10 @@ static int guc_exec_queue_wait_suspend_done(struct=
 xe_exec_queue *q, bool blocki
>  	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
>  		return -EAGAIN;
> =20
> +	/* A GT reset in progress is not a suspend failure, keep waiting. */
> +	if (!ret && blocking && !IS_SRIOV_VF(xe) && xe_guc_read_stopped(guc))
> +		goto retry;
> +
>  	if (!ret)
>  		return -ETIME;

[Severity: High]
Can guc_exec_queue_wait_suspend_done() loop forever and deadlock
group->mode_sem if the device is wedged?

When xe_gt_wedge_declare() runs, xe_uc_reset_prepare() sets
guc->submission_state.stopped permanently.  In no-reset wedge mode
(xe.wedged=3D2), xe_guc_submit_wedge() only marks queues wedged without
clearing suspend_pending or setting exec_queue_killed(q).

Because neither WAIT_DONE nor the retry check tests xe_wedged(xe) or
exec_queue_wedged(q), suspend_wait_blocking() retries forever.  When
called from hw_engine_group_resume_lr_jobs_func(), this deadlocks with
xe_file_close() and prevents exec_queue_killed(q) from ever being set:

kworker (resume_work)             userspace (xe_file_close)
----                              ----
down_read(&group->mode_sem)
  suspend_wait_blocking(q)
    wait_event_timeout()
    goto retry;  <-- loops forever
                                  xe_hw_engine_group_del_exec_queue()
                                    down_write(&group->mode_sem)  <-- blocks
                                  xe_exec_queue_kill(q)  <-- never reached

Breaking out of the wait and retry loop when xe_wedged(xe) is true
(as in xe_guc_submit_reset_wait()) would avoid the hang.

[Severity: Medium]
Can the unbounded retry on xe_guc_read_stopped(guc) also hang permanently
after an aborted system suspend, even when the device is not wedged?

In xe_device_suspend(), xe_gt_suspend() sets guc->submission_state.stopped
and stops queue schedulers.  If xe_guc_softreset() or a later GT fails,
xe_device_suspend() returns via err_display without restarting stopped
GTs, leaving submission_state.stopped set after userspace is thawed.

A subsequent DMA-fence exec on that GT's hw_engine_group then suspends a
faulting LR queue whose scheduler is stopped, so
hw_engine_group_resume_lr_jobs_func() loops forever in
suspend_wait_blocking() holding group->mode_sem and deadlocks fd close.

[Severity: Medium]
Can a GT reset finishing just before wait_event_timeout() expires cause
guc_exec_queue_wait_suspend_done() to return -ETIME and spuriously ban a
healthy queue?

Time spent with the GuC stopped counts against timeout, and the retry
only triggers if xe_guc_read_stopped(guc) is still non-zero at expiry.
If xe_guc_submit_start() clears stopped shortly before timeout elapses,
STATIC_MSG_SUSPEND only gets the tiny remaining fraction of the budget.

wait_event_timeout() then returns 0 with xe_guc_read_stopped(guc) =3D=3D 0,
returning -ETIME and banning the queue via
guc_exec_queue_suspend_timeout_ban().  Waiting for the GuC to restart
before starting the suspend timeout would preserve the full budget.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207045630.3133=
95-1-krishnaiah.bommu@intel.com?part=3D1
