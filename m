Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9956606A32C
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 19:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgs9juVJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B08AE10EA26;
	Tue,  1 Dec 2026 19:43:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1656310E9F8;
 Tue,  1 Dec 2026 19:43:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E3A5620CE;
 Tue,  1 Dec 2026 19:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E0B1F000C1;
 Tue,  1 Dec 2026 19:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796154205;
 bh=gD369BEgfLynuEoBw8HmzaYUhnETL5gnN5UhyFUfYCI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Xgs9juVJTVG5kONmNeM2HAyqtgJGzX7+wIKPYUaTzUXfq4CucfdRh70UgI01uj15+
 +sAUVzmH+NU+oZGM4IzZt70nu4wvH7H6fqoLiTGV3UyOtrj220iu6IOguOV55ylvKk
 mU+kHN6QDjZ6lz0dB709jd5Mg8QJ9trWCSzYY+FiLvZqlAb3AWfbc9qEBXjMsIfOQH
 ixG801Or0HyeBADQgZQ1bmi3Yy/f+vZTE/ZIBcUtPwBRNW9PVvNGiRoyVD7rsuU2+n
 bkAvEYF/Zm/rgArWvdZnh20aFatUYRUsJekrxmPtTbGrV/lwFgjW3r6HDaBIWOeVQa
 enpQeI385e1ew==
Message-ID: <sashiko-outbox-244100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] drm/i915/de: Use raw readl()/writel()/etc for
 register access in display
To: "Ville Syrjala" <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261201192737.13451-5-ville.syrjala@linux.intel.com>
References: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
 <20261201192737.13451-5-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:43:25 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/de: missing Wa_15015404425 flush in ptl_mmio_funcs
  on PTL A-step
- [Low] drm/i915/de: missing assert_display_rpm_held() in 8-bit and
  16-bit MMIO helpers
--

commit e8135e4c35609a69906e1d35188298d3836a144f
Author: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

drm/i915/de: Use raw readl()/writel()/etc for register access in display

This commit replaces the remaining intel_uncore_{read,write}*() calls in
the display MMIO helpers with direct readb()/writeb()/readw()/readl()/
writel() accesses and implements Wa_15015404425 in intel_de.c for Lunar
Lake.

> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i9=
15/display/intel_de.c
> index 658380cb8973b..d65f68b649d1d 100644
> --- a/drivers/gpu/drm/i915/display/intel_de.c
> +++ b/drivers/gpu/drm/i915/display/intel_de.c
[ ... ]
> @@ -149,6 +144,12 @@ int intel_de_wait_for_clear_ms(struct intel_display =
*display, intel_reg_t reg,
>  	return intel_de_wait_ms(display, reg, mask, 0, timeout_ms, NULL);
>  }
> =20
> +static __always_inline void __iomem *
> +__intel_de_mmio_for_reg(struct intel_display *display, intel_reg_t reg)
> +{
> +	return display->mmio.regs + intel_reg_offset(reg);
> +}
> +
>  u8 intel_de_read8(struct intel_display *display, intel_reg_t reg)
>  {
>  	u8 val;
> @@ -156,7 +157,7 @@ u8 intel_de_read8(struct intel_display *display, inte=
l_reg_t reg)
>  	/* this is only used on VGA registers (possible on pre-g4x) */
>  	drm_WARN_ON(display->drm, DISPLAY_VER(display) >=3D 5 || display->platf=
orm.g4x);
> =20
> -	val =3D intel_uncore_read8(__to_uncore(display), reg);
> +	val =3D readb(__intel_de_mmio_for_reg(display, reg));
>  	trace_intel_reg_rw(false, reg, val, sizeof(val));
> =20
>  	return val;
> @@ -167,7 +168,7 @@ void intel_de_write8(struct intel_display *display, i=
ntel_reg_t reg, u8 val)
>  	drm_WARN_ON(display->drm, DISPLAY_VER(display) >=3D 5 || display->platf=
orm.g4x);
> =20
>  	trace_intel_reg_rw(true, reg, val, sizeof(val));
> -	intel_uncore_write8(__to_uncore(display), reg, val);
> +	writeb(val, __intel_de_mmio_for_reg(display, reg));
>  }
> =20
>  u16 intel_de_read16(struct intel_display *display, intel_reg_t reg)
> @@ -177,7 +178,7 @@ u16 intel_de_read16(struct intel_display *display, in=
tel_reg_t reg)
>  	/* this is only used on MCHBAR registers on pre-SNB */
>  	drm_WARN_ON(display->drm, DISPLAY_VER(display) >=3D 6);
> =20
> -	val =3D intel_uncore_read16(__to_uncore(display), reg);
> +	val =3D readw(__intel_de_mmio_for_reg(display, reg));
>  	trace_intel_reg_rw(false, reg, val, sizeof(val));
> =20
>  	return val;

