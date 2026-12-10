Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DAC606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFRwAaXG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31922112984;
	Thu, 10 Dec 2026 09:54:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51F8B10E1BC;
 Thu, 10 Dec 2026 09:54:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EAB174058F;
 Thu, 10 Dec 2026 09:54:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EA61F00936;
 Thu, 10 Dec 2026 09:54:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796896460;
 bh=4Ezbjw9NN71dCF4aHhxpg2usccpdthlg0Bs8mY4Ytws=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZFRwAaXG7LRJTIxAhU8EHOQrZai9zwF2Y+BWN2qbhbglTK4jb+/X6yTDFW+7/Gr/f
 oAgBf9EMu1xLEUys5SrzUPFA3136aYmF0PouvGK+nrTsxcDMiGEilkjFrXyQWcMB26
 Cx6XkYPM9jzMzZSeNJo/2Y4hr86HVOaECQ4azwt8fbRe/EUqarcGZzrehY5jPoB4fc
 /Hh53PjTfpNfGiJWeVFs5DFrRCNEa8Oy2S2pJoGHPiJTLVkCxW2QcqDBeSh/JyncNc
 W6m9VqTTeJfAsbyI/MeZbXPOU2gpO5NvYR7GzvHEPDimQGlNSk2zYIkxB1I0IPzP2p
 SI2PMLHyxPRfQ==
Message-ID: <sashiko-outbox-260731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into
 the atomic state
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:54:20 +0000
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
- [Medium] drm/i915: per-flip colorop scan and allocation in
  plane_atomic_check()
--

commit 1968d13321a9033617b11f71e61642f85b2079d5
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/color: Pull the plane's colorops into the atomic state

This commit calls drm_atomic_add_affected_colorops() in
plane_atomic_check() whenever uapi.color_pipeline is set so that
intel_plane_copy_uapi_to_hw_state() sees all colorops for the plane.

> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm=
/i915/display/intel_plane.c
> index 4a430d6a0ba98..6e122eaf0b06c 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c

[ ... ]

> @@ -994,6 +995,13 @@ static int plane_atomic_check(struct intel_atomic_st=
ate *state,
>  					   old_primary_crtc_plane_state,
>  					   new_primary_crtc_plane_state);
> =20
> +	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
> +		ret =3D drm_atomic_add_affected_colorops(&state->base,
> +						       new_primary_crtc_plane_state->uapi.plane);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	intel_plane_copy_uapi_to_hw_state(state,
>  					  new_plane_state,
>  					  new_primary_crtc_plane_state,

[Severity: Medium]
Does calling drm_atomic_add_affected_colorops() unconditionally here add
avoidable per-flip overhead when no color properties change?

plane_atomic_check() runs on every atomic commit, including plain and async
flips.  Whenever color_pipeline is set, drm_atomic_add_affected_colorops()
walks all colorops on the device and allocates, swaps, and frees duplicate
states for the plane's colorops, repeating the scan per joined pipe.

Since plane->mutex for new_primary_crtc_plane_state->uapi.plane is already
held and protects colorop->state, intel_plane_color_copy_uapi_to_hw_state()
could read drm_atomic_get_new_colorop_state(&state->base, iter_colorop) ?:
iter_colorop->state instead of pulling untouched colorops into the state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091340.1257=
377-1-chaitanya.kumar.borah@intel.com?part=3D2
