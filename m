Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9F7606A68E
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5tUngzH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE1AB89FEA;
	Mon, 14 Dec 2026 11:37:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 054F589FEA
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:37:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4629A61903;
 Mon, 14 Dec 2026 11:37:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D1C1F01566;
 Mon, 14 Dec 2026 11:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797248221;
 bh=zWFpk53sUprQyuw+eg4CQYIxqDP6sFgpAu5ums3Y+kU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=C5tUngzHXtUSvDUgKXmF9g0wL5hj3s18OhYTz1tY0DUtrdlE3jOUqPlRaWdWRS+Xo
 5EW2eK/yKhdCfTja8oTerJ19WMmCVj5vpakrqdZbbd0dScHPz+KtOiZq6tfmODI90N
 CEwtqvpM/aOCRBNZQpZtOXN2uF2Hndo6o43/DtykN6qj5JKxh7wxlC5RdfPXU1zVIK
 A97YhHt25/yJl2A7XF/mExoz9El7DUwak/TGtPE5aPs6fdLd81G2He77PblJ5UMgV2
 e/piLk7XMjLg/AeBGlO8/jZQcTPLpPrlVkeNa+Z7IjTnCe3jl94SO+ZBIQoK6dMAot
 Ht9oJ4A8owo+w==
Message-ID: <sashiko-outbox-268450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] drm/xe: Scale schedule-disable waits with the
 preempt timeout
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214112718.4100250-13-himal.prasad.ghimiray@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-13-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:37:00 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/xe: missing Fixes trailers for schedule-disable timeout fix
- [Low] drm/xe: data race and TOCTOU on sched_props.preempt_timeout_us
- [Low] drm/xe: int truncation of wait_event_timeout() and unclamped
  MAX_JIFFY_OFFSET
--

commit 8814ce2adf0df64c19e403d5e84be062f48e667b
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

> drm/xe: Scale schedule-disable waits with the preempt timeout
>
> A schedule disable is only acked by GuC once the context is preempted,
> which may take up to its preempt timeout. The TDR and deregister paths
> wait a fixed 5s for that ack and trigger a GT reset when it expires, so
> a preempt timeout above 5s, whether from the engine class default or
> sysfs, turns every timed out job of such a context into a GT reset.
>
> Wait 5s plus the queue's preempt timeout, as
> guc_exec_queue_wait_suspend_done() already does.
>
> v2:
> - Keep the full 5s GuC response slack and use usecs_to_jiffies() to
>   avoid a 32-bit overflow (Sashiko)
> - Drop the stale exec queue property reference (Sashiko)
>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

[Severity: Low]
This fixes spurious GT resets when preempt_timeout_us exceeds 5 seconds.
Should the commit message include Fixes tags for the commits that
introduced the fixed 5-second waits?

  Fixes: 7ddb9403dd74 ("drm/xe: Sample ctx timestamp to determine if jobs h=
ave timed out")
  Fixes: ddb106d2120a ("drm/xe/guc_submit: fix race around pending_disable")

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 8ebd2485e1686..6071ca25bdd9c 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1375,6 +1375,15 @@ static void handle_deregister_done(struct xe_guc *=
guc, struct xe_exec_queue *q);
>  		GUC_CONTEXT_##enable_disable,				\
>  	}
> =20
> +/* GuC may take up to the preempt timeout to ack a schedule disable */
> +static long sched_disable_wait_timeout(struct xe_exec_queue *q)
> +{
> +	struct xe_exec_queue *primary =3D xe_exec_queue_multi_queue_primary(q);
> +
> +	return HZ * 5 +
> +		usecs_to_jiffies(READ_ONCE(primary->sched_props.preempt_timeout_us));
> +}
> +
>  static void disable_scheduling_deregister(struct xe_guc *guc,
>  					  struct xe_exec_queue *q)
>  {

[Severity: Low]
Can this READ_ONCE() race with guc_exec_queue_set_preempt_timeout()?

OA enable and disable ioctls call guc_exec_queue_set_preempt_timeout()
under only stream->stream_lock and update preempt_timeout_us with an
unmarked plain write, which causes a KCSAN data race with the lockless
READ_ONCE() here.

In addition, guc_exec_queue_timedout_job() stops submission before
setting the banned flag, allowing an OA no_preempt enable to zero
preempt_timeout_us even though the queued SET_SCHED_PROPS message cannot
reach GuC:

CPU0 (work_tdr)                  CPU1 (OA enable ioctl)
guc_exec_queue_timedout_job()
  xe_sched_submission_stop()
                                 guc_exec_queue_set_preempt_timeout(q, 0)
                                   q->sched_props.preempt_timeout_us =3D 0;
                                   guc_exec_queue_add_msg(...)
  set_exec_queue_banned(q)
  sched_disable_wait_timeout()   <-- reads 0; GuC still has >5s timeout

sched_disable_wait_timeout() then waits only 5 seconds while GuC is still
using the prior timeout above 5 seconds, triggering a spurious GT reset.
Using WRITE_ONCE() in guc_exec_queue_set_preempt_timeout() fixes the data
race; avoiding the TOCTOU requires not updating preempt_timeout_us before
the policy change is applied to GuC.

[ ... ]

> @@ -1390,7 +1399,7 @@ static void disable_scheduling_deregister(struct xe=
_guc *guc,
>  				  !exec_queue_pending_disable(q)) ||
>  					 xe_guc_read_stopped(guc) ||
>  					 vf_recovery(guc),
> -				 HZ * 5);
> +				 sched_disable_wait_timeout(q));
>  	if (!ret && !vf_recovery(guc)) {
>  		struct xe_gpu_scheduler *sched =3D &q->guc->sched;

[Severity: Low]
Can storing wait_event_timeout() in int ret truncate a non-zero return to
0 and trigger a spurious GT reset?

On 64-bit CONFIG_HZ=3D300, jiffies_to_usecs(MAX_JIFFY_OFFSET) wraps and
truncates to 1431649098 us, so a build that raises
CONFIG_DRM_XE_PREEMPT_TIMEOUT_MAX above that causes usecs_to_jiffies() to
saturate to MAX_JIFFY_OFFSET.  Adding HZ * 5 without clamping then returns
0x4000000000000000L + HZ * 5 - 2.

Both disable_scheduling_deregister() and guc_exec_queue_timedout_job()
store the long return value of wait_event_timeout() in int ret.  If GuC
acks the schedule disable after HZ * 5 - 2 jiffies, wait_event_timeout()
returns 0x4000000000000000L, which truncates to 0 in int ret and triggers
xe_gt_reset_async() (and a spurious devcoredump in
guc_exec_queue_timedout_job(), which also logs ret with %d).

Clamping sched_disable_wait_timeout() to MAX_JIFFY_OFFSET, changing ret
to long in both callers, and updating the %d format specifier in
guc_exec_queue_timedout_job() to %ld would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112718.4100=
250-9-himal.prasad.ghimiray@intel.com?part=3D4