[Severity: Low]
Should intel_de_read8(), intel_de_write8(), and intel_de_read16() call
assert_display_rpm_held(display) like __intel_de_read() and
__intel_de_write() do?

Previously, intel_uncore_read8(), intel_uncore_write8(), and
intel_uncore_read16() checked assert_rpm_wakelock_held() via
GEN2_READ_HEADER and GEN2_WRITE_HEADER, so replacing them directly with
readb(), writeb(), and readw() drops the runtime PM wakelock assertion for
8-bit VGA and 16-bit MCHBAR accesses.

[ ... ]

> @@ -533,11 +568,31 @@ static void lnl_mmio_write(struct intel_display *di=
splay, intel_reg_t reg, u32 v
>  #undef LNL_MMIO_FLAGS
> =20
>  static const struct intel_mmio_funcs lnl_mmio_funcs =3D {
> -	.read_fw =3D i9xx_mmio_read_fw,
> +	.read_fw =3D lnl_mmio_read_fw,
>  	.read =3D lnl_mmio_read,
>  	.write =3D lnl_mmio_write,
>  };
> =20
> +#define PTL_MMIO_FLAGS __MMIO_WAKELOCK
> +
> +static u32 ptl_mmio_read(struct intel_display *display, intel_reg_t reg)
> +{
> +	return __intel_de_read(display, reg, PTL_MMIO_FLAGS);
> +}
> +
> +static void ptl_mmio_write(struct intel_display *display, intel_reg_t re=
g, u32 val)
> +{
> +	__intel_de_write(display, reg, val, PTL_MMIO_FLAGS);
> +}
> +
> +#undef PTL_MMIO_FLAGS
> +
> +static const struct intel_mmio_funcs ptl_mmio_funcs =3D {
> +	.read_fw =3D i9xx_mmio_read_fw,
> +	.read =3D ptl_mmio_read,
> +	.write =3D ptl_mmio_write,
> +};
> +
[ ... ]
> @@ -571,7 +630,9 @@ void intel_de_init(struct intel_display *display)
>  		else
>  			display->mmio.funcs =3D &i9xx_mmio_funcs;
>  	} else {
> -		if (DISPLAY_VER(display) >=3D 20)
> +		if (DISPLAY_VER(display) >=3D 30)
> +			display->mmio.funcs =3D &ptl_mmio_funcs;
> +		else if (DISPLAY_VER(display) >=3D 20)
>  			display->mmio.funcs =3D &lnl_mmio_funcs;
>  		else
>  			display->mmio.funcs =3D &i9xx_mmio_funcs;

[Severity: Medium]
Does selecting ptl_mmio_funcs unconditionally for DISPLAY_VER(display) >=3D=
 30
drop Wa_15015404425 on Panther Lake systems where XE_DEVICE_WA(xe,
15015404425) is active?

In xe_device_wa_oob.rules and xe_wa_oob.rules, 15015404425 is enabled for
PLATFORM(PANTHERLAKE) and only disabled once media_gt is at least stepping
B0 (and after xe_display_init_early() runs during probe):

drivers/gpu/drm/xe/xe_device.c:xe_device_probe() {
	...
	err =3D xe_display_init_early(xe);
	if (err)
		return err;
	...
	if (xe->tiles->media_gt &&
	    XE_GT_WA(xe->tiles->media_gt, 15015404425_disable))
		XE_DEVICE_WA_DISABLE(xe, 15015404425);
}

Before this change, display reads went through xe_mmio_read32() ->
mmio_flush_pending_writes(), which checked XE_DEVICE_WA(mmio->tile->xe,
15015404425).  With ptl_mmio_funcs omitting __MMIO_READ_AFTER_WRITE_WA,
non-posted display reads on Panther Lake with an A-step media/compute die
(or during early display init) can overtake pending posted writes and
return stale register values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201192737.1345=
1-1-ville.syrjala@linux.intel.com?part=3D4
