Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AF3606A338
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dL9TaA/H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8EA510E794;
	Wed,  9 Dec 2026 11:06:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91B021121B7
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 11:06:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5BB8540489;
 Wed,  9 Dec 2026 11:06:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0E11F0092B;
 Wed,  9 Dec 2026 11:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796814402;
 bh=yhHLGldVL/SuhYg77JwVjajDsQ1Yec/X6jJyly5qSOk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dL9TaA/HXbmKXZU91e5RzRsO4dfaoVyJ4GJN9GJTWdh3jpXb8eyEAnFbcIrZ4NZTK
 L6bc6h3F/rllt2kh2UK1Jm1L8+pX7xRBSceFe3erwa6snhgMYRGwsRfEMvfp/VWNta
 emmWaK2DtFdZHg3NNjEZnt+6ubF+rAV9Rt9LMxQFQ8StN2XbuMHDph4McS4m0gZYuZ
 0y8CgBZVR63CBQ/ugHycj+fBuH2S8N8XNPiilydiWly7mWCb9K4IqkfEDHfHqnZ7lJ
 LnYMUTQT7R23u6d3rdIPszi28aHYX2Hox7mUJRTOmDA4849TOuJeKoh7M/htiDdwml
 auNawouDhz6Qg==
Message-ID: <sashiko-outbox-258565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/xe/guc: Use separate engine activity caches per
 counter source
To: "Marcin Bernatowicz" <marcin.bernatowicz@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209104837.3165248-3-marcin.bernatowicz@linux.intel.com>
References: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
 <20261209104837.3165248-3-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:06:41 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/xe/guc: OOB read past function_buffer for inactive VFs in
  activity ticks
- [High] drm/xe/guc: spinlock_t nested under raw_spinlock_t in PMU
  activity reads
- [Medium] drm/xe/guc: dropping ea->active in cache reset breaks active
  tick monotonicity
- [Low] drm/xe/guc: wasted extra activity group and high-order kmalloc
  in probe
- [Low] drm/xe/guc: long IRQ-off sweep in
  engine_activity_reset_function_caches()
--

commit eb671d4afc4e2e71b4b651e2e834487eabf69d90
Author: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

drm/xe/guc: Use separate engine activity caches per counter source

This commit adds a separate device_eag cache for the device-wide GuC engine
activity buffer, selects buffer and cache via use_device_source(), and
resets per-function raw caches when a new function buffer is registered.

> diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/dr=
m/xe/xe_guc_engine_activity.c
> index cfef5d0073b1a..92e2ddde69371 100644
> --- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
> +++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c

[ ... ]

