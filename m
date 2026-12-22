Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9374B606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8zrTtHz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AE6810E9DD;
	Tue, 22 Dec 2026 15:47:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D552210E9DD
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:47:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B534A41AB6;
 Tue, 22 Dec 2026 15:47:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D111F000D9;
 Tue, 22 Dec 2026 15:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797954456;
 bh=ySS597rMWIq/T2NbRMsAE6tfyk9NGsc0zXjXjBdgUGQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=M8zrTtHzAb4DJQdTJe60B/n8Vb0ihKak/fahlhsDAZLjWiSqzq9+/6A96kJc2Upku
 tiGdMcFAPDnqNRK91aNP6FA+g7b05vfltWH7sC09G0pxpTBZCVgI8dl0y2JodG6Tj4
 tk5PK7JWf3vkpKGF95BEJ//WtyexJQezhWpEDYUtWbXCXDOjOeaqt1W3IcaOowoSUc
 PGbW5O9p7bJJewQOCdJwmtY07zGCPrNBFex76a/7IIwtKkxYB9moczwebkJtvoStxu
 MHPPGFvSXdVYKk4bq3LQujC+WdD0UVeBdBYG67GiYVKgkb+QX8OgPpHJ/sTn1/Qm06
 3Okw/8THwJrHw==
Message-ID: <sashiko-outbox-284547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/7] drm/xe: Scale schedule-disable waits with the
 preempt timeout
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222153843.2172841-13-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-13-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 15:47:36 +0000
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
- [Low] drm/xe: unclamped MAX_JIFFY_OFFSET and int truncation in sched
  disable waits
--

commit 9c9c18a1aa9165dd71c8a86adebb40550545c1c4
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
This fixes a pre-existing timeout bug in the TDR and deregister
schedule-disable waits.  Should this include:

  Fixes: 7ddb9403dd74 ("drm/xe: Sample ctx timestamp to determine if jobs h=
ave timed out")
  Fixes: ddb106d2120a ("drm/xe/guc_submit: fix race around pending_disable")

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2772616fed360..a63c7bbbfbc83 100644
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

[Severity: Low]
Can this READ_ONCE() race with concurrent OA updates to
sched_props.preempt_timeout_us?

guc_exec_queue_set_preempt_timeout(), called from OA enable/disable under
only stream->stream_lock, reads and writes q->sched_props.preempt_timeout_us
with plain accesses, causing a KCSAN data race against READ_ONCE() here.

It also leaves a TOCTOU window during TDR because
guc_exec_queue_timedout_job() stops work_process_msg before marking the
queue banned:

CPU0 (work_tdr)               CPU1 (OA enable ioctl)
guc_exec_queue_timedout_job()
  xe_sched_submission_stop()
                              xe_oa_disable_preempt_timeslice()
                                guc_exec_queue_set_preempt_timeout(q, 0)
                                  q->sched_props.preempt_timeout_us =3D 0
                                  guc_exec_queue_add_msg(SET_SCHED_PROPS)
  set_exec_queue_banned(q)
  sched_disable_wait_timeout() <-- reads 0; GuC still has old >5s timeout

The queued SET_SCHED_PROPS message cannot run while submission is stopped
and is dropped once banned, so sched_disable_wait_timeout() waits only 5s
and can trigger a spurious GT reset.  Writers should use WRITE_ONCE(), and
preempt_timeout_us should not be overwritten before the policy reaches GuC.

[ ... ]

> @@ -1390,7 +1399,7 @@ static void disable_scheduling_deregister(struct xe=
_guc *guc,
>  				  !exec_queue_pending_disable(q)) ||
>  					 xe_guc_read_stopped(guc) ||
>  					 vf_recovery(guc),
> -				 HZ * 5);
> +				 sched_disable_wait_timeout(q));
>  	if (!ret && !vf_recovery(guc)) {

[Severity: Low]
Can storing the wait_event_timeout() result in int ret truncate to 0 and
trigger a spurious GT reset when usecs_to_jiffies() saturates?

When CONFIG_DRM_XE_PREEMPT_TIMEOUT_MAX is raised above the wrapped
jiffies_to_usecs(MAX_JIFFY_OFFSET) limit (about 1.43e9 us on 64-bit
CONFIG_HZ_300=3Dy) and set via sysfs, usecs_to_jiffies() saturates to
MAX_JIFFY_OFFSET (0x3ffffffffffffffeUL).  sched_disable_wait_timeout()
adds HZ * 5 without clamping, returning 0x4000000000000000L + HZ * 5 - 2.

If GuC acks after HZ * 5 - 2 jiffies, wait_event_timeout() returns
0x4000000000000000L, which truncates to 0 in int ret in both
disable_scheduling_deregister() and guc_exec_queue_timedout_job(), falsely
entering the !ret reset path (and guc_exec_queue_timedout_job() also logs
ret with %d).

Clamping sched_disable_wait_timeout() to MAX_JIFFY_OFFSET, using long ret
in both functions (matching guc_exec_queue_wait_suspend_done()), and
updating ret=3D%d to ret=3D%ld would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153843.2172=
841-9-himal.prasad.ghimiray@intel.com?part=3D4
