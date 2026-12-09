Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A15606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 11:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEOr+m5l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 584821121AF;
	Wed,  9 Dec 2026 11:04:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FFE11121A6
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 11:04:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0D8EE6222A;
 Wed,  9 Dec 2026 11:04:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D611F0092B;
 Wed,  9 Dec 2026 11:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796814260;
 bh=CutgDwMkskCSR5FvJGdYLIvGgL5a1P1+IkoRKlxFEDI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fEOr+m5l1vVvUphEibMPSvNvbuWXKPRT8AMzV1bX9IAiD5Vir9pS6hyfVvPnTrKgh
 AmhFdokTsJ8BSCAcZEYOFjXm4klqz5ZzSEm61J9ErO6XEGRvlIziGsHGRHyyk/dua6
 cDeFJqFzxiXYxXV0gqkR7pZ64Ac9Ag2bcG2s2tCZH8it2bMJCGlLZuqnymWbGPG+HY
 bmDy6TzAEnhRqwNNUa632L07XXD7RiVv4vhjH+59Hx/EjMzeQWpDAgkdsSqVPkO4kH
 7/bn1iCNXmcZ2GZI8E5G6cua4eoYIEd8Ows8B7k4VJoq8vwvkL7tMBuGta2fVGAi7r
 D5wjgs50acq8g==
Message-ID: <sashiko-outbox-258563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/xe/guc: Serialize engine activity reads with
 function buffer changes
To: "Marcin Bernatowicz" <marcin.bernatowicz@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209104837.3165248-2-marcin.bernatowicz@linux.intel.com>
References: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
 <20261209104837.3165248-2-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:04:20 +0000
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
- [High] drm/xe/guc: OOB read past function_buffer for inactive VFs
- [High] drm/xe/guc: spinlock_t acquired in perf PMU callbacks under
  raw_spinlock_t
- [Medium] drm/xe/guc: hold spin_lock_irqsave across O(num_vfs * 512)
  init loop
--

commit 36df29ef83e7194701083cfb3ec40b685403daa4
Author: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

drm/xe/guc: Serialize engine activity reads with function buffer changes

This commit adds a spinlock to serialize per-function engine activity buffer
allocations and frees with PMU reads, and returns the cached activity counts
for VF IDs when VFs are disabled.

> diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/dr=
m/xe/xe_guc_engine_activity.c
> index 729ce8ac140b6..cfef5d0073b1a 100644
> --- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
> +++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c

[ ... ]

