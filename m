Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E16606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0FcKBS/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF82910F4C0;
	Mon, 14 Dec 2026 10:20:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F29410F4C0;
 Mon, 14 Dec 2026 10:20:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 67F7161FB6;
 Mon, 14 Dec 2026 10:20:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41F81F00936;
 Mon, 14 Dec 2026 10:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243621;
 bh=0iPPa7OcBsNMK/jbYVU+2Hy2ZJJJy3rypwWQVxn6NLA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S0FcKBS/VgvHtcPLGoF4pI/YWO5tQL0ZKtNRfRnmJj2kBW2C8UEcUlnYTs7fSAj1g
 Z7Gs5N8LZ5fTiHpcPNWGbhmaG9HnjzZtbKIcCxMn9WYFNZVOM4ojbtb47doOTp8Zq4
 YUJPnfyEuQPDJtUZOOwMGaoMf+JIFrI6jjgqb71rehPL0F7VasDJjyICivqOVg/RFd
 ycBmcjvfVWH2rv3KYxznI0SvQ6BLj9r/fJqOqdwvzhsF2jSxE9fh13RB19AAb7LyqB
 /QB6MgY56HjcNs+Let/hc6uIFIBTF/JjqaLw+roJ2eQbY9t7AFZPY7w1HttgOVzXom
 hDkGxbGfzVvsg==
Message-ID: <sashiko-outbox-268291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/16] drm/i915/dp: Account for the MSA WA in DSC
 mode validation
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-14-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-14-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:20:20 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/i915/dp: DSC MSA WA validation only tests max_bw_config
- [Low] drm/i915/dp: unclamped pipe_bpp inflates DSC MSA WA bpp search
  bound
--

commit 4f5b973947de9b6140376f2d58cdd263549a49c8
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/dp: Account for the MSA WA in DSC mode validation

This commit adds intel_dp_msa_wa_mode_valid_with_dsc() to check the MSA
placement workaround across valid compressed bpps during DSC mode
validation in intel_dp_mode_valid_format().

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index e785a1488c1ba..add53745ac10a 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3101,6 +3101,49 @@ bool intel_dp_mode_valid_with_dsc(struct intel_con=
nector *connector,
>  					       bw_overhead_flags);
>  }
> =20
> +/*
> + * Check the MSA placement WA for a DSC mode. Start with the minimum com=
pressed
> + * bpp, the most likely to pass as a lower bpp lowers the Data M/N, chec=
king the
> + * higher bpps fitting the link configuration only if it fails.
> + */
> +static bool intel_dp_msa_wa_mode_valid_with_dsc(struct intel_connector *=
connector,
> +						const struct drm_display_mode *mode,
> +						int link_clock, int lane_count,
> +						int mode_clock, int num_joined_pipes,
> +						enum intel_output_format output_format,
> +						int pipe_bpp, int dsc_slice_count)
> +{
> +	struct intel_dp *intel_dp =3D intel_attached_dp(connector);
> +	int min_bpp_x16 =3D intel_dp_compute_min_compressed_bpp_x16(connector,
> +								  output_format);
> +	int max_bpp_x16 =3D compute_max_compressed_bpp_x16(connector,
> +							 mode_clock, mode->hdisplay,
> +							 num_joined_pipes,
> +							 output_format,
> +							 pipe_bpp, INT_MAX);
> +	int step_x16 =3D intel_dp_dsc_bpp_step_x16(connector);
> +	int bpp_x16;
> +
> +	for (bpp_x16 =3D min_bpp_x16; bpp_x16 <=3D max_bpp_x16; bpp_x16 +=3D st=
ep_x16) {

[Severity: Low]
Can passing the unclamped pipe_bpp from intel_dp_mode_valid_format()
cause this loop to accept a DSC mode on a compressed bpp that atomic
modeset cannot use?

intel_dp_mode_valid_format() computes pipe_bpp with U8_MAX, whereas
compute_sink_pipe_bpp() caps max_pipe_bpp to the sink's EDID BPC
(connector->base.display_info.bpc ? : 8) * 3, matching what
intel_dp_msa_wa_mode_valid_uncompressed() does.

On an 8 bpc sink whose DSC DPCD supports 10 or 12 bpc, the non-monotonic
MSA WA can fail for every reachable bpp up to the EDID limit yet pass at
a higher unreachable bpp below max_bpp_x16, leaving an unsupported mode
unpruned until dsc_compute_compressed_bpp() rejects it.

[ ... ]

> @@ -3196,6 +3239,14 @@ intel_dp_mode_valid_format(struct intel_connector =
*connector,
>  								   output_format, pipe_bpp,
>  								   bw_overhead_flags);
>  			}
> +
> +			if (dsc && msa_wa_needed)
> +				dsc =3D intel_dp_msa_wa_mode_valid_with_dsc(connector, mode,
> +									  max_link_clock, max_lanes,
> +									  target_clock,
> +									  num_joined_pipes,
> +									  output_format, pipe_bpp,
> +									  dsc_slice_count);

[Severity: Low]
Could checking the DSC MSA WA only against (max_link_clock, max_lanes)
falsely prune modes that work on a lower-lane or lower-rate link
configuration?

At compute time, dsc_compute_link_config() iterates over all allowed
configurations in intel_dp->link.caps, whereas mode validation only
tests max_bw_config.

Because __intel_dp_msa_wa_compute_m_n() is non-monotonic in link_rate
and lane_count (fewer lanes raise the TU allocation and lower
shift * bits_per_clk), a mode can fail for every bpp on max_bw_config
while passing on a lower-lane configuration with enough bandwidth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D13
