Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E738A606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIbfLAqz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE93410F4BE;
	Mon, 14 Dec 2026 10:18:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70AA410F4BC;
 Mon, 14 Dec 2026 10:18:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5732440A6D;
 Mon, 14 Dec 2026 10:18:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EAFD1F00936;
 Mon, 14 Dec 2026 10:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243501;
 bh=Ggo49czkZ4fMcvm8Qj/pPWjmOD2q5GiNGG0XTc3K0j8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WIbfLAqzHjyfaREGhOUKCiBFc5/+YwoDz/4rWD4BxbhGzBgW6Aq/8ennGutWhl6Vh
 kmXK2KCQTuVEZzy6l4OjJGJDSo0MLnTgbg33l14SMrRW2wNYbpY5vA3tfaEex18Xom
 ilJGXBOStyRyXLw7GxObn3EiWxNUCz8NNOFfpn1tjGMtZcbRFSpFQC66ArNrf5tz0l
 LUIUkuMBmRogYZTDM1kak/TyuqQe7GYkMYCklKT1GnvyFhNyXaGNWbAQFw3kLCYIkE
 uovNf4hwVkOpORhEP7M2xid68PETn2RR1kptPlHWaANxyayudwl3dJ2aD0GUAYu1c9
 /r9XrrfBEGOng==
Message-ID: <sashiko-outbox-268287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/16] drm/i915/dp: Add the MSA placement Data M/N WA
 computation
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-2-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-2-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:18:20 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: missing full_tus decrement on exact TU boundary
  in msa_wa_end_of_line()
- [Medium] drm/i915/dp: multi-TU shift-right treated as full H. Blank
  loss in msa_wa_hblank_clks_lost_q16()
--

commit 1f51f980122ac9dc0499610caa73d0c95c23f8f4
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/dp: Add the MSA placement Data M/N WA computation

This commit adds intel_dp_msa_wa_compute_m_n() to compute adjusted Data
M/N values for Wa_14027342164 on DP SST links, along with tracking and
dumping whether the data end of line was shifted left.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..e9ce38152455f 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -1385,6 +1386,449 @@ void intel_dp_check_m_n_ratio(const struct intel_=
crtc_state *crtc_state,

[ ... ]

> +static void msa_wa_end_of_line(struct intel_dp_msa_wa_eol *eol,
> +			       u64 active_bits, u64 m, u64 bits_per_clk)
> +{
> +	u64 tu_alloc_den_xN =3D msa_wa_tu_alloc_bits_xN(m, bits_per_clk);
> +	u64 rem_xN;
> +
> +	eol->m =3D m;
> +	eol->full_tus =3D div64_u64_rem(active_bits * MSA_WA_DATA_N, tu_alloc_d=
en_xN, &rem_xN);
> +
> +	/* The last TU is full */
> +	if (!rem_xN)
> +		rem_xN =3D tu_alloc_den_xN;
> +
> +	eol->rem_xN =3D rem_xN;
> +}

[Severity: Medium]
Does msa_wa_end_of_line() double-count the last TU when rem_xN is zero?

When Total_TUs is an exact integer K, setting rem_xN to tu_alloc_den_xN
without decrementing eol->full_tus leaves full_tus at K while rem_xN
already represents the K-th TU.

If the original line ends on a TU boundary with Alloc < 2, the 2-clock
guard band advances new_full_tus to K + 1.  In msa_wa_hblank_clks_lost_q16(=
),
new_full_tus =3D=3D full_tus + 1 then hits Case 2 and undercounts lost H. B=
lank
clocks by 64, allowing shift-right even when basic audio does not fit.

Conversely, if new_eol lands on a TU boundary at the end of the same TU,
Case 2 overcounts lost clocks by 64 and needlessly forces shift-left.  When
eol is on a TU boundary with Alloc >=3D 2, new_full_tus =3D=3D full_tus als=
o hits
the Case 1 fallback and discards all of H. Blank.

Because active_bits > 0 guarantees full_tus >=3D 1 when rem_xN is zero,
decrementing eol->full_tus in the !rem_xN branch restores the TU invariant
and removes the need for the Case 1 fallback.

[ ... ]

> +	/* Audio check: Case 2 */
> +	if (new_full_tus =3D=3D full_tus + 1)
> +		return (MSA_WA_TU_SIZE << MSA_WA_FRAC_SHIFT) - t_eol_q16 + new_d_eol_q=
16;
> +
> +	/* Moved by more than a TU, not expected: all of H. Blank counts as los=
t */
> +	return hblank_clks_q16;
> +}

[Severity: Medium]
Can shift-right legitimately advance by two or more TUs on low-utilization
modes?

In msa_wa_shift_right() Case 2, the 2-clock guard band pushes the line end
by at least 1 + 2 / Alloc TUs, which always crosses two or more TUs when
Alloc <=3D 2 (for example, 640x480@60 at 18 bpp on 4-lane HBR2 or HBR3).

Falling through to return hblank_clks_q16 treats all of H. Blank as lost
and forces shift-left, which also causes __intel_dp_msa_wa_compute_m_n() to
reject valid modes with hactive <=3D 512 with -ERANGE even when H. Blank has
plenty of room for shift-right and audio.

Computing lost clocks for any new_full_tus > full_tus as
((new_full_tus - full_tus) * MSA_WA_TU_SIZE << MSA_WA_FRAC_SHIFT) -
t_eol_q16 + new_d_eol_q16 (clamped to hblank_clks_q16) handles multi-TU
shifts accurately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D1
