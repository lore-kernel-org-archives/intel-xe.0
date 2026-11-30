Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EFF606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 05:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WU7DW0bs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 175AE10E590;
	Mon, 30 Nov 2026 05:07:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98DDA10E2CF;
 Mon, 30 Nov 2026 05:06:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9031960A6F;
 Mon, 30 Nov 2026 05:06:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28BE51F000C1;
 Mon, 30 Nov 2026 05:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796015213;
 bh=BJQl2kJkcoaErLmWNA4cgcHyWJN9rpRjVNLK5I1p0tE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WU7DW0bshvIY7BlI4RdLz0MgQEmKb+47xu8k5vu8jOAH7pSw/g8ipo00MFItlx/nE
 tpRQwVt/dd6U6UfCZ7T+9lspyFR+vqgSSEJmZ/k4zN06NqMlLtsvFM83QinjQjkypL
 wTHwMNLuPjH9hA6ZiFPcjESiSRi2HHVtm7ww7kahCN9B43OPLMDQM7h5cAOQY5/M7d
 fgACDQCoRmeg6H1aNpY7qLddghTfzXVu124XcGzBA3y89Raib+ZrKxT1S8svrSS352
 BMDNGYC3vHfTm1tXLbr3F7+qTUHs7Rf150/Ww4a0Qhv1TYpb1urCDugn3/QDNGJDCr
 T2+nxp3tRRg1A==
Message-ID: <sashiko-outbox-240384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/14] drm/i915/dp: Account for the MSA WA in SST link
 config selection
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261130043253.2165877-9-chaitanya.kumar.borah@intel.com>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
 <20261130043253.2165877-9-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 05:06:52 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/i915/dp: unpopulated dsc.slice_config in
  dsc_compute_link_config()
--

commit 176a3332a1936ecf21e99d8e8823baf30a8ec05e
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/dp: Account for the MSA WA in SST link config selection

This commit skips SST link configurations where the MSA placement
workaround causes Data M/N to exceed 1.0, for both uncompressed and DSC
link configuration selection.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 4d871343b902f..4d286fef7748e 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -2590,6 +2625,13 @@ static int dsc_compute_link_config(struct intel_dp=
 *intel_dp,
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

[Severity: High]
Is pipe_config->dsc.slice_config populated when dsc_compute_link_config()
calls intel_dp_msa_wa_link_config_valid()?

intel_dp_dsc_compute_config() runs intel_dp_dsc_compute_pipe_bpp() ->
dsc_compute_compressed_bpp() -> dsc_compute_link_config() before calling
intel_dp_dsc_get_slice_config() to fill pipe_config->dsc.slice_config:

drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_dsc_compute_config() {
    ...
	if (!is_mst) {
		ret =3D intel_dp_dsc_compute_pipe_bpp(intel_dp, pipe_config,
						    conn_state, limits);
		if (ret) {
			drm_dbg_kms(display->drm,
				    "No Valid pipe bpp for given mode ret =3D %d\n", ret);
			return ret;
		}
	}

	if (!intel_dp_dsc_get_slice_config(connector, adjusted_mode->crtc_clock,
					   adjusted_mode->crtc_hdisplay, num_joined_pipes,
					   &pipe_config->dsc.slice_config))
		return -EINVAL;
    ...
}

Because pipe_config->dsc.slice_config is still zeroed here,
intel_dp_msa_wa_compute_m_n() computes dsc_slice_count =3D=3D 0 and
intel_dp_msa_wa_active_bits() takes the uncompressed (!dsc_slice_count)
branch, omitting DSC symbol cycle padding and MSA_WA_DSC_OVRHD_BITS.
dsc_compute_link_config() can then accept a compressed bpp or link
configuration whose actual DSC Data M/N exceeds 1.0 once slice_config is
populated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130043253.2165=
877-1-chaitanya.kumar.borah@intel.com?part=3D8
