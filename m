Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47846606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 15:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kU+RLjl9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D945B11235A;
	Wed,  9 Dec 2026 15:16:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C242112354;
 Wed,  9 Dec 2026 15:16:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 809CE60F39;
 Wed,  9 Dec 2026 15:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DDEA1F00936;
 Wed,  9 Dec 2026 15:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796829395;
 bh=Ih7izWDBpeuJIZ94XkcbbLvvBORo+2N+iPlVYgZc5/o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kU+RLjl9IKtkLycvjntJol4Za+nBSgHa0nNwZTvnJHo8YWk25TKejnAq85z3PgxjP
 9uAfiC9gf8BC1avREmffNO/dtO+INhDxHVv6JFJFg350FOc4gnjzmv7FX0lxLb1ZxP
 /SPh1WeVkgmeMdzDp6VH5JjiyAnxDs4FjduikdgufYXinRmU8Iup80qLzwOHur4FWb
 zQZypx5N+VDcBIMW22rMk2mzTEJLdiHza+0+nFV/yGJr+qHVcAE94EVdOL1GqBUyE/
 Thk+MV5VGgS32i+dkmLTK1znX87oPzIdsChQDSgdqMdKroF2sykH7SSoLKZKDj54Q4
 /dRgcYPeEoHVQ==
Message-ID: <sashiko-outbox-259018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] drm/i915/wm: Keep joined pipes together when the
 ddb changes
To: "Mika Kahola" <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <bfce34f5a666517525b9d29701634029c7e61c4f.1796827660.git.mika.kahola@intel.com>
References: <20261207145541.1667401-1-mika.kahola@intel.com>
 <cover.1796827660.git.mika.kahola@intel.com>
 <bfce34f5a666517525b9d29701634029c7e61c4f.1796827660.git.mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:16:34 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/wm: skl_crtc_allocate_ddb() omits PSR2 planes on
  joined peer CRTC
--

commit 9a7bc17e4fb9c836c1f9537013ce1d9608e91bbe
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/wm: Keep joined pipes together when the ddb changes

This commit extracts intel_joiner_add_crtcs() and calls it from
skl_crtc_allocate_ddb() so that all pipes in a joiner group are pulled into
the atomic state whenever one of them gets a new DDB allocation.

[ ... ]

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

[Severity: Medium]
Does adding the joined peer CRTC here leave its planes out of the atomic
state when PSR2 or Panel Replay selective fetch is enabled?

In intel_atomic_check(), intel_plane_atomic_check() ->
intel_add_affected_planes() runs before intel_compute_global_watermarks(),
so any joined peer CRTC pulled in by skl_crtc_allocate_ddb() misses the
intel_plane_add_affected() call for enable_psr2_sel_fetch.

When enabling or disabling a third pipe that shares DDB slices only with
the joiner primary (for example pipe A on S1|S2 with pipe D, while
secondary pipe B stays on S3|S4), pipe A's planes are added by
skl_ddb_add_affected_planes() while pipe B gets zero planes in state.

intel_psr2_sel_fetch_update() then computes a non-empty partial SU area
from pipe A's duplicated planes, but skips plane-support checks, Early
Transport cursor alignment, and plane updates on pipe B.

At commit time, PSR2_MAN_TRK_CTL and PIPE_SRCSZ_ERLY_TPT are reprogrammed
for the new SU region while pipe B's SEL_FETCH_PLANE_* and cursor registers
stay stale, corrupting scanout on the secondary pipe.

Should intel_plane_add_affected() also be called for newly added joined
CRTCs that have enable_psr2_sel_fetch set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796827660.gi=
t.mika.kahola@intel.com?part=3D2
