Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E519D606A698
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAcF3Sx7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABC6C10E974;
	Fri, 11 Dec 2026 12:38:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD4DB10E974;
 Fri, 11 Dec 2026 12:38:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5025341754;
 Fri, 11 Dec 2026 12:38:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101F61F0093B;
 Fri, 11 Dec 2026 12:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796992709;
 bh=8itXk0dVEFA1uXWXV0r4bgGgxGhsTTqsQOW+k1H42OU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VAcF3Sx7iL32LvMtbwf/IO0yWWdpTvVnYJ7xBIn5Ovb4xQGhqSnha55zm6oyx6ll6
 +5nE09rkHvPhfVUUkbcIavkNUUFgHOCEiW3xzfdeu3+WUxH+bBo96an6NWOkl7e2Im
 SZNh8rtl+acdZz5l18UK6Ca4hFfLm0o66Q2Qa61v/XqaYT/oNn6rbJq5q78vyOtTCf
 MDZAPqIwRYa2HmqrXgexBzehD9o7vnfjGqScm1Udrbh82tGgsHJDFGRxANA9lYv4js
 RMBLvzTx1Hm9PesGr1MWniMHxOzK/3Mr/CpsShR5uJnCakDTKFsbFvYxldN2RQtEVr
 SXBN/2gptuZxA==
Message-ID: <sashiko-outbox-263404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/i915/bios: don't create fake child devices for
 display version 10+
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261211122228.307570-2-jani.nikula@intel.com>
References: <20261211122228.307570-1-jani.nikula@intel.com>
 <20261211122228.307570-2-jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:38:28 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915: uninitialized pipe OOB write in
  intel_modeset_readout_hw_state()
- [Medium] drm/i915: encoderless hsw_crtc_disable() skips
  vblank/transcoder teardown
--

commit 30b16889b5c4f14ccf11d811bccfed761f3fcd1d
Author: Jani Nikula <jani.nikula@intel.com>

drm/i915/bios: don't create fake child devices for display version 10+

This commit restricts init_vbt_missing_defaults() so that fake VBT child
devices are only created when DISPLAY_VER(display) < 10.

> diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/=
i915/display/intel_bios.c
> index 2555a3877a27a..1e8043f717aab 100644
> --- a/drivers/gpu/drm/i915/display/intel_bios.c
> +++ b/drivers/gpu/drm/i915/display/intel_bios.c
> @@ -3122,7 +3122,8 @@ init_vbt_missing_defaults(struct intel_display *dis=
play)
>  	enum port port;
>  	bool fake_child_devices;
> =20
> -	fake_child_devices =3D HAS_DDI(display) || display->platform.cherryview;
> +	fake_child_devices =3D (HAS_DDI(display) || display->platform.cherryvie=
w) &&
> +		DISPLAY_VER(display) < 10;
> =20
>  	drm_dbg_kms(display->drm, "Creating fake child devices on this platform=
: %s\n",
>  		    str_yes_no(fake_child_devices));

[Severity: High]
Can skipping fake child devices trigger an out-of-bounds write to
pmdemand_state->ddi_clocks[] during probe on DISPLAY_VER >=3D 14?

With no VBT and no fake child devices, intel_setup_outputs() registers
zero encoders.  In intel_modeset_readout_hw_state(), the local variable
pipe is only assigned inside for_each_intel_encoder(), so the later
for_each_intel_crtc() loop passes an uninitialized pipe:

drivers/gpu/drm/i915/display/intel_modeset_setup.c:intel_modeset_readout_hw=
_state() {
    ...
		intel_pmdemand_update_port_clock(display, pmdemand_state, pipe,
						 crtc_state->port_clock);
    ...
}

On HAS_PMDEMAND platforms, intel_pmdemand_update_port_clock() indexes
pmdemand_state->ddi_clocks[pipe] without bounds checking, causing an
out-of-bounds heap write during driver probe.  Passing crtc->pipe fixes
the readout bug.

[Severity: Medium]
Does skipping fake child devices leave BIOS-active pipes and DRM vblank
enabled when hsw_crtc_disable() runs without encoders?

On DISPLAY_VER >=3D 10 with a missing VBT and a BIOS-active pipe,
intel_modeset_setup_hw_state() calls intel_crtc_vblank_on() before
intel_sanitize_crtc() invokes intel_crtc_disable_noatomic() ->
hsw_crtc_disable() for the encoderless CRTC.

Because hsw_crtc_disable() only runs intel_crtc_vblank_off(),
intel_disable_transcoder(), and DDI teardown through encoder hooks, all
of those steps are skipped when no encoders are registered.

intel_dpll_sanitize_state() and intel_display_power_sanitize_state()
then power down the DPLL and power wells underneath an active transcoder
and enabled vblank.  This can cause unclaimed MMIO accesses on
DRM_IOCTL_WAIT_VBLANK and vblank warnings on unload or resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211122228.3075=
70-1-jani.nikula@intel.com?part=3D2
