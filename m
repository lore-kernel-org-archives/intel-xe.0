Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CFC606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 11:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiTjQUmF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 103B31121A6;
	Wed,  9 Dec 2026 11:04:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC8DD1121A6
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 11:04:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6C13D40BFD;
 Wed,  9 Dec 2026 11:04:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4E91F0092B;
 Wed,  9 Dec 2026 11:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796814276;
 bh=6Ab8M7EQYxNeFWQF6Gb0q18VgEtt/DSpGvgvVkLCjQY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MiTjQUmFtnQkAbApHi9eV96421WR3amBJ2EW88YKuVN5UoQT3yj9m9+nnQncFHDUi
 wdkxuJIP82vnv+gdx7yWaBwRZNKuvt8VSy4zzMwxoZBu5+WvtqdDSTNAVKpuqhIeP8
 X40FHintDXZs7TdqNFXkbe2WkTjyCoxwOTUmbS1oefRhqtPZYS/EpcXof3/EaVVA4L
 3o+K5M3EnkGStIpoBExoL7ccob3a5qBAfKcIihao4qEHfuR8JJfydF6nhjJZ8qsl21
 haA6VL6sbxZPrAHa24jAy1mCrLFgAtivttH6LaGJ1f7gf6bzDmOnAAsdZFe0H9tPFn
 K125sk0XbWzDA==
Message-ID: <sashiko-outbox-258564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/xe/guc: Test engine activity source selection
 and cache reset
To: "Marcin Bernatowicz" <marcin.bernatowicz@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209104837.3165248-4-marcin.bernatowicz@linux.intel.com>
References: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
 <20261209104837.3165248-4-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:04:35 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: OOB read past function_buffer for inactive VF in engine
  activity
- [High] drm/xe: spinlock_t engine_activity->lock nested under
  raw_spinlock_t in PMU
- [Medium] drm/xe: active ticks rollback in
  engine_activity_reset_function_caches()
- [Low] drm/xe/tests: high-order kunit_kcalloc() in
  engine_activity_test_init()
--

commit 419024cd020e24c08d3f6b531aa22ba0a3e5590e
Author: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

drm/xe/guc: Test engine activity source selection and cache reset

This commit adds KUnit tests for GuC engine activity source selection and
function cache reset, and includes the test file from
xe_guc_engine_activity.c when CONFIG_DRM_XE_KUNIT_TEST is built in.

> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c b/dr=
ivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c
> new file mode 100644
> index 0000000000000..00848d39c0dba
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c
> @@ -0,0 +1,109 @@
> +// SPDX-License-Identifier: GPL-2.0 AND MIT
> +/*
> + * Copyright =C2=A9 2025 Intel Corporation
> + */
> +
> +#include <kunit/test.h>
> +
> +#define TEST_VFS	2
> +
> +static void engine_activity_test_init(struct kunit *test, struct xe_guc_=
engine_activity *ea)
> +{
> +	struct engine_activity_group *eag;
> +
> +	eag =3D kunit_kcalloc(test, TEST_VFS + 2, sizeof(*eag), GFP_KERNEL);

[Severity: Low]
Can this high-order kunit_kcalloc() fail spuriously on fragmented memory?

struct engine_activity_group is ~44 KiB (16 * 32 entries), so allocating
TEST_VFS + 2 groups asks kmalloc_array() for ~176 KiB of physically
contiguous memory (order-6 on 4 KiB pages, above PAGE_ALLOC_COSTLY_ORDER)
with no vmalloc fallback.  Since eag is CPU-only test state, kvcalloc()
paired with a kvfree cleanup action would avoid fragmentation-induced
test failures.

[ ... ]

> +	/* VFs enabled: function 0 switches to its own cache */
> +	ea.num_functions =3D TEST_VFS + 1;
> +	KUNIT_EXPECT_FALSE(test, use_device_source(&ea, 0));
> +	KUNIT_EXPECT_PTR_EQ(test, engine_activity_group(&ea, 0), &ea.eag[0]);
> +	KUNIT_EXPECT_PTR_NE(test, engine_activity_group(&ea, 0), ea.device_eag);

[Severity: High]
Can reading engine activity for an inactive VF read past
function_buffer.activity_bo when only a subset of VFs is enabled?

In commit "drm/xe/guc: Serialize engine activity reads with function buffer
changes", is_function_valid() was changed to accept any fn_id up to
num_activity_group (totalvfs), and xe_pmu.c:event_param_valid() allows
opening PMU events for any function_id up to totalvfs.  When fewer VFs than
totalvfs are enabled (0 < num_functions <=3D fn_id < num_activity_group),
function_buffer.activity_bo is sized to num_functions entries (8192 bytes
each), yet both tick readers only guard against !num_functions:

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

For an inactive VF, execution falls through to get_engine_total_ticks() ->
engine_activity_map(), indexing past the end of function_buffer.activity_bo
vmap and causing an out-of-bounds kernel read (and a page fault on the vmap
guard page on integrated GPUs).  Both xe_guc_engine_activity_active_ticks()
and xe_guc_engine_activity_total_ticks() should check
"if (fn_id && fn_id >=3D engine_activity->num_functions)", and this test
could also cover a partial VF count.

[ ... ]

> +	/* Stale state from a previous function-buffer epoch */
> +	pf->total =3D 1000;
> +	pf->active =3D 50;
> +	pf->running =3D true;
> +	pf->quanta_remainder_ns =3D 99;

[ ... ]

> +	engine_activity_reset_function_caches(&ea, TEST_VFS + 1);

[ ... ]

> +	KUNIT_EXPECT_FALSE(test, pf->running);
> +	KUNIT_EXPECT_EQ(test, pf->active, 0);
> +	KUNIT_EXPECT_EQ(test, pf->quanta_remainder_ns, 0);
> +	KUNIT_EXPECT_NE(test, pf->last_cpu_ts, 0);
> +
> +	/* Accumulators stay monotonic */
> +	KUNIT_EXPECT_EQ(test, pf->total, 1000);

[Severity: Medium]
Does zeroing ea->active without folding it into ea->total cause reported
active ticks to step backwards?

xe_guc_engine_activity_active_ticks() reports ea->total + ea->active both
while active and while VFs are disabled, so a caller observing this engine
before reset sees 1050.  When VFs are re-enabled with a new function
buffer, engine_activity_reset_function_caches() clears ea->active to 0 and
leaves ea->total at 1000, so the next read drops back to 1000.

xe_pmu_event_update() computes local64_add(new - prev, &event->count), so
the 1050-to-1000 drop causes an unsigned 64-bit underflow spike in
event->count.  Folding ea->total +=3D ea->active before clearing ea->active
(and expecting 1050 here) would keep the counter monotonic.

> diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/dr=
m/xe/xe_guc_engine_activity.c
> index 92e2ddde69371..2456570e759d3 100644
> --- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
> +++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
> @@ -609,3 +609,7 @@ int xe_guc_engine_activity_init(struct xe_guc *guc)
>  	return devm_add_action_or_reset(gt_to_xe(gt)->drm.dev, engine_activity_=
fini,
>  					engine_activity);
>  }
> +
> +#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
> +#include "tests/xe_guc_engine_activity_kunit.c"
> +#endif

[Severity: High]
Should engine_activity->lock be a raw_spinlock_t instead of a spinlock_t?

Commit "drm/xe/guc: Serialize engine activity reads with function buffer
changes" added spinlock_t lock to struct xe_guc_engine_activity and
acquires it in xe_guc_engine_activity_active_ticks() and
xe_guc_engine_activity_total_ticks().  Perf PMU callbacks reach both via
xe_pmu.c:read_engine_events() while perf core holds raw_spinlock_t
ctx->lock in __perf_event_read() inside smp_call_function_single() hardirq
IPI context.

Nesting a non-raw spinlock_t inside raw_spinlock_t triggers a lockdep
invalid wait context warning under CONFIG_PROVE_RAW_LOCK_NESTING and sleeps
in atomic context on CONFIG_PREEMPT_RT.  Converting engine_activity->lock
to raw_spinlock_t, matching gtidle->lock in xe_gt_idle_residency_msec(),
would avoid the nesting violation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209104837.3165=
248-1-marcin.bernatowicz@linux.intel.com?part=3D3
