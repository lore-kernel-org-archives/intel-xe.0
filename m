Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AD560A382C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzuSHiwK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA48111330A;
	Fri, 18 Dec 2026 08:43:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B40FD10E338;
 Fri, 18 Dec 2026 08:43:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 382BC62235;
 Fri, 18 Dec 2026 08:43:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D4F1F000D9;
 Fri, 18 Dec 2026 08:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583409;
 bh=86jhfgMS2iJKnZUB8cJvB+6L/w4u+9k01+Va6vWZbU8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OzuSHiwKP0OC6L5rUJCF0Zjnf4xyhQQTbZPbX0pl9zkMzQJpEnZSOuhEaZK+h13uC
 X8Zm2b7YBuKIfg8GEisybcFV4Sa04nFLq9EfmMAIJZtaska1GfFowL7iTZrv8MorIC
 TSaZ0hUjr/HobgCTT0k3xXmlcNcvsBvNzMZCcRDRIHeWm4gI0jQA1j/cmg6zbD5pQX
 CsUlrKPOZmeO5N/n84UdzuN9ynzf2Ok6PAr+tulLBbAsJCUT+qZG3jcg0z4A+qIaBm
 lODj+5r0HT1xByIvrDGZFOqgcck9PlhvzbPbdfjnKg8i/C/0uAGShrAIbuMIo9L570
 BB8ZoG4GtN8vA==
Message-ID: <sashiko-outbox-277019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 16/18] drm/i915/pipelock: Equalize the guardband
 across a pipelock group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218082039.3337621-17-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
 <20261218082039.3337621-17-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:43:29 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/pipelock: non-modesetting peer tile skips guardband
  equalization
--

commit 1c163bda43822d71236a0e1e3a24c64d69f07eae
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Equalize the guardband across a pipelock group

This commit drops the guardband equality check from
intel_pipelock_compatible() and raises each pipelocked CRTC's VRR
guardband to the maximum in its group during
intel_pipelock_compute_config().

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 16d2f0d804c4d..c4e74d6a6d092 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -168,7 +169,6 @@ bool intel_pipelock_compatible(const struct intel_crt=
c_state *crtc_state1,
>  		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
>  		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
>  		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> -		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
>  		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
>  		(crtc_state2->infoframes.enable & infoframes_mask) &&
>  		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state=
1),

[ ... ]

> @@ -194,6 +213,10 @@ void intel_pipelock_compute_config(struct intel_crtc=
_state *crtc_state)
>  	 */
>  	crtc_state->update_lrr =3D false;
> =20
> +	guardband =3D pipelock_group_guardband(state, transcoder_mask);
> +	if (guardband !=3D crtc_state->vrr.guardband)
> +		intel_vrr_set_guardband(crtc_state, guardband);

[Severity: Medium]
Can a peer tile CRTC in transcoder_mask skip guardband equalization if it
does not need a modeset?

intel_ddi_port_sync_transcoder_mask() includes any compatible peer tile
CRTC present in the atomic state without checking
intel_crtc_needs_modeset(), while intel_atomic_check_config() only runs
intel_modeset_pipe_config_late() on modesetting CRTCs.

This happens when a DP tunnel bandwidth reduction triggers
__intel_link_bw_reduce_bpp() -> intel_modeset_pipes_in_mask_early() on a
single tile pipe after drm_atomic_helper_check_modeset() has finished,
bypassing intel_modeset_tile_group().

When that peer tile is in the state without a modeset, it keeps its old
vrr.guardband and unsynced state.  Either verify_crtc_state() then hits a
sync_secondaries_mask mismatch warning on the primary, or the secondary
enables pipelock against a primary running a different guardband.

Requiring intel_crtc_needs_modeset() in
intel_ddi_port_sync_transcoder_mask() would avoid pairing with a
non-modesetting peer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082039.3337=
621-1-suraj.kandpal@intel.com?part=3D16
