Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F05606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOSkKo0e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3D5510E181;
	Thu, 10 Dec 2026 12:54:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19DFD10E181
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:53:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C4D98406D0;
 Thu, 10 Dec 2026 12:53:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9545F1F0092B;
 Thu, 10 Dec 2026 12:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796907236;
 bh=aBZ6VqnrCdXmhnFmgdRTXfOpADHJLcDIuTfm6JmyDz0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EOSkKo0e3VaMYSNR734tpc1nP+2/+prfuXG/FWW1YHedcnex6wdcs7VtiNF5LoHan
 fLHX7bUxRHBkQcZahlEZOt2Z47RP8afZlB8GR/+/TPfBCHhwGYkoA22kZhFNEaOFgn
 Wp8PC9CxjzYN9HlqOBFVq1JNpBNbDCpyRakDzs58L+KV7L3UJT2HdDMwqyNm6t/ObZ
 MW3jaZNmYNyP9yVZjEL9MC3imjWb2GHH0sksseOEu2wWJ0IViB6yMPAXM7Dd2GgTio
 +vVJfHwniWpN12OVIny6KZG+6rQvV2+bQ4IEXnkAQpZNt8G4zWRHo94uf6AjYX9MPz
 WdF3y3pXeYJ8w==
Message-ID: <sashiko-outbox-261093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] drm/xe: Scale schedule-disable waits with the
 preempt timeout
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210120331.3741808-12-himal.prasad.ghimiray@intel.com>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-12-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:53:56 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: sched_disable_wait_timeout() leaves only 1s GuC slack
  above 4s
- [Low] drm/xe: commit message references nonexistent preempt timeout
  queue property
- [Low] drm/xe: 32-bit overflow in sched_disable_wait_timeout()
  DIV_ROUND_UP()
--

commit cf34791d0002514e16528eb393113989f43777f4
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Scale schedule-disable waits with the preempt timeout

This commit scales the GuC schedule-disable wait timeouts in
disable_scheduling_deregister() and guc_exec_queue_timedout_job() based
on the exec queue's preempt_timeout_us, with a 5s floor and a 1s margin.

> so a preempt timeout above 5s, whether from the engine class default, sys=
fs
> or the exec queue property, turns every timed out job of such a context
> into a GT reset.

[Severity: Low]
Is the mention of an exec queue property still accurate?  There is no
exec queue property for preempt_timeout_us in include/uapi/drm/xe_drm.h
or exec_queue_set_property_funcs() since 84a1ed5e6756 ("drm/xe/uapi:
Remove unused flags") removed it.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 8ebd2485e1686..c613c27503884 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1375,6 +1375,17 @@ static void handle_deregister_done(struct xe_guc *=
guc, struct xe_exec_queue *q);
>  		GUC_CONTEXT_##enable_disable,				\
>  	}
> =20
> +/* GuC may take up to the preempt timeout to ack a schedule disable */
> +static long sched_disable_wait_timeout(struct xe_exec_queue *q)
> +{
> +	struct xe_exec_queue *primary =3D xe_exec_queue_multi_queue_primary(q);
> +	u32 preempt_ms =3D DIV_ROUND_UP(READ_ONCE(primary->sched_props.preempt_=
timeout_us),
> +				      USEC_PER_MSEC);

[Severity: Low]
Can DIV_ROUND_UP() overflow on 32-bit builds?  preempt_timeout_us is u32
and USEC_PER_MSEC is 1000L, so on ILP32 the addition wraps to 0 when
CONFIG_DRM_XE_PREEMPT_TIMEOUT_MAX allows values above U32_MAX - 999 and
sysfs sets preempt_timeout_us in [U32_MAX - 998, U32_MAX].

That drops the wait to the 5s minimum instead of ~4295s, causing a
premature GT reset.  Using DIV_ROUND_UP_ULL() or usecs_to_jiffies()
avoids the 32-bit wrap.

> +
> +	return msecs_to_jiffies(max_t(u32, 5 * MSEC_PER_SEC,
> +				      preempt_ms + XE_PREEMPT_TIMEOUT_MARGIN_MS));
> +}

[Severity: Medium]
Does a 1s margin above preempt_timeout_us leave enough slack for GuC once
preempt_timeout_us exceeds 4s?

xe_guc_ct_queue_proc_time_jiffies() budgets up to 4s (4 * HZ) to drain a
full H2G buffer, and guc_exec_queue_wait_suspend_done() keeps the full
HZ * 5 slack on top of preempt_timeout_us.

With a preempt timeout above 4s (for example the 7.5s compute default in
commit "drm/xe: Add a Kconfig default preempt timeout for compute
engines"), any GuC delay over 1s expires wait_event_timeout() in
guc_exec_queue_timedout_job() and triggers a spurious full GT reset.

Using HZ * 5 + usecs_to_jiffies(...), matching
guc_exec_queue_wait_suspend_done(), preserves the 5s GuC response slack.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210120331.3741=
808-8-himal.prasad.ghimiray@intel.com?part=3D4
