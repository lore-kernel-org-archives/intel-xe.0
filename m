Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989AD606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 03:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwCsUIr4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56EF810E037;
	Wed,  9 Dec 2026 03:14:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 263EA10E037;
 Wed,  9 Dec 2026 03:14:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 400AF612BC;
 Wed,  9 Dec 2026 03:14:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56001F00A04;
 Wed,  9 Dec 2026 03:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796786080;
 bh=M9PmaECWyc6haiHLCG6C8ZoxuIK7fWYDi9roXmM7vzg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NwCsUIr46p78Dp/ciZy4kiF9A75FFp9CYJ976Dh9Pb3YhE3jxpbYF8Y0g/kl+aS4B
 W9ztBjceQZT32ByY4/T5ZyWMcl238BeHIKOzHkL4dZqBeLugumEUKWoZGCQGv5IdEe
 gGFeFFKv4R65rKP6hb3zYA+FdN46wvgMggeHC9vdkL1ABZ6b2vUiUkk42HTO3TQBLu
 KgNnEX9pyMDAE8Ov29uwnvdZGOfnbxLNOF5PGO3QgTEXMYqCHK5bBOMbMja8oo6WEv
 xmzYPiXiYWAW/uNSxHKIFVPFEl9PMdjMXK7ObqLQ6FVWa7dth2l3g04Ox4n3iJOGFW
 9Ola88288ZI7g==
Message-ID: <sashiko-outbox-257965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/17] drm/i915/pipelock: Keep SSC and CMRR off on
 pipelock tiles
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209025429.2998691-9-suraj.kandpal@intel.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-9-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:14:40 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: intel_lt_phy_pll_is_ssc_enabled() checks SST tile
  state for DP MST
--

commit 5de1f310abdcb7d0d8f368cf3e5d138c0a27964d
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles

This commit adds intel_pipelock_connector_possible() to identify DP SST
tiles on pipelock-capable platforms, and uses it to disable SSC, CMRR, and
DC balance for those connectors during config computation.

> diff --git a/drivers/gpu/drm/i915/display/intel_lt_phy.c b/drivers/gpu/dr=
m/i915/display/intel_lt_phy.c
> index 86492651b01d5..35fa701eb9bee 100644
> --- a/drivers/gpu/drm/i915/display/intel_lt_phy.c
> +++ b/drivers/gpu/drm/i915/display/intel_lt_phy.c

[ ... ]

> @@ -1338,6 +1339,9 @@ intel_lt_phy_pll_is_ssc_enabled(struct intel_crtc_s=
tate *crtc_state,
>  		if (intel_panel_use_ssc(display)) {
>  			struct intel_dp *intel_dp =3D enc_to_intel_dp(encoder);
> =20
> +			if (intel_pipelock_connector_possible(intel_dp->attached_connector))
> +				return false;
> +
>  			return (intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
>  		}
>  	}

[Severity: Medium]
Can this check the wrong connector for DP MST streams?

intel_crtc_has_dp_encoder() matches INTEL_OUTPUT_DP_MST, where
intel_dp->attached_connector is still the root SST connector with
mst.dp =3D=3D NULL.  Passing it to intel_pipelock_connector_possible()
bypasses the !connector->mst.dp check.

If a tiled DP SST display is replaced by a DP MST device on the same
port, intel_dp_detect() leaves attached_connector->base.has_tile set
until userspace probes the disconnected root SST connector.  An MST
stream enabled before that probe gets ltpll.ssc_enabled =3D false.

A second MST stream enabled on the same port after the probe then
computes ltpll.ssc_enabled =3D true.  Because intel_find_dpll() compares
the full intel_dpll_hw_state with memcmp(), the port PLL cannot be
shared and the commit fails with -EINVAL.

Gating the pipelock check on intel_crtc_has_type(crtc_state,
INTEL_OUTPUT_DP) would avoid consulting attached_connector for MST.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209025429.2998=
691-1-suraj.kandpal@intel.com?part=3D8
