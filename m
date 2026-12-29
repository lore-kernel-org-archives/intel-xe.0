Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8296E606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 09:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtAP2pyW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43DEE10E180;
	Tue, 29 Dec 2026 09:17:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D6DD10E180
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 09:17:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31D6C415D0;
 Tue, 29 Dec 2026 09:17:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02DB11F000D9;
 Tue, 29 Dec 2026 09:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798535848;
 bh=6LAtV+MCOIeYTchUmfc2QKuSFzquBPWHLbDhIl/afK8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NtAP2pyWAK388ttHED1GJoi2T0moZvZT8Mq5uxXThEnLXOS3p2WxIhtYS/bshRzcB
 yGKrtXcLvluHNVUxEDeTKoxt+B2wAG1pHCR6Hp0JdimuYf67lwupJkCJTWm+SvRv9L
 m3sLX2UIEohePvM4OtrN5DWAPaqWI/a5uQXCH+lsPayublGHywsbyOzYvZDrAfMkK1
 CQskH53jgxydopCaVwyj+zt/ehxD/xeccCXPX9KkTXx+y4xQ81hVB7yKy+XHRCbnNL
 yxccTQ8y9WQCk8YKBdPd3B2qKuTsZuvedU0HPHBkJjELVX4dXv/347TIIm6S6Qq/0v
 pPWGSGvYiNc1A==
Message-ID: <sashiko-outbox-291317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/guc: Stale notification for stop/reset queue
To: "Dnyaneshwar Bhadane" <dnyaneshwar.bhadane@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261229090333.282481-1-dnyaneshwar.bhadane@intel.com>
References: <20261229090333.282481-1-dnyaneshwar.bhadane@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:17:27 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: overly broad stale check in
  xe_guc_sched_done_handler() masks errors
- [Low] drm/xe/guc: torn multi-read TOCTOU race on q->guc->state in
  xe_guc_sched_done_handler()
--

commit 8433256d060e584d196aaa8787a59b1979f05a1a
Author: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>

drm/xe/guc: Stale notification for stop/reset queue

This commit treats unexpected SCHED_DONE G2H notifications as stale and
returns 0 when the exec queue is killed, destroyed, or wedged, or when GuC
submission is stopped.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 7ffeb9a5f1d95..505fb5a3fd78a 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3531,6 +3531,15 @@ int xe_guc_sched_done_handler(struct xe_guc *guc, =
u32 *msg, u32 len)
> =20
>  	if (unlikely(!exec_queue_pending_enable(q) &&
>  		     !exec_queue_pending_disable(q))) {
> +		if (exec_queue_killed(q) || exec_queue_destroyed(q) ||
> +		    exec_queue_wedged(q) || xe_guc_read_stopped(guc)) {
> +			xe_gt_dbg(guc_to_gt(guc),
> +				  "SCHED_DONE: stale notification state=3D0x%04x, guc_id=3D%d, runna=
ble_state=3D%u",
> +				  atomic_read(&q->guc->state), q->guc->id,
> +				  runnable_state);
> +			return 0;
> +		}
> +

[Severity: Medium]
Can returning 0 for killed or destroyed queues mask protocol errors and G2H
accounting corruption on a live CT channel?

During normal teardown, after the expected SCHED_DONE clears
PENDING_DISABLE, a destroyed queue remains in exec_queue_lookup until
DEREGISTER_DONE frees guc_id.  guc_exec_queue_kill() also sets
EXEC_QUEUE_STATE_KILLED on a live queue without stopping CT.

Because parse_g2h_event() calls g2h_release_space() before this handler
runs, returning 0 on a duplicate or unsolicited SCHED_DONE hides G2H space
and g2h_outstanding (runtime PM) corruption instead of triggering CT_DEAD().

This also diverges from xe_guc_deregister_done_handler(), which commit
aa3a67aa9849 ("drm/xe/guc: Reject a duplicate deregister-done G2H")
tightened to return -EPROTO in that same lookup window.

Also, xe_guc_stop(), xe_guc_wedge_declare(), and guc_submit_fini() call
xe_guc_ct_stop() before pending bits are cleared or EXEC_QUEUE_STATE_WEDGED
is set, making exec_queue_wedged(q) unreachable.  xe_guc_read_stopped(guc)
is set in guc_submit_reset_prepare() before pending bits are cleared.

[Severity: Low]
Can the repeated atomic_read(&q->guc->state) calls in
xe_guc_sched_done_handler() observe a torn state?

xe_guc_sched_done_handler() holds guc->ct.lock, while
disable_scheduling_deregister() updates q->guc->state before acquiring
ct->lock in xe_guc_ct_send():

CPU0                                 CPU1
xe_guc_sched_done_handler()
  !exec_queue_pending_enable(q)
  !exec_queue_pending_disable(q)
                                     disable_scheduling_deregister()
                                       set_exec_queue_pending_disable(q)
                                       set_exec_queue_destroyed(q)
  exec_queue_destroyed(q) -> true    <-- torn state read
  xe_gt_dbg(..., state)              <-- logs PENDING_DISABLE set
  return 0;                          <-- skips -EPROTO

This misclassifies an unexpected SCHED_DONE as stale, returns 0 instead of
-EPROTO, and logs a contradictory state with PENDING_DISABLE set.  Reading
q->guc->state once into a local variable before checking flags and logging
avoids torn reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229090333.2824=
81-1-dnyaneshwar.bhadane@intel.com?part=3D1
