Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C55606A32E
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6nguk4p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7709710E52E;
	Mon, 14 Dec 2026 10:26:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E131510F4B3;
 Mon, 14 Dec 2026 10:26:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9AE01436A5;
 Mon, 14 Dec 2026 10:26:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9E41F01563;
 Mon, 14 Dec 2026 10:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243992;
 bh=hYs03nZw/J9q+QkKPG/RXpb3NX7nbvoecp1kbA/ueTc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=R6nguk4pLYf3ycDaoPaUjHc2X2RsNDUTU9ZnNX9xLUxzXzaxL4ZlH5PwDXBUZMNnb
 zaWDWHnGXGlOud4G/iCSytQnFYKEV0iQHyEPnhqAb3SEqZ0DvlhSWD3TTRKvrFvxjC
 zF1uFlPizlYNLZtzQxq4sIoh82ezbOA47OkXQSHByMmZnFksxKO3PjgxFMxW7ZeVa+
 j/Wq66dFzJAkPvaivtkzZkILJm37pwQWDx+gJZT5/+E3g0c9rwfdEK8tK6kO5k+nq2
 BKgJz5EOwoo/IACx3o9Zk2etiQJELEOOjEVEFvDNBx1LSHy2hNZ3d2Mcr0fGttVyaI
 R0XuX74G60EYw==
Message-ID: <sashiko-outbox-268301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/16] drm/i915/display: Enable Wa_14027342164 on Xe3p
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-16-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-16-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:26:31 +0000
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
- [Medium] drm/i915/dp: MSA WA mode validation checks only max_bw_config
--

commit 6cdcf988ca3f2b6ff0dc1b953205321c2c16529f
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/display: Enable Wa_14027342164 on Xe3p

This commit adds INTEL_DISPLAY_WA_14027342164 for display version 35 and
enables the MSA placement Data M/N workaround in intel_dp_msa_wa_needed()
for non-eDP 8b/10b SST streams.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 6394205699275..1a9a4dec0e95a 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1866,8 +1866,23 @@ int intel_dp_msa_wa_compute_m_n(const struct intel=
_crtc_state *crtc_state,
>  static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_ms=
t,
>  				   int link_rate)
>  {
> -	/* Wa_14027342164: Enabled by a follow-up change. */
> -	return false;
> +	struct intel_display *display =3D to_intel_display(intel_dp);
> +
> +	if (!intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
> +		return false;
> +
> +	/*
> +	 * The WA doesn't account for eDP specifics today: the link
> +	 * configuration may be fixed, with DSC the compressed bpp isn't
> +	 * lowered and with MSO the link is split into segments. eDP panels
> +	 * generally don't support audio, so excluding eDP shouldn't leave any
> +	 * affected configurations unhandled.
> +	 */
> +	if (intel_dp_is_edp(intel_dp))
> +		return false;
> +
> +	/* The WA applies only to 8b/10b SST */
> +	return !is_mst && !drm_dp_is_uhbr_rate(link_rate);
>  }

[Severity: Medium]
Can enabling Wa_14027342164 here cause intel_dp_mode_valid_format() to
falsely prune valid modes with MODE_CLOCK_HIGH?

intel_dp_mode_valid_format() only evaluates the MSA WA against the single
max_bw_config returned by intel_dp_link_caps_get_max_bw_config().  However,
__intel_dp_msa_wa_compute_m_n() is not monotonic in link rate and lane
count: a faster or wider link reduces Data M and the TU allocation.

With a small TU allocation, shifting right crosses two or more TUs, so
msa_wa_hblank_clks_lost_q16() counts all of H. Blank as lost and forces
shift-left.  For modes with hdisplay <=3D 512, shift-left always returns
-ERANGE (and wider modes can still fail with new_m > n).

For example, a mode with hdisplay=3D500, htotal=3D752, clock=3D34291 kHz on=
 an
audio-capable HBR3 x 4 sink fails at every supported bpp at 810000 kHz / 4
lanes and gets pruned, even though shift-right succeeds at RBR (162000 kHz)
x 2 lanes with 24 bpp where link config selection would accept it.

The same single-config check also affects
intel_dp_msa_wa_mode_valid_with_dsc().  Should mode validation check lower
link rate and lane count configurations when max_bw_config fails the MSA WA?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D15