> @@ -362,28 +367,36 @@ static int engine_activity_enable_function_stats(st=
ruct xe_guc *guc, int num_vfs

[ ... ]

> +	/* Publish the buffer only once it is allocated and registered */
> +	spin_lock_irqsave(&engine_activity->lock, flags);
>  	/* skip PF as it was already setup */
> -	for (i =3D 1; i < engine_activity->num_functions; i++)
> +	for (i =3D 1; i < num_functions; i++)
>  		engine_activity_set_cpu_ts(guc, i);
> +	engine_activity->num_functions =3D num_functions;
> +	spin_unlock_irqrestore(&engine_activity->lock, flags);

[Severity: Medium]
Can holding this IRQ-off spinlock across the engine_activity_set_cpu_ts()
loop cause a noticeable interrupt latency spike when enabling VFs?

Each call loops over all GUC_MAX_ENGINE_CLASSES * GUC_MAX_INSTANCES_PER_CLA=
SS
(512) entries and calls ktime_get() per entry.  On a 63-VF PF, that is up to
32,256 ktime_get() calls and ~2.8 MB of writes with local interrupts disabl=
ed
(xe_guc_engine_activity_enable_stats() also runs 512 ktime_get() calls under
the lock).

Follow-up commit "drm/xe/guc: Use separate engine activity caches per count=
er
source" hoists ktime_get() out of the inner loop, but still resets all
num_functions * 512 entries under the IRQ-off lock.  Since inactive VF
timestamps are not read while num_functions is 0, could the initialization
run before taking the lock, or only cover the GT's actual hardware engines?

[ ... ]

> @@ -399,13 +412,27 @@ static int engine_activity_enable_function_stats(st=
ruct xe_guc *guc, int num_vfs
>  u64 xe_guc_engine_activity_active_ticks(struct xe_guc *guc, struct xe_hw=
_engine *hwe,
>  					unsigned int fn_id)
>  {
> +	struct xe_guc_engine_activity *engine_activity =3D &guc->engine_activit=
y;
> +	unsigned long flags;
> +	u64 ticks =3D 0;
> +
>  	if (!xe_guc_engine_activity_supported(guc))
>  		return 0;
> =20
> -	if (!is_function_valid(guc, fn_id))
> -		return 0;
> +	spin_lock_irqsave(&engine_activity->lock, flags);
> +	if (is_function_valid(guc, fn_id)) {
> +		if (fn_id && !engine_activity->num_functions) {
> +			/* VFs disabled: report the last value, don't touch any buffer */
> +			struct engine_activity *ea =3D hw_engine_to_engine_activity(hwe, fn_i=
d);
> +
> +			ticks =3D ea->total + ea->active;
> +		} else {
> +			ticks =3D get_engine_active_ticks(guc, hwe, fn_id);
> +		}
> +	}
> +	spin_unlock_irqrestore(&engine_activity->lock, flags);
> =20
> -	return get_engine_active_ticks(guc, hwe, fn_id);
> +	return ticks;
>  }

[Severity: High]
Can this read past the end of function_buffer.activity_bo when fewer than
totalvfs VFs are enabled?

is_function_valid() now accepts any fn_id < num_activity_group (totalvfs + =
1),
and xe_pmu.c allows opening PMU events for any function_id <=3D totalvfs.  =
When
0 < num_vfs < totalvfs, function_buffer.activity_bo is sized for exactly
num_functions (num_vfs + 1) entries of 8192 bytes with no trailing slack.

For an inactive VF with num_functions <=3D fn_id < num_activity_group,
fn_id && !engine_activity->num_functions is false, so both this function and
xe_guc_engine_activity_total_ticks() index function_buffer by fn_id.
get_engine_total_ticks() then unconditionally reads quanta_ratio out of
bounds, causing a page fault on integrated GPUs or reading adjacent VRAM on
discrete GPUs.

Checking (fn_id && fn_id >=3D engine_activity->num_functions) instead in bo=
th
tick readers would keep inactive VFs off the function buffer.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h b/drivers/=
gpu/drm/xe/xe_guc_engine_activity_types.h
> index 48f69ddefa365..6b73fb8161674 100644
> --- a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h

[ ... ]

> @@ -73,6 +74,9 @@ struct engine_activity_buffer {
>   * struct xe_guc_engine_activity - Data used by engine activity implemen=
tation
>   */
>  struct xe_guc_engine_activity {
> +	/** @lock: serializes buffer selection and software cache updates with =
transitions */
> +	spinlock_t lock;
> +

[Severity: High]
Should engine_activity->lock be a raw_spinlock_t?

xe_guc_engine_activity_active_ticks() and xe_guc_engine_activity_total_tick=
s()
acquire it from Xe PMU callbacks (__xe_pmu_event_read() -> read_engine_even=
ts()),
which perf core invokes while holding raw_spinlock_t perf_event_context::lo=
ck
and in hardirq context (for example __perf_event_read() -> perf_pmu_read()).

Taking a spinlock_t there triggers a lockdep invalid-wait-context warning
under CONFIG_PROVE_RAW_LOCK_NESTING and sleeps in atomic context on
CONFIG_PREEMPT_RT kernels, which is why xe_gt_idle::lock uses raw_spinlock_=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209104837.3165=
248-1-marcin.bernatowicz@linux.intel.com?part=3D1
