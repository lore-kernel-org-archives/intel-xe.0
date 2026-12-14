Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B101606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+quym5X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8C3A10E0B8;
	Mon, 14 Dec 2026 05:26:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FFD210E2EB;
 Mon, 14 Dec 2026 05:26:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 61F4660F9A;
 Mon, 14 Dec 2026 05:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28BC1F00936;
 Mon, 14 Dec 2026 05:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797226010;
 bh=ogpSMKRiSyDZgfdb96bbnYKg38J5AAnaVnHpcdEU+yM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S+quym5XSnoR8oSfC9R/IBKFeMYt7B3/HicYtbzhLAHryb3V3qOrWVQbPurxqtAPF
 rk0f3dDKmGpxXDdhSa6/zLgRYTV8UqIkoigeqyjeSEI2KEt3Lo3gaqfqaJMLrmjq3Q
 jKTaRChb+UacEj6blqM0Qfd+BQjy+wleOLHplODZUu0Fwx0MaAbXOg2/hDUtoc3odZ
 SFl6QnLSUxZYyOnQm/RTC7wj4mquIgJGHTe9GAl0lbdrC+7LIEmqG5dnu+KckhExta
 JFM+8L8wPX7Nfa7SFFyVk2dRWtptMpjvjgfhBQ6FJFQO4ukY2UMm8NyC3Mr1zI6uMY
 TpTARA0VcmkAw==
Message-ID: <sashiko-outbox-267842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/18] drm/i915/pipelock: Allow pipelock on Type-C ports
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214050503.1231136-15-suraj.kandpal@intel.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 05:26:49 +0000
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
- [Medium] drm/i915/pipelock: TOCTOU on Type-C mode persistently
  pipelocks mismatched PLLs
--

commit 4067f0629c742caf6a01fa9c779c0e6e84886941
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Allow pipelock on Type-C ports

This commit enables pipelock on Type-C ports by sampling each tile's
target Type-C mode during atomic check and comparing the corresponding
port PLL states when forming pipelock groups.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index 8fdfea85f5ceb..df983df7f420b 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4608,6 +4608,15 @@ static int intel_ddi_compute_config(struct intel_a=
tomic_state *state,
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * TODO: The Type-C mode is only checked at atomic check time, so if it
> +	 * changes before the link is enabled, the tiles could briefly end up
> +	 * on different PLLs.
> +	 */
> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->co=
nnector)))
> +		pipe_config->pipelock.tbt_alt_mode =3D
> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder));
> +
>  	if (display->platform.haswell && crtc->pipe =3D=3D PIPE_A &&
>  	    pipe_config->cpu_transcoder =3D=3D TRANSCODER_EDP)
>  		pipe_config->pfit.force_thru =3D

[Severity: Medium]
Can a Type-C mode change between atomic check and intel_ddi_pre_pll_enable()
leave pipelocked tiles persistently running on mismatched PLLs rather than
only briefly?

CPU0 (modeset)                    CPU1 (HPD / Type-C)
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    reads DP-alt, unlocks tc->lock
  pipelock group formed
                                  HPD live status switches to TBT-alt
intel_ddi_pre_pll_enable()
  intel_tc_port_get_link()
    connects PHY in TBT-alt
  intel_ddi_update_active_dpll()
    switches tile to TBT PLL
intel_ddi_enable_transcoder_func()
  programs GENLOCK_ENABLE         <-- pipelocked across TBT and port PLL

The same mismatch happens without a concurrent HPD change if tc_phy_connect=
()
fails in DP-alt mode and falls back to TC_PORT_TBT_ALT.

Unlike what the TODO suggests, link reset will not recover from this:

drivers/gpu/drm/i915/display/intel_tc.c:__intel_tc_port_link_needs_reset() {
    ...
	ret =3D tc->link_refcount &&
	      tc->mode =3D=3D TC_PORT_DP_ALT &&
	      intel_tc_port_needs_reset(tc);
    ...
}

When a tile connects in TC_PORT_TBT_ALT, __intel_tc_port_link_needs_reset()
returns false and no link reset runs.  The secondary transcoder stays
pipelocked to a primary driven by a different PLL until an unrelated modeset
occurs, risking sync drift or corrupted tiled output.

Checking the acquired Type-C mode against pipelock.tbt_alt_mode in
intel_ddi_pre_pll_enable() and triggering a modeset retry or breaking
pipelock on mismatch would avoid keeping incompatible PLLs locked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214050503.1231=
136-1-suraj.kandpal@intel.com?part=3D14
