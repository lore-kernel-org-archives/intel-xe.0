Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4C5606A68F
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab5XXT2j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DE1A10EA76;
	Tue, 22 Dec 2026 17:13:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A592810ECD6
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:13:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 594EE4055C;
 Tue, 22 Dec 2026 17:13:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BC8B1F000D9;
 Tue, 22 Dec 2026 17:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959633;
 bh=D89qxCFqXNPmBloVytfL16BOo5NYh5K3hKYYXNdW3Cc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ab5XXT2jN6PBWi2ORi9As6beTwqFPezZZro3rdR3BinybwPk3IfHWxcAiSTd2Evsq
 Kg1ARgA4s+zTw9SVctGj3xFCT1weXf+1GPePcFfWoha7arcs/+mhpne6fxotOy35N8
 75wcM95TjTNMWUAvLTcXDpqmgcfeh9eDvbO4MlXbRtWY0s8iqoqc0pJOIDkHNLNk3b
 8+Ilk/XnpEtCj2OlwUsxoaGJLfVJWeJExNtWXgvYOrVIm+rhX/pqzfDd1Z88DPrzEH
 3870sej5U9DqCh74UoVtjFerZbGcgzn5Q8Y4VWgqpZM3atZQ0/ZdoF1A8gaLpnFVLV
 F0e1scYmK+32w==
Message-ID: <sashiko-outbox-284693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/8] drm/xe: Scale schedule-disable waits with the
 preempt timeout
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222165518.2200388-15-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-15-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:13:51 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/xe: missing Fixes trailers for schedule-disable timeout fix
- [Low] drm/xe: data race and TOCTOU on sched_props.preempt_timeout_us
- [Low] drm/xe: unclamped timeout in sched_disable_wait_timeout()
  truncates int ret
--

commit f1e2bdc1c70c06301299d072a6856a02ef5c50d3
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
> Reviewed-by: Matthew Auld <matthew.auld@intel.com>

[Severity: Low]
This looks like a bug fix for the fixed 5-second schedule-disable waits
in guc_exec_queue_timedout_job() and disable_scheduling_deregister().
Should this include:

  Fixes: 7ddb9403dd74 ("drm/xe: Sample ctx timestamp to determine if jobs h=
ave timed out")
  Fixes: ddb106d2120a ("drm/xe/guc_submit: fix race around pending_disable")

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2964701b880d3..7e63d6c649c51 100644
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
Can this READ_ONCE() race with guc_exec_queue_set_preempt_timeout() and
read a stale zero timeout during TDR?

guc_exec_queue_set_preempt_timeout() (called from
xe_oa_disable_preempt_timeslice() and xe_oa_enable_preempt_timeslice()
under OA locks) performs unmarked plain accesses to
q->sched_props.preempt_timeout_us.

That races with this READ_ONCE() as well as unmarked reads in
init_policies() and xe_guc_exec_queue_snapshot_capture().  Using
WRITE_ONCE() in the writer and READ_ONCE() in the unlocked readers would
avoid KCSAN splats and store tearing.

In addition, guc_exec_queue_timedout_job() stops work_process_msg before
marking the queue banned, leaving a window where OA no_preempt sets
preempt_timeout_us to 0 before the queued SET_SCHED_PROPS message can
reach GuC:

work_tdr                         OA ioctl
guc_exec_queue_timedout_job()
  xe_sched_submission_stop(...)
                                 xe_oa_disable_preempt_timeslice()
                                   guc_exec_queue_set_preempt_timeout(q, 0)
                                     q->sched_props.preempt_timeout_us =3D =
0;
                                     guc_exec_queue_add_msg(...);
  set_exec_queue_banned(q)
  sched_disable_wait_timeout()   <-- reads 0 while GuC still uses >5s

Because SET_SCHED_PROPS cannot run while work_process_msg is stopped
(and is dropped once banned), GuC still enforces the prior >5-second
preempt timeout while the wait only allows 5 seconds, risking a spurious
GT reset.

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
Can an unclamped return value from sched_disable_wait_timeout() truncate
to 0 in int ret and trigger a spurious GT reset?

When CONFIG_DRM_XE_PREEMPT_TIMEOUT_MAX exceeds the wrapped
jiffies_to_usecs(MAX_JIFFY_OFFSET) threshold (about 1.43e9 us on 64-bit
CONFIG_HZ_300=3Dy) and sysfs raises preempt_timeout_us above it,
__usecs_to_jiffies() saturates to MAX_JIFFY_OFFSET (0x3ffffffffffffffeUL).

Adding HZ * 5 without clamping returns 0x4000000000000000L + HZ * 5 - 2.
Both disable_scheduling_deregister() and guc_exec_queue_timedout_job()
store wait_event_timeout()'s long return in int ret, unlike
guc_exec_queue_wait_suspend_done() which uses long ret.

If GuC acks after HZ * 5 - 2 jiffies, wait_event_timeout() returns
0x4000000000000000L, which truncates to 0 in int ret and enters the !ret
reset path.  Waking with xe_guc_read_stopped(guc) set can also log a
truncated negative ret=3D%d in xe_devcoredump().

Clamping sched_disable_wait_timeout() to MAX_JIFFY_OFFSET, changing ret
to long in both callers, and formatting ret as %ld in xe_devcoredump()
would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222165518.2200=
388-10-himal.prasad.ghimiray@intel.com?part=3D5
