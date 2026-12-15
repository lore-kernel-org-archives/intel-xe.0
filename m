Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9E0606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/kQFrQo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DAD410F4CC;
	Tue, 15 Dec 2026 03:40:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A584B10E783;
 Tue, 15 Dec 2026 03:39:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0174560E3F;
 Tue, 15 Dec 2026 03:39:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECC31F00936;
 Tue, 15 Dec 2026 03:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797305998;
 bh=jCz8nz/M/I4D7Hm6Z/sBcpdv3HCOKZsjtdvY76etfnc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=m/kQFrQoBrlRw21lCqAIcpdsub2xTCmJt/0WqzPp+7tnnF6WRW99oElc+RB3nnIlT
 fDBtoteFKu7mB/0lTlHL7vqqGNYQ5r0wt8vUn/9VkQJ7i6zg2bRt7G1Yh8sAjE0ChG
 RSAO78d1ZEntrXyk1yHeiKiCLr4E0baaz6nHifFugQtwU0NHSetKDMrQJ30N10g/Ap
 WUqFTanm66PIm0PMpcR0Q/Z4u/i8WEwwaz/a5RmwKLVIfIfpJURzQ8kZCBNFvoFV2T
 iYPPWyhhNm370iZwHMCF+Km8g3/QTJLpAYIdjzd7Z8dIzRhYEmHXM85XBH3Bl7fLrk
 +K4JfkX9+Aauw==
Message-ID: <sashiko-outbox-269936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 12/18] drm/i915/pipelock: Turn PSR, panel replay and
 LOBF off on pipelocked CRTCs
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215032321.1614255-13-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:39:58 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: stale DP_SDP_VSC state left after late PSR/PR
  disable
--

commit f64113d252ae0555f9856f73aa9898b385b46587
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked CRTCs

This commit adds an intel_pipelock_enabled() helper and uses it to disable
PSR, panel replay, and LOBF during late config on pipelocked CRTCs.

> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index 6c68d63a2c550..dd660cee387ab 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c

[ ... ]

> @@ -4727,6 +4728,16 @@ void intel_psr_compute_config_late(struct intel_dp=
 *intel_dp,
>  	int vblank =3D intel_crtc_vblank_length(crtc_state);
>  	int wake_lines;
> =20
> +	if (intel_pipelock_enabled(crtc_state) &&
> +	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
> +		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pi=
pelock\n");
> +		crtc_state->has_psr =3D false;
> +		crtc_state->has_panel_replay =3D false;
> +		crtc_state->has_sel_update =3D false;
> +		crtc_state->enable_psr2_su_region_et =3D false;
> +		crtc_state->enable_psr2_sel_fetch =3D false;
> +	}
> +
>  	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))
>  		wake_lines =3D crtc_state->alpm_state.aux_less_wake_lines;
>  	else if (intel_psr_needs_alpm(intel_dp, crtc_state))

[Severity: Medium]
Does clearing has_panel_replay here leave DP_SDP_VSC enabled in
crtc_state->infoframes.enable with a stale Panel Replay VSC SDP?

During intel_dp_compute_config(), intel_psr_compute_config() runs before
intel_dp_compute_vsc_sdp().  On a Panel-Replay-capable DP SST tiled display,
that enables DP_SDP_VSC with a Panel Replay VSC header (revision 0x6, or 0x7
with VSC colorimetry) before late config turns Panel Replay off.

At modeset enable, intel_dp_set_infoframes() clears VIDEO_DIP_ENABLE_VSC_HSW
but then calls intel_write_dp_sdp() for DP_SDP_VSC.  Because DP_SDP_VSC is
still set in infoframes.enable, hsw_write_infoframe() re-enables it and
transmits the stale Panel Replay VSC SDP while Panel Replay is disabled.

Clearing DP_SDP_VSC or recomputing the VSC SDP after turning Panel Replay o=
ff
would avoid programming stale SDP state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215032321.1614=
255-1-suraj.kandpal@intel.com?part=3D12
