Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B4A606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzFELeIQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4566010E1A3;
	Mon, 14 Dec 2026 08:02:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32CFF10E1A3
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:02:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D84874446B;
 Mon, 14 Dec 2026 08:02:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85691F00936;
 Mon, 14 Dec 2026 08:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797235323;
 bh=ed8DHETgBni7+Rt0AlGhlCJ0srCmsGQMzDG82j4Kvug=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dzFELeIQDxaSs86sWsr7NeQfm1nvxJgphWcL9vPTBQaG0iDFiAT4C09eP+AvQ1DU6
 aY8bJjN0je+XMMFnifSJFNYPW8k/iqb/bhic5kB5/1PnAT+MNI/5ArOmiLm/EwpU/T
 zHrjNb1qaWC9T225O9o2KiVIXfeJwxiS8m/YoE3oh0jztDEP523Mymk4jzvSboOgu6
 t+jxL+5qtWdN+UFDU00SjsBe/x8NduIv7adtuz3GTHnaR7tx8Ab2I2Wk8uzqyA5W8U
 BofYncg1Wk7kQvftXeWsAPdTOSYuJNxmtCc8XEyU1ZiqQklDCmQ/7fpNweJdjO+pgg
 1KsvpMmYwhneg==
Message-ID: <sashiko-outbox-268053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/xe/guc: Drop a stale SUSPEND when the reset
 walk completes a suspend
To: "Shuicheng Lin" <shuicheng.lin@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <ff84b046d828a4a1f8660132c88eefe630f9a0d7.1797228394.git.shuicheng.lin@intel.com>
References: <cover.1797228394.git.shuicheng.lin@intel.com>
 <ff84b046d828a4a1f8660132c88eefe630f9a0d7.1797228394.git.shuicheng.lin@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:02:03 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/guc: guc_exec_queue_stop() drops post-suspend RESUME
  before patch 3/3
--

commit 1e5aa3206cc438b73d5a4da0c380f02660e8ff6c
Author: Shuicheng Lin <shuicheng.lin@intel.com>

drm/xe/guc: Drop a stale SUSPEND when the reset walk completes a suspend

This commit cancels queued STATIC_MSG_SUSPEND and STATIC_MSG_RESUME
messages in guc_exec_queue_stop() when the GT reset walk completes a
pending suspend, and drops the runtime PM references held by any cancelled
messages.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 731189c5fcf7a..b384948d842ff 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -2802,10 +2821,24 @@ static void guc_exec_queue_stop(struct xe_guc *gu=
c, struct xe_exec_queue *q)
>  	}
>  	xe_sched_msg_lock(sched);
>  	if (q->guc->suspend_pending) {
> +		/*
> +		 * The suspend is completed here, so drop its SUSPEND message if
> +		 * it has not been processed yet, and any RESUME, which unless
> +		 * the queue is killed, banned or wedged can only be queued ahead
> +		 * of it. Left queued, the SUSPEND would keep its slot busy for
> +		 * the next suspend after a resume, and the RESUME would
> +		 * re-enable the queue after the restart while it is suspended.
> +		 */
> +		put_pm +=3D guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
> +							   STATIC_MSG_SUSPEND);
> +		put_pm +=3D guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
> +							   STATIC_MSG_RESUME);
>  		set_exec_queue_suspended(q);
>  		suspend_fence_signal(q);
>  	}
>  	xe_sched_msg_unlock(sched);

[Severity: Medium]
Can this drop a valid post-suspend STATIC_MSG_RESUME and leave a healthy
queue stuck with EXEC_QUEUE_STATE_SUSPENDED set?

At this commit, guc_exec_queue_wait_suspend_done() still returns early as
soon as xe_guc_read_stopped(guc) becomes true.  During an asynchronous GT
reset, xe_gt_reset_async() sets stopped before gt_reset_worker() runs
guc_exec_queue_stop(), allowing a caller to resume the queue while
suspend_pending is still true:

CPU0 (GT reset)                   CPU1 (preempt fence / resume)
xe_gt_reset_async()
  xe_uc_reset_prepare()
    stopped =3D 1
  queue_work(reset.worker)
                                  guc_exec_queue_wait_suspend_done()
                                    xe_guc_read_stopped() =3D=3D true
                                    return 0  (suspend_pending still true)
                                  __guc_exec_queue_resume()
                                    --suspend_count -> 0
                                    queue STATIC_MSG_RESUME
gt_reset_worker()
  guc_exec_queue_stop()
    cancel STATIC_MSG_SUSPEND
    cancel STATIC_MSG_RESUME      <-- drops post-suspend resume
    set_exec_queue_suspended(q)

After submission restarts, the queue has suspend_count =3D=3D 0, no queued
STATIC_MSG_RESUME, and EXEC_QUEUE_STATE_SUSPENDED preserved across the
atomic_and(), so submit_exec_queue() returns early on
exec_queue_suspended(q) and stalls all future submissions indefinitely.

This regression is resolved later in the series by commit "drm/xe/guc:
Don't end a suspend wait while a GT reset is pending", so it only affects
bisectability or a stable backport of this patch on its own.  Ordering
that commit before this one (or checking q->guc->suspend_count under
msg_lock before cancelling STATIC_MSG_RESUME and setting
EXEC_QUEUE_STATE_SUSPENDED) would avoid the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797228394.gi=
t.shuicheng.lin@intel.com?part=3D2
