Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DF8606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 15:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IP3Br6R0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B55CE10E596;
	Wed,  9 Dec 2026 15:20:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFF27112362
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 15:20:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8BF4A43B4C;
 Wed,  9 Dec 2026 15:20:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5BC1F00A06;
 Wed,  9 Dec 2026 15:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796829636;
 bh=LRA7eHzpGHP74mcCUT1KVM6dIUFrEVpQAHaeK3qnxps=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IP3Br6R0pTIMYitOv/1R8e8TZfMR2Y21UgWh6GHhos5lakYLrGlkI/qdV60y6ObAR
 bPJI/qbl00U6YgBmVIWrpPkwenvjA29uAN5o94KAOEVOSknqnaF/xlytqGlYRcr4Hi
 pBQx2u3DuAUWGeHbLsZnNosQjaCwhpPxeXcdBLqI4y9i7gfszRSoNcF6+ZS3VZgS0+
 rXUU/N5oUN/d+84NiG+s8mqs1/dmSQAAdfBIijz2gTfQHBIWh2mMPGpcdsA0rjI9MS
 A+NMwK1Aebsga2s09AeKLP9lFKr2I1hvrM44w4RS3B2YN9GZkfxKX+sxkLe+oI4dMc
 EkKOZsQV5OWxg==
Message-ID: <sashiko-outbox-259031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/xe/guc: Test engine activity source
 selection and cache reset
To: "Marcin Bernatowicz" <marcin.bernatowicz@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209141748.3248864-4-marcin.bernatowicz@linux.intel.com>
References: <20261209141748.3248864-1-marcin.bernatowicz@linux.intel.com>
 <20261209141748.3248864-4-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:20:35 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/guc: engine_activity_reset_epoch_test() skips
  multi-function reset
--

commit 484c04136c25f5057418bf4bbc581f3516c811c1
Author: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

drm/xe/guc: Test engine activity source selection and cache reset

This commit adds KUnit tests for per-source GuC engine activity cache
selection, inactive function checks, and engine activity cache reset.

> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c b/dr=
ivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c
> new file mode 100644
> index 0000000000000..53cbeda39e7e7
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c

[ ... ]

> +static void engine_activity_reset_epoch_test(struct kunit *test)
> +{
> +	struct engine_activity *pf, *dev;
> +	struct xe_guc_engine_activity ea =3D {};
> +
> +	engine_activity_test_init(test, &ea);
> +
> +	dev =3D &ea.device_eag->engine[0][0];
> +	pf =3D &ea.eag[0].engine[0][0];
> +
> +	/* Device cache holds the pre-switch count from the reported trace */
> +	dev->total =3D 38515173;
> +	dev->activity.active_ticks =3D 38515173;
> +	dev->activity.change_num =3D 7;
> +	dev->metadata.global_change_num =3D 7;
> +
> +	/* Stale state from a previous function-buffer epoch */
> +	pf->total =3D 1000;
> +	pf->active =3D 50;
> +	pf->running =3D true;
> +	pf->quanta_remainder_ns =3D 99;
> +	pf->activity.change_num =3D 5;
> +	pf->activity.active_ticks =3D 42394497;
> +	pf->metadata.global_change_num =3D 5;
> +	pf->metadata.guc_tsc_frequency_hz =3D 19200000;
> +
> +	engine_activity_reset(pf);
> +
> +	/* Raw cache cleared so a recycled change number cannot hide an update =
*/
> +	KUNIT_EXPECT_EQ(test, pf->activity.change_num, 0);
> +	KUNIT_EXPECT_EQ(test, pf->activity.active_ticks, 0);
> +	KUNIT_EXPECT_EQ(test, pf->metadata.global_change_num, 0);
> +	KUNIT_EXPECT_EQ(test, pf->metadata.guc_tsc_frequency_hz, 0);
> +	KUNIT_EXPECT_FALSE(test, pf->running);
> +	KUNIT_EXPECT_EQ(test, pf->active, 0);
> +	KUNIT_EXPECT_EQ(test, pf->quanta_remainder_ns, 0);
> +	KUNIT_EXPECT_NE(test, pf->last_cpu_ts, 0);
> +
> +	/* What was already reported, in-flight estimate included, is not lost =
*/
> +	KUNIT_EXPECT_EQ(test, pf->total, 1050);
> +
> +	/* The device source is not touched by the function reset */
> +	KUNIT_EXPECT_EQ(test, dev->total, 38515173);
> +	KUNIT_EXPECT_EQ(test, dev->activity.active_ticks, 38515173);
> +	KUNIT_EXPECT_EQ(test, dev->activity.change_num, 7);
> +	KUNIT_EXPECT_EQ(test, dev->metadata.global_change_num, 7);
> +}

[Severity: Medium]
Does engine_activity_reset_epoch_test() actually verify multi-function cache
reset or device-cache isolation?

engine_activity_reset(pf) only sees the single engine_activity pointer, not
ea, VF groups in eag[1..TEST_VFS], or device_eag.  The assertions on dev are
tautological and would still pass if engine_activity_reset_function_caches()
clobbered device_eag or skipped VF entries with a bad loop bound.

This also contradicts the commit message, which says the test verifies
resetting all functions while leaving the device cache alone.  In addition,
the accumulated pf->quanta and pf->quanta_ns fields are never populated or
checked for preservation across the reset.

Consider exercising engine_activity_reset_function_caches() over PF and VF
groups with a minimal xe_gt setup, or narrowing the test and commit message
to single-engine reset coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209141748.3248=
864-1-marcin.bernatowicz@linux.intel.com?part=3D3
