Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D5C606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ5CuZRo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CD7B10E11F;
	Mon, 14 Dec 2026 08:06:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DCEC10E11F
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:06:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 73ADB611FA;
 Mon, 14 Dec 2026 08:06:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B6F1F00936;
 Mon, 14 Dec 2026 08:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797235573;
 bh=WxAzOpzREYDyP6Neayn20OeuvCJpxfmjV5zMMakpBgI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HQ5CuZRoQ0gHcu4SCdfY4W7shY9r2Z8n0BMElxPfUbWpZZRAXtMbFoafYOul26dcw
 db/WpppwI/UyCVK2mb5I9doE4yIDDMGvCw/7G8q1MVt2IVxNRNji+/7GR4rxBOnuvb
 zwlpFhx6M6TvR7+94xrfIzP+9ezd36bziORHmUWPT+VwbomZXrs4KzPO1XRrzC6bMM
 WIQOHXTGXxL4rGmA5Sqx5wCTpTXLd4qdX/qjSyiKylYawBCyvIpBkwjIpmOXuiEx+s
 3CdkuTw+BBCY9a5yOJ/CPWjsFGqRL+XtncCtMShbZFufrPqs/kaH8rDZcRbvhchrRq
 PoJKdhYxmfRSg==
Message-ID: <sashiko-outbox-268058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] drm/xe: Scale schedule-disable waits with the
 preempt timeout
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214075436.4095065-12-himal.prasad.ghimiray@intel.com>
References: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
 <20261214075436.4095065-12-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:06:12 +0000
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
- [Low] drm/xe: missing Fixes trailers for fixed 5s schedule-disable
  wait timeouts
- [Low] drm/xe: data race on sched_props.preempt_timeout_us with OA
  setter
- [Low] drm/xe: int truncation of wait_event_timeout() and unclamped
  MAX_JIFFY_OFFSET
--

commit e987a3e74b6a89a959f706455299dc4fdf01a746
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
This fixes a bug where schedule-disable waits time out early when
preempt_timeout_us exceeds 5s.  Should this include Fixes tags for the
commits that left these pending_disable waits at a fixed 5s?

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

[Severity: Low]
Can this READ_ONCE() race with the plain store to
q->sched_props.preempt_timeout_us in guc_exec_queue_set_preempt_timeout()?

CPU0                                CPU1
xe_oa_disable_preempt_timeslice()   guc_exec_queue_timedout_job()
  guc_exec_queue_set_preempt_timeout()
    q->sched_props.preempt_timeout_us =3D ...
                                      sched_disable_wait_timeout()
                                        READ_ONCE(...preempt_timeout_us)
                                          <-- data race

The OA path only holds stream->stream_lock, which is not shared with TDR
or deregister workers.  Pairing READ_ONCE() with an unmarked store is a
data race under KCSAN; using WRITE_ONCE() in
guc_exec_queue_set_preempt_timeout() would match the reader.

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
Can int ret truncate a non-zero return from wait_event_timeout() to 0 and
trigger a spurious GT reset here and in guc_exec_queue_timedout_job()?

CONFIG_DRM_XE_PREEMPT_TIMEOUT_MAX has no upper bound, so a kernel built
with a high limit can configure preempt_timeout_us above
jiffies_to_usecs(MAX_JIFFY_OFFSET) (which wraps in unsigned int to about
1.43e9 us on 64-bit CONFIG_HZ=3D300).  In that case usecs_to_jiffies()
saturates to MAX_JIFFY_OFFSET (0x3ffffffffffffffeUL), and
sched_disable_wait_timeout() adds HZ * 5 without clamping, exceeding
MAX_JIFFY_OFFSET.

If GuC acks the schedule disable with 0x4000000000000000L jiffies
remaining, assigning the long return value to int ret folds it to 0 and
falsely triggers xe_gt_reset_async() and a devcoredump.  Clamping
sched_disable_wait_timeout() to MAX_JIFFY_OFFSET and changing ret to long
(along with %ld in xe_devcoredump()) would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214075436.4095=
065-8-himal.prasad.ghimiray@intel.com?part=3D4
