Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AA3606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHUP9FAH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E82AF10F472;
	Mon, 14 Dec 2026 10:17:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B2BE10E442;
 Mon, 14 Dec 2026 10:17:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2CB4F45020;
 Mon, 14 Dec 2026 10:17:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4FA21F00936;
 Mon, 14 Dec 2026 10:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243466;
 bh=Ni8W1Mgq08L8uB82X+Ac8l83oMso5lDXGH0j3NYl3cM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SHUP9FAHGeqye4S836LKH0+ZmiyhGvBeTnq3ZE69rH3R92UA1KM6npqEzFw5mpvdO
 4dDJ3lW8w7fpznDVmcWaGwAjA4HULu7SiLrVsqDBtfnbdTMixc93sjh+lD+9892vjW
 m7lbWuP8VEoj3Afe+YEI3bKMNbUOosotqob3alHdEnmQrE4HnfNWwHwEEHLtHIlXIG
 8qfM82Mqkd1rNw2RtnwbcnB3fvHWX6jEfXDd17y+GFJ6VPBx46DJPj3TxB+vznn1cP
 DRFGTN1Ap1Oj+X2o0Z5zhCvxQit2PJNcOnow5fWu3oVGFv3/7sMLU1dOZM/M633WeP
 Abf7rglsmh7/Q==
Message-ID: <sashiko-outbox-268286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/16] drm/i915/dp: Prune uncompressed modes failing
 the MSA WA
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-12-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-12-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:17:45 +0000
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
- [Medium] drm/i915/dp: MSA WA mode pruning only checks max_bw_config,
  rejecting valid modes
- [Low] drm/i915/dp: intel_dp_msa_wa_mode_valid_uncompressed() omits
  DFP/HDMI bpp clamps
--

commit fbbbffdc0bcfc2d96ee872e1f1262d631ce7a571
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/dp: Prune uncompressed modes failing the MSA WA

This commit prunes uncompressed DP modes in intel_dp_mode_valid_format()
when the MSA placement workaround fails at the maximum link configuration
across all pipe bpps that fit the link.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 6cbb7af98521a..f5b54ebb19f21 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1889,6 +1889,64 @@ static bool intel_dp_msa_wa_link_config_valid(stru=
ct intel_dp *intel_dp,

[ ... ]

> +static bool intel_dp_msa_wa_mode_valid_uncompressed(struct intel_dp *int=
el_dp,
> +						    const struct intel_connector *connector,
> +						    const struct drm_display_mode *mode,
> +						    enum intel_output_format output_format,
> +						    int clock, int link_rate, int lane_count,
> +						    int max_rate)
> +{
> +	struct intel_display *display =3D to_intel_display(intel_dp);
> +	int sink_bpc =3D connector->base.display_info.bpc ? : 8;
> +	int max_bpp =3D min(intel_display_max_pipe_bpp(display), sink_bpc * 3);
> +	int bpp;
> +
> +	for (bpp =3D intel_dp_min_bpp(output_format); bpp <=3D max_bpp; bpp +=
=3D 2 * 3) {

[Severity: Low]
Should max_bpp here also account for intel_dp->dfp.max_bpc and downstream
HDMI TMDS/FRL bpc limits?

During link configuration selection, intel_dp_max_bpp() clamps the bpc to
intel_dp->dfp.max_bpc and intel_dp_hdmi_compute_bpc().  Because the MSA
workaround is non-monotonic in bpp, iterating past those limits can allow
an uncompressed mode to pass on an unreachable bpp and stay advertised to
userspace, only to fail atomic modeset with -EINVAL.

[ ... ]

> @@ -1994,6 +2054,13 @@ intel_dp_mode_valid_format(struct intel_connector =
*connector,
>  					   target_clock, mode->hdisplay,
>  					   link_bpp_x16, 0);
> =20
> +	msa_wa_needed =3D intel_dp_msa_wa_mode_needed(intel_dp, connector, max_=
link_clock);
> +	msa_wa_uncompressed_valid =3D !msa_wa_needed ||
> +		intel_dp_msa_wa_mode_valid_uncompressed(intel_dp, connector, mode,
> +							output_format, target_clock,
> +							max_link_clock, max_lanes,
> +							max_rate);

[Severity: Medium]
Can checking only max_bw_config here falsely prune valid uncompressed
modes?

Just like bpp, the MSA workaround result is non-monotonic in link_rate
and lane_count, while intel_dp_compute_link_config_wide() iterates over
all allowed configs in intel_dp->link.caps via for_each_dp_link_config()
(as intel_dp_mode_valid_m_n() does).  For example, a mode with
hactive=3D500, htotal=3D752, clock=3D34291 on an 8 or 10 bpc HBR3 x4 sink f=
ails
at HBR3 x4 for all legal bpps and gets hidden from userspace, even though
it passes at HBR2 x4.

Similarly, if link-training fallback leaves an 8b/10b config as
max_bw_config while a lower-bandwidth UHBR config is still allowed,
checking intel_dp_msa_wa_mode_needed() only for max_link_clock applies
the 8b/10b-only workaround even when the mode fits on the UHBR config.

Iterating over intel_dp->link.caps and accepting the mode if any allowed
link configuration passes (or does not need the workaround) would match
link configuration selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D11
