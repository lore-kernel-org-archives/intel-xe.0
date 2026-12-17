Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58ECC606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOar5EHI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CFEA10E5EC;
	Thu, 17 Dec 2026 12:17:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0B9310E5EC;
 Thu, 17 Dec 2026 12:17:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C1C0843B41;
 Thu, 17 Dec 2026 12:17:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865601F00936;
 Thu, 17 Dec 2026 12:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797509857;
 bh=V2D4vHgHMoXPkezv5ClCnxOGeGJ7NuGJOy+IKnIFOM8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZOar5EHIkLkqBG8LeKHYL2hcAdhjfsSSUZNAMpf4YynFkiANAsLJNLeyOPunndJFX
 vVwBTuVTYVKJyLRYy//Ig5dqfpBsmgv1ohSGI3DiYYfBXyWuUCdQuZx+NJB9H/dJEq
 jsA+BnTNxWIxpPvJ9UlUKkYxLQKVk1fBj21kkAXJ7BxwrrftpdBgVG7kIPmG3Ph4LH
 IW3GZhDS2tk67AMw4VnP/vza4SyFFDXs/+P3t97iTx+2xEhGkVxYnCfoifDW2LcEVI
 H6IDGj1sTrv+ue/OrCU79GOiHW3LpE/ZfVC2dDRkF3oSPRub4LDnd1+Z8EkSGWSaPG
 H31qwwSJawb/g==
Message-ID: <sashiko-outbox-275197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] drm/i915/wm: Keep joined pipes together when the
 ddb changes
To: "Mika Kahola" <mika.kahola@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <2613ea58f2ed18db7a4aae3ce44878857c8c4467.1797337994.git.mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <cover.1797337994.git.mika.kahola@intel.com>
 <2613ea58f2ed18db7a4aae3ce44878857c8c4467.1797337994.git.mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:17:37 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/wm: skl_crtc_allocate_ddb() omits PSR2 planes on
  joined peer CRTC
--

commit 9a2fd7f7e688d63511da520facc1e1c6d73a10cf
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/wm: Keep joined pipes together when the ddb changes

This commit extracts intel_joiner_add_crtcs() and calls it from
skl_crtc_allocate_ddb() so that all joined pipes are added to the atomic
state whenever one joined pipe's DDB allocation changes.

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
state when PSR2 or Panel Replay selective fetch is enabled?

intel_plane_atomic_check() -> intel_add_affected_planes() runs before
intel_compute_global_watermarks() -> skl_compute_ddb().  When a modeset
on a third pipe changes only one joined pipe's DDB, the untouched peer's
DDB and watermarks do not change, so it stays in the state with no planes.

intel_psr2_sel_fetch_update() then computes a new partial SU area from
the DDB-changed pipe while skipping plane checks and selective fetch
updates on the peer.  Reprogramming the shared PSR2_MAN_TRK_CTL with
stale SEL_FETCH_PLANE_* registers on the peer corrupts scanout there.

Should the newly added joined peer CRTC also call
intel_plane_add_affected() when enable_psr2_sel_fetch is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797337994.gi=
t.mika.kahola@intel.com?part=3D2
