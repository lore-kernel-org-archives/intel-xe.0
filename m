Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE96606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBgIdE3C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6AB510F4CD;
	Mon, 14 Dec 2026 10:15:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4ACAF10F4A5;
 Mon, 14 Dec 2026 10:15:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0BD3A4308C;
 Mon, 14 Dec 2026 10:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5BA61F01564;
 Mon, 14 Dec 2026 10:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243325;
 bh=4duYuOchC9yfts5c5RdTavO7Mr3Wj0sEoG4e9oAkJSY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MBgIdE3C4ey9J9/hgy08vqNXtbTWRuFPZgIL4nc8afzF2SlJBxFch9srn0guHDGWL
 9Ny9yWmUb9zi2j/I+AimJf5fFsaTqhYCVmsCRFtA5NQjb4TIx3pcMkRNGm3gUZUQLh
 byAqmk7z5y6Z/oL8gMlwU3neYhiLmzp7AqUpDFe7t0dd72ZrEZBm3IkjRTS7AS6wks
 LSy57eQiT1NhZO7JYOg3tUh/SsDun7rjeL4yZ+rWNGE4aIkGsAqonyO5FAfFnYgqw2
 NIwGOf+hfSY+FqQTfKhebsWCYR9Waf9KPY/+aNQydba401s3/lx7eRWzLbNKm19bTO
 aeSNrnOtiJUJA==
Message-ID: <sashiko-outbox-268283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/16] drm/i915/dp: Account for the MSA WA in SST
 link config selection
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-11-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-11-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:15:23 +0000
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
- [Medium] drm/i915/dp: stale fec_enable used by MSA WA check in
  dsc_compute_link_config()
- [Low] drm/i915/dp: commit message misstates small H. Active MSA WA
  behavior
- [Low] drm/i915/dp: MSA WA link check omits ELD check in
  intel_audio_compute_config()
--

commit e831d854bc5a44a59a3eb62ad3ee54c77772134b
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/dp: Account for the MSA WA in SST link config selection

This commit adds MSA placement WA validation to DP SST link configuration
selection for both uncompressed and DSC modes, with the WA check stubbed
out to return false until a follow-up patch enables it.

> The WA also fails if a shift left is needed with an H. Active too small
> for the Audio Hblank Early programming. That doesn't depend on the link
> configuration, so no link configuration passes then.

[Severity: Low]
Is this accurate about no link configuration passing when H. Active is too
small?

In __intel_dp_msa_wa_compute_m_n(), the hactive <=3D 128 * 4 check is only
reached when msa_wa_audio_fits() fails and a shift left is needed.
Whether shift right fits audio depends on link_rate, lane_count, and
fec_enable.

A mode with hactive <=3D 512 that fails on a narrower or slower 8b/10b link
can still pass on a wider or faster 8b/10b link, and UHBR links bypass the
8b/10b-only WA altogether.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 6e6298bd1193d..6cbb7af98521a 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> +static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
> +					      const struct intel_crtc_state *crtc_state,
> +					      const struct drm_connector_state *conn_state,
> +					      int link_rate, int lane_count,
> +					      int link_bpp_x16, bool dsc)
> +{
> +	struct intel_encoder *encoder =3D &dp_to_dig_port(intel_dp)->base;
> +	struct intel_link_m_n m_n =3D {};
> +
> +	if (!intel_dp_msa_wa_needed(intel_dp,
> +				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
> +				    link_rate) ||
> +	    !intel_dp_has_audio(encoder, conn_state))
> +		return true;
> +
> +	return intel_dp_msa_wa_compute_m_n(crtc_state, link_rate, lane_count,
> +					   link_bpp_x16, dsc, &m_n) =3D=3D 0;
> +}

[Severity: Low]
Can this apply the MSA WA constraint when audio will not actually be
enabled?

intel_dp_audio_compute_config() sets pipe_config->has_audio only when both
intel_dp_has_audio() and intel_audio_compute_config() succeed.

When force_audio is HDMI_AUDIO_ON on an EDID-less sink (connector->eld[0]
is 0), intel_audio_compute_config() returns false, yet link selection
still enforces the WA and can needlessly skip valid 8b/10b link
configurations or reject the mode.

[ ... ]

> @@ -2625,6 +2660,13 @@ static int dsc_compute_link_config(struct intel_at=
omic_state *state,
>  							     dsc_bpp_x16,
>  							     bw_overhead_flags))
>  				continue;
> +
> +			if (!intel_dp_msa_wa_link_config_valid(intel_dp, pipe_config,
> +							       conn_state,
> +							       link_config.rate,
> +							       link_config.lane_count,
> +							       dsc_bpp_x16, true))
> +				continue;
>  		}
> =20
>  		err =3D 0;

[Severity: Medium]
Can pipe_config->fec_enable be stale here when evaluating 8b/10b DSC link
configurations?

intel_dp_dsc_compute_config() computes pipe_config->fec_enable once up
front, and dsc_compute_link_config() never refreshes it after updating
pipe_config->port_clock.

If dsc_compute_compressed_bpp() tries a UHBR rate for a higher bpp and
fails, intel_dp_mtp_tu_compute_config() clears pipe_config->fec_enable to
false, so subsequent lower-bpp 8b/10b iterations pass fec_enable =3D=3D fal=
se
into intel_dp_msa_wa_compute_m_n().

That omits the FEC Data M factor and FEC H. Blank symbol clocks, allowing
invalid 8b/10b DSC link configurations to pass and leaving FEC disabled on
the selected link.  Refreshing pipe_config->fec_enable via
intel_dp_needs_8b10b_fec(pipe_config, true) in the non-UHBR branch would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D10
