Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D82A606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFu+YD79
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2B7210E2CA;
	Tue, 15 Dec 2026 12:58:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3E5610E2B2;
 Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D71342A2B;
 Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489401F01569;
 Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797339481;
 bh=ehp7qwDxT4zmXYYh1Nx/RRCtvyfuQrLMojoEePg/CI8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SFu+YD79Rj33WL6f0Pd27chvjWpIJF5c51OOxnngFrLlmwodRMzn0iJoBuFacYS5b
 5TrCM5LTiQf4dMnIfEkd7INisaiTWhVaxxYGDsTG1HPegnTkRL3CrrpbktiAIwDBpi
 54kPE490tPekv3QISbL5dq11cwHp5j5eDFxZk6zZVVLROu13FBm3K9Jb/g99NTDNqg
 UtmJbqx38+oC4NkDcPYS4IoMAngV1wJ3toeHNbg2nXi57V4Dhh1cwlXH7K+gd0oN71
 TCdZrs/QH3yCNez05kquk67qhgJ0bBJWq6viswcLK9SsgCOyliuolcZAQg3ryo5mOk
 KUZhuNzSnN6ww==
Message-ID: <sashiko-outbox-270628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] drm/i915/wm: Keep joined pipes together when the
 ddb changes
To: "Mika Kahola" <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261215124429.2987831-3-mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <20261215124429.2987831-1-mika.kahola@intel.com>
 <20261215124429.2987831-3-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:58:00 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/wm: skl_crtc_allocate_ddb() omits PSR2 planes on
  joined peer CRTC
--

commit 9a1a053b1ddd94103c64e381bfcf58682fedc3ca
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/wm: Keep joined pipes together when the ddb changes

This commit extracts intel_joiner_add_crtcs() from
intel_joiner_add_affected_crtcs() and calls it from
skl_crtc_allocate_ddb() so that all joined pipes are added to the atomic
state whenever one of them gets a new DDB allocation.

> diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/d=
rm/i915/display/skl_watermark.c
> index 08ba0c8e67237..c851a811329b2 100644
> --- a/drivers/gpu/drm/i915/display/skl_watermark.c
> +++ b/drivers/gpu/drm/i915/display/skl_watermark.c
> @@ -577,6 +577,11 @@ skl_crtc_allocate_ddb(struct intel_atomic_state *sta=
te, struct intel_crtc *crtc)
>  	if (IS_ERR(crtc_state))
>  		return PTR_ERR(crtc_state);
> =20
> +	/* Joined pipes are committed as one unit */
> +	ret =3D intel_joiner_add_crtcs(state, crtc_state->joiner_pipes);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * Used for checking overlaps, so we need absolute
>  	 * offsets instead of MBUS relative offsets.

[Severity: Medium]
Does adding the joined peer CRTC here leave its planes out of the atomic
state when enable_psr2_sel_fetch is set?

intel_plane_atomic_check() -> intel_add_affected_planes() runs before
intel_compute_global_watermarks().  When a third pipe modeset changes the
joiner primary's DDB on an active joined PSR2 or Panel Replay display,
neither joined CRTC is in the state yet.

skl_crtc_allocate_ddb() then pulls in the untouched secondary CRTC via
intel_joiner_add_crtcs().  Its own DDB and watermarks do not change, so
skl_ddb_add_affected_planes() adds the primary's planes but leaves the
secondary with zero planes in the state.

Later, intel_psr2_sel_fetch_update() computes a partial SU area from the
primary's planes and reprograms PSR2_MAN_TRK_CTL and PIPE_SRCSZ_ERLY_TPT
while skipping plane checks, cursor alignment, and SEL_FETCH_PLANE_* /
SEL_FETCH_CUR_CTL updates on the secondary, corrupting its scanout.

Should intel_plane_add_affected() also be called for the added joined
CRTCs when enable_psr2_sel_fetch is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215124429.2987=
831-1-mika.kahola@intel.com?part=3D2
