Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80822606A687
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 17:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JI0cAkAw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B5B210F4D3;
	Mon,  7 Dec 2026 17:11:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0108610E196
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 17:11:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A53DA45443;
 Mon,  7 Dec 2026 17:11:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7348A1F00A21;
 Mon,  7 Dec 2026 17:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663478;
 bh=/AUnBFOQXjbGS+rJodbQbo3+ShSjMfqCZKG3mtP7e7g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JI0cAkAwNl+lksiWcsTAvFyfwwtmF71H337q601l2TpXOGWfze5yONliDQul1zNsK
 iKo3KIP1HaoqzrQfQHphSkUwzWJtyHhYqcTejYsE6k15r3wIr7jRN+HTD4ZmNjvTHp
 377olqKIU7iJU8OAAchY5N/n0hNBKj8bkosA9fvrqmk6C4GS3FzUDPyFeSkKVd5NCD
 /fnXBzdZ8K7q9qzItuvKMmlnlIC/O/WnetT/uj+hMSetvugmWK/mp9DsNshIKkoKJH
 Q5qXBbO6/N67kjooT/SdhvcBTjBDkm3SY17VLeXAxRakSK0yjJmONckIA+7ofqo6nc
 PiOUcbygExEtw==
Message-ID: <sashiko-outbox-254556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207161215.452222-1-krishnaiah.bommu@intel.com>
References: <20261207161215.452222-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:11:18 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: incomplete SUSPEND cancellation in
  __guc_exec_queue_resume()
--

commit 3bc2cac20c563c04eb88b00fc96fbcdfb287f721
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit makes hw_engine_group_resume_lr_jobs_func() wait for any
in-flight suspend before resuming, extends suspend_wait_blocking() to
sit out GT resets with a bounded wait, and cancels an unrun SUSPEND in
__guc_exec_queue_resume() when an earlier RESUME is still queued.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..ef006024dbc31 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -2473,10 +2475,25 @@ static bool __guc_exec_queue_resume(struct xe_exe=
c_queue *q)
>  	xe_gt_assert(guc_to_gt(guc), ge->suspend_count > 0);
>  	last =3D (--ge->suspend_count =3D=3D 0);
>  	if (last) {
> -		bool added =3D guc_exec_queue_try_add_msg(q, msg, RESUME);
> +		struct xe_sched_msg *smsg =3D ge->static_msgs + STATIC_MSG_SUSPEND;
> =20
> -		/* slot must be free at 1->0 */
> -		xe_gt_assert(guc_to_gt(guc), added);
> +		/*
> +		 * A GT reset can leave an earlier RESUME and this cycle's SUSPEND
> +		 * queued. A second RESUME would not fit and the SUSPEND would run
> +		 * last, so cancel the SUSPEND that never ran instead.
> +		 */
> +		if (!list_empty(&msg->link) && !list_empty(&smsg->link)) {
> +			list_del_init(&smsg->link);
> +			if (smsg->opcode & MSG_PM_REF)
> +				xe_pm_runtime_put(guc_to_xe(guc));
> +			WRITE_ONCE(ge->suspend_pending, false);
> +			suspend_wait_wake(q);
> +		} else {
> +			bool added =3D guc_exec_queue_try_add_msg(q, msg, RESUME);
> +
> +			/* slot must be free at 1->0 */
> +			xe_gt_assert(guc_to_gt(guc), added);
> +		}
>  	}
>  	xe_sched_msg_unlock(sched);

[Severity: Medium]
Can gating the SUSPEND cancellation on !list_empty(&msg->link) leave a
stale STATIC_MSG_SUSPEND queued ahead of STATIC_MSG_RESUME?

During a GT reset, guc_exec_queue_stop() stops the scheduler and calls
suspend_fence_signal(q), which clears suspend_pending without unlinking
STATIC_MSG_SUSPEND from sched->msgs.  Because suspend_pending is now
false, guc_exec_queue_wait_suspend_unstopped() returns immediately even
while the GuC is still stopped:

GT reset                            hw_engine_group
                                    suspend():
                                      suspend_count 0->1
                                      queue STATIC_MSG_SUSPEND
                                      suspend_pending =3D true
guc_exec_queue_stop()
  xe_sched_submission_stop(sched)
  suspend_fence_signal(q)
    suspend_pending =3D false
    (smsg stays in sched->msgs)
                                    hw_engine_group_resume_lr_jobs_func()
                                      suspend_wait_blocking() -> 1
                                      __guc_exec_queue_resume()
                                        list_empty(&msg->link) is true
                                        queue STATIC_MSG_RESUME
                                        (msgs: [SUSPEND, RESUME])
                                    next suspend():
                                      suspend_count 0->1
                                      try_add_msg(SUSPEND) -> false
                                        <-- trips xe_gt_assert(..., added)

In debug builds, the second suspend trips xe_gt_assert(..., added) in
__guc_exec_queue_suspend() because smsg->link is still non-empty.
Without debug assertions, sched->msgs stays inverted as [SUSPEND, RESUME]
with suspend_count =3D=3D 1, so once xe_guc_submit_start() restarts the
scheduler, the stale RESUME runs last and clears
EXEC_QUEUE_STATE_SUSPENDED while the engine group is in
EXEC_MODE_DMA_FENCE (or races with the next resume and trips the added
assert in __guc_exec_queue_resume()).

Unconditionally cancelling smsg whenever !list_empty(&smsg->link) at the
1->0 transition (or unlinking smsg in guc_exec_queue_stop() when calling
suspend_fence_signal(q)) would prevent leaving a stale SUSPEND queued.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207161215.4522=
22-1-krishnaiah.bommu@intel.com?part=3D1