> @@ -31,12 +43,12 @@ static struct iosys_map engine_activity_map(struct xe=
_guc *guc, struct xe_hw_eng
>  	u16 guc_logical_instance =3D xe_hwe_guc_logical_instance(hwe);
>  	size_t offset;
> =20
> -	if (engine_activity->num_functions) {
> -		buffer =3D &engine_activity->function_buffer;
> -		offset =3D sizeof(struct guc_engine_activity_data) * index;
> -	} else {
> +	if (use_device_source(engine_activity, index)) {
>  		buffer =3D &engine_activity->device_buffer;
>  		offset =3D 0;
> +	} else {
> +		buffer =3D &engine_activity->function_buffer;
> +		offset =3D sizeof(struct guc_engine_activity_data) * index;
>  	}
> =20
>  	offset +=3D offsetof(struct guc_engine_activity_data,

[Severity: High]
Can this read past the end of function_buffer.activity_bo when fewer than
totalvfs VFs are enabled?

is_function_valid() accepts any fn_id up to num_activity_group
(totalvfs + 1), and event_param_valid() in xe_pmu.c allows userspace to
open PMU events for any function_id <=3D totalvfs.  When
1 <=3D num_vfs < totalvfs, function_buffer.activity_bo is allocated for
num_functions =3D num_vfs + 1 entries (8192 * num_functions bytes, an exact
multiple of PAGE_SIZE with no trailing padding), yet both tick readers only
skip the buffer when num_functions is zero:

drivers/gpu/drm/xe/xe_guc_engine_activity.c:xe_guc_engine_activity_total_ti=
cks() {
	...
	if (is_function_valid(guc, fn_id)) {
		if (fn_id && !engine_activity->num_functions)
			ticks =3D hw_engine_to_engine_activity(hwe, fn_id)->quanta;
		else
			ticks =3D get_engine_total_ticks(guc, hwe, fn_id);
	}
	...
}

For an inactive VF (num_functions <=3D fn_id < num_activity_group),
use_device_source() returns false and engine_activity_map() computes an
offset past function_buffer.activity_bo->vmap.  get_engine_total_ticks()
(and get_engine_active_ticks() via metadata_bo) then reads out of bounds
while holding engine_activity->lock with IRQs disabled, hitting the vmalloc
guard page on integrated GPUs or reading adjacent VRAM on discrete GPUs.

Checking "fn_id && fn_id >=3D engine_activity->num_functions" in both
xe_guc_engine_activity_active_ticks() and
xe_guc_engine_activity_total_ticks() would handle both disabled VFs and
partially enabled VF counts without touching function_buffer.

[ ... ]

> @@ -74,13 +86,15 @@ static int allocate_engine_activity_group(struct xe_g=
uc *guc)
>  	 */
>  	num_activity_group =3D IS_SRIOV_PF(xe) ? xe_sriov_pf_get_totalvfs(xe) +=
 1 : 1;
> =20
> -	engine_activity->eag  =3D drmm_kcalloc(&xe->drm, num_activity_group,
> +	/* One more group holds the device-wide source, independent of the func=
tion ones */
> +	engine_activity->eag  =3D drmm_kcalloc(&xe->drm, num_activity_group + 1,
>  					     sizeof(struct engine_activity_group), GFP_KERNEL);
> =20
>  	if (!engine_activity->eag)
>  		return -ENOMEM;
> =20
>  	engine_activity->num_activity_group =3D num_activity_group;
> +	engine_activity->device_eag =3D &engine_activity->eag[num_activity_grou=
p];
> =20
>  	return 0;
>  }

[Severity: Low]
Does allocating num_activity_group + 1 groups unconditionally waste 44 KiB
per GT on non-SR-IOV devices?

Each struct engine_activity_group is ~44 KiB, and drmm_kcalloc() requires
physically contiguous memory.  When !IS_SRIOV_PF(xe), num_functions is
always 0 so eag[0] is unreachable and only device_eag is ever accessed,
bumping the per-GT contiguous allocation from order-4 (64 KiB) to order-5
(128 KiB).  On 63-VF SR-IOV PFs, the extra group also pushes the
contiguous kmalloc to 65 groups (~2.8 MiB, order-10 / 4 MiB), increasing
the risk of -ENOMEM on fragmented hosts.

Allocating the extra group only when IS_SRIOV_PF(xe) is true (pointing
device_eag to &eag[0] in native mode) and using kvcalloc() with a
drmm_add_action_or_reset() cleanup would avoid both the dead memory and the
high-order contiguous allocation.

[ ... ]

> @@ -302,17 +323,40 @@ static int enable_function_engine_activity_stats(st=
ruct xe_guc *guc, u32 num_fun
>  	return xe_guc_ct_send_block(&guc->ct, action, ARRAY_SIZE(action));
>  }
> =20
> -static void engine_activity_set_cpu_ts(struct xe_guc *guc, unsigned int =
index)
> +static void engine_activity_set_cpu_ts(struct engine_activity_group *eag)
>  {
> -	struct xe_guc_engine_activity *engine_activity =3D &guc->engine_activit=
y;
> -	struct engine_activity_group *eag =3D &engine_activity->eag[index];
> +	ktime_t now =3D ktime_get();
>  	int i, j;
> =20
> -	xe_gt_assert(guc_to_gt(guc), index < engine_activity->num_activity_grou=
p);
> -
>  	for (i =3D 0; i < GUC_MAX_ENGINE_CLASSES; i++)
>  		for (j =3D 0; j < GUC_MAX_INSTANCES_PER_CLASS; j++)
> -			eag->engine[i][j].last_cpu_ts =3D ktime_get();
> +			eag->engine[i][j].last_cpu_ts =3D now;
> +}
> +
> +/*
> + * A newly registered function buffer is a new counter epoch: drop every=
thing
> + * cached from the previous one, otherwise stale change numbers can supp=
ress
> + * updates and stale counters produce bogus deltas. Software accumulators
> + * (total, quanta*) are kept so they stay monotonic.
> + */
> +static void engine_activity_reset_function_caches(struct xe_guc_engine_a=
ctivity *engine_activity,
> +						  unsigned int count)
> +{
> +	unsigned int n, i, j;
> +
> +	for (n =3D 0; n < count; n++) {
> +		for (i =3D 0; i < GUC_MAX_ENGINE_CLASSES; i++)
> +			for (j =3D 0; j < GUC_MAX_INSTANCES_PER_CLASS; j++) {
> +				struct engine_activity *ea =3D &engine_activity->eag[n].engine[i][j];
> +
> +				memset(&ea->activity, 0, sizeof(ea->activity));
> +				memset(&ea->metadata, 0, sizeof(ea->metadata));
> +				ea->running =3D false;
> +				ea->active =3D 0;
> +				ea->quanta_remainder_ns =3D 0;
> +			}
> +		engine_activity_set_cpu_ts(&engine_activity->eag[n]);
> +	}
>  }

[Severity: Medium]
Does clearing ea->active here break active tick monotonicity across VF
disable and re-enable?

Both get_engine_active_ticks() and the VFs-disabled branch of
xe_guc_engine_activity_active_ticks() return ea->total + ea->active.  If an
engine was running on the last sample before VFs were disabled, ea->active
holds in-flight ticks that were already returned to callers and will never
be delivered by the newly allocated function buffer.

Dropping ea->active without first folding ea->total +=3D ea->active causes
the next read to jump backwards to ea->total.  xe_pmu_event_update() adds
"new - prev" to event->count assuming monotonic counters, so the unsigned
64-bit subtraction underflows and corrupts the PMU count.

[ ... ]

> @@ -390,11 +435,9 @@ static int engine_activity_enable_function_stats(str=
uct xe_guc *guc, int num_vfs
>  		return ret;
>  	}
> =20
> -	/* Publish the buffer only once it is allocated and registered */
> +	/* Start a fresh epoch for all functions, then publish the buffer */
>  	spin_lock_irqsave(&engine_activity->lock, flags);

[Severity: High]
Should engine_activity->lock be a raw_spinlock_t instead of spinlock_t?

xe_guc_engine_activity_active_ticks() and
xe_guc_engine_activity_total_ticks() acquire engine_activity->lock from
perf PMU callbacks (such as xe_pmu_event_read()) while the perf core holds
raw_spinlock_t perf_event_context.lock in hardirq IPI context
(__perf_event_read()).  Nesting a spinlock_t inside a raw_spinlock_t
triggers a lockdep invalid wait context splat on standard kernels and
sleeps in atomic context on PREEMPT_RT.

Everything inside engine_activity->lock critical sections is atomic, so
using raw_spinlock_t (matching xe_gt_idle.lock) avoids the nesting
violation.

> -	/* skip PF as it was already setup */
> -	for (i =3D 1; i < num_functions; i++)
> -		engine_activity_set_cpu_ts(guc, i);
> +	engine_activity_reset_function_caches(engine_activity, num_functions);
>  	engine_activity->num_functions =3D num_functions;
>  	spin_unlock_irqrestore(&engine_activity->lock, flags);

[Severity: Low]
Could running engine_activity_reset_function_caches() under the
IRQ-disabling lock cause an unnecessary IRQ-off latency spike when enabling
many VFs?

With up to 63 VFs (num_functions =3D 64),
engine_activity_reset_function_caches() walks all 16 * 32 entries twice per
function (~2.75 MiB total) and calls ktime_get() once per function while
local IRQs are disabled, stalling local interrupts and any CPU concurrently
reading Xe PMU engine activity events for that GT.

While num_functions =3D=3D 0, readers only touch device_eag for fn_id =3D=
=3D 0 and
only read ea->total, ea->active, and ea->quanta for fn_id > 0.  Combining
the timestamp update into a single pass (with one ktime_get() call) or
resetting the non-reader-visible fields before taking engine_activity->lock
would keep the IRQ-off window short.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209104837.3165=
248-1-marcin.bernatowicz@linux.intel.com?part=3D2
