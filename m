Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B112F606A683
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrZwFju8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 788C2112C68;
	Fri, 18 Dec 2026 08:36:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D5B1112C68;
 Fri, 18 Dec 2026 08:36:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A5F42443E8;
 Fri, 18 Dec 2026 08:36:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6691F000DC;
 Fri, 18 Dec 2026 08:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797582973;
 bh=Mz4Ixd8rxCmkjpuFap8pyIDGPlt6gNzlSbhejn/oj6M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FrZwFju85lGCFxoHlmk9QVg0HL0shR/2OihDDmIUQ7jjv9ZcCDlAe4XlPxZhJDB3O
 4PTGtJsB1WmXN/kXFb5IykK9WzrKF9aVCGZCpZEqotIY0V5IJnPAtPoltb4BsGN7Bn
 KyEZ5RHMcjfm0pZCqGC5T/johj6Qohwcuu5zbPLBdgVD1l1J9DouBENee+g3hACgpB
 O/iLotcoE1skePe5r0f95u3EzefmQLoyboniW878XsFisJWCqR1NJ3WfH4k3Z0WEKk
 /G5roFyGMYuiLhUkiOMN8HjAdsl4IjGzPObVe6o3+4clmwA035IQEl4xg7SNkKegl5
 4+53FJOr635Jg==
Message-ID: <sashiko-outbox-277010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/18] drm/i915/pipelock: Turn PSR, panel replay and
 LOBF off on pipelocked CRTCs
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218082039.3337621-13-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
 <20261218082039.3337621-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:36:13 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: stale DP_SDP_VSC state left after late PSR/PR
  disable
--

commit 494165d1d9dfdc46335b32ab89cd5bd6eb68f855
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked CRTCs

This commit adds an intel_pipelock_enabled() helper and uses it in
intel_psr_compute_config_late() and intel_alpm_lobf_compute_config_late() to
disable PSR, panel replay, and LOBF on pipelocked CRTCs.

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
Does clearing has_panel_replay here leave stale DP_SDP_VSC state in
crtc_state->infoframes?

In intel_dp_compute_config(), intel_dp_compute_vsc_sdp() runs after
intel_psr_compute_config().  On a Panel-Replay-capable DP SST tiled display,
it enables DP_SDP_VSC in crtc_state->infoframes.enable and populates
infoframes.vsc with Panel Replay revision 0x6 (or 0x7 with VSC colorimetry).

At modeset enable, intel_dp_set_infoframes() clears VIDEO_DIP_ENABLE_VSC_HSW
when !crtc_state->has_psr, then calls intel_write_dp_sdp() ->
hsw_write_infoframe().  Because DP_SDP_VSC is still set, it writes the stale
SDP and re-enables VIDEO_DIP_ENABLE_VSC_HSW while Panel Replay is disabled.

intel_dp_sdp_compute_config_late() also still sees DP_SDP_VSC set and
enforces the VSC SDP minimum guardband unnecessarily.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082039.3337=
621-1-suraj.kandpal@intel.com?part=3D12
