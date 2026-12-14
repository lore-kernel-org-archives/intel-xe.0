Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AB4606A331
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l54kVa/h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 584D610F494;
	Mon, 14 Dec 2026 10:13:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DE8610F496;
 Mon, 14 Dec 2026 10:13:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E72260D90;
 Mon, 14 Dec 2026 10:13:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCA9F1F01563;
 Mon, 14 Dec 2026 10:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243195;
 bh=U916wCX/lq3cV/alAOkqfodrYJHt5RiQIzq5t66VOcM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=l54kVa/ht+QAulqPypO/w+DInF9yE61akybGFWHNVqgs+/YX043BL9KT8KTTkTDs8
 XmYJnfOy2C36R8G2PhcBZIBKQ/uOlz2Wv66x0qlXCwuNsakhV8F+yUP850MYlrx8/p
 nibJIF87MZkHWW+KMfxxEYQ5Q8Y/QT5cWL0b0qTa/TTaFKnWkFHldE1hSRk06qDeGX
 25wB4e+hbs0PolTkyqqNVF2tp4qVQLC/4czOa6EvjTqAZ/cOfMb4bBTvAngvU4Px77
 WBBB3aDK/mEuZsNhnQd4h68AYqJyVlGwORL4HOBb978wHf+qb7xN/x2rHS/pgc/xvm
 98sLUw9f3MRWg==
Message-ID: <sashiko-outbox-268276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/16] drm/i915/kunit: Add MSA placement WA Data M/N
 tests
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-4-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-4-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:13:14 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/i915/kunit: shift-left test gap and unchecked
  bypass_m_n_ratio_limit
- [Low] drm/i915/kunit: msa_wa_test_case_desc() duplicates
  KUNIT_ARRAY_PARAM_DESC()
- [Low] drm/i915/kunit: KUNIT_EXPECT_MEMEQ() compares struct
  intel_link_m_n padding
--

commit 3c640e0a0823f66d05ff19e764b4ff74b8de50f0
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/kunit: Add MSA placement WA Data M/N tests

This commit adds KUnit tests for the DP MSA placement workaround Data M/N
computation, covering shift-right, shift-left, DSC, non-DSC, and error case=
s.

> diff --git a/drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c b/=
drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c
> new file mode 100644
> index 0000000000000..ee775b18b5463
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c
> @@ -0,0 +1,189 @@

[ ... ]

> +static void msa_wa_test_case_desc(const struct msa_wa_test_case *t, char=
 *desc)
> +{
> +	strscpy(desc, t->name, KUNIT_PARAM_DESC_SIZE);
> +}
> +
> +KUNIT_ARRAY_PARAM(msa_wa, msa_wa_test_cases, msa_wa_test_case_desc);

[Severity: Low]
Can this use KUNIT_ARRAY_PARAM_DESC(msa_wa, msa_wa_test_cases, name) instea=
d?
include/kunit/test.h already provides that macro to copy a struct member in=
to
desc with strscpy(), avoiding the custom msa_wa_test_case_desc() helper.

[ ... ]

> +static void intel_dp_msa_wa_test_compute_m_n(struct kunit *test)
> +{
> +	const struct msa_wa_test_case *t =3D test->param_value;
> +	const struct intel_link_m_n m_n_init =3D {
> +		.tu =3D 64,
> +		.data_m =3D 1, .data_n =3D 2,
> +		.link_m =3D 3, .link_n =3D 4,
> +		.msa_wa_shift_left =3D true,
> +	};
> +	struct intel_link_m_n m_n =3D m_n_init;

[ ... ]

> +	if (ret) {
> +		/* The M/N state must be left intact on failure. */
> +		KUNIT_EXPECT_MEMEQ(test, &m_n, &m_n_init, sizeof(m_n));
> +
> +		return;
> +	}

[Severity: Low]
Can KUNIT_EXPECT_MEMEQ() compare uninitialized tail padding in struct
intel_link_m_n?

struct intel_link_m_n has five u32 fields and two bools, leaving two bytes =
of
tail padding.  Brace initialization and struct copy do not guarantee zeroing
or copying padding on older compilers without CONFIG_INIT_STACK_ALL_*, which
can cause spurious failures or KMSAN reports on error cases.

Comparing each field explicitly avoids reading padding bytes.

> +
> +	KUNIT_EXPECT_EQ(test, m_n.data_m, t->data_m);
> +	KUNIT_EXPECT_EQ(test, m_n.data_n, MSA_WA_TEST_DATA_N);
> +	KUNIT_EXPECT_EQ(test, m_n.msa_wa_shift_left, t->shift_left);
> +
> +	/* Only the Data M/N is adjusted. */
> +	KUNIT_EXPECT_EQ(test, m_n.tu, m_n_init.tu);
> +	KUNIT_EXPECT_EQ(test, m_n.link_m, m_n_init.link_m);
> +	KUNIT_EXPECT_EQ(test, m_n.link_n, m_n_init.link_n);
> +}

[Severity: Low]
Does initializing m_n_init.msa_wa_shift_left unconditionally to true mask a
missing write on shift-left cases?  When t->shift_left is true, m_n already
holds true before msa_wa_compute_m_n() runs, so initializing it to
!t->shift_left would verify active writes in both directions.

Also, struct intel_link_m_n has a bypass_m_n_ratio_limit field that is
neither given a non-zero sentinel in m_n_init nor checked here to confirm it
remains untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D3
