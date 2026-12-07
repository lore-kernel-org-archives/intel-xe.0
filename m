Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8D4606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 23:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D281L/cR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672BF10EAA2;
	Mon,  7 Dec 2026 23:35:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6859310E6BE;
 Mon,  7 Dec 2026 23:35:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9DB064028A;
 Mon,  7 Dec 2026 23:35:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666861F0093B;
 Mon,  7 Dec 2026 23:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796686534;
 bh=G4vtCx7Fn0G9/VP9PDur7SQAIqW+mAkSfGR/75oRcgk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=D281L/cRjY2drrRsCyhohBFqL4zUj1RjMlUFt59ksokrPOqVZrnpFCSnhTa9P7QD6
 g1GDX2h9vDlQ6AZNzvbd0DdHad8obMzfN9rrPhmSROWxb+WCdURK6NYSpFZR6Q7HcE
 5SHJ4GXIiddxMKjL1dSlHi35xqm9t8QWGSywWyjwNypprQvkCbOITJuJNGtFANJcIQ
 OuoXL+TK7nPRROZAGUS2PRGZIQp00nbO59PgRGMw4Z0CJH5MtJasa8KwsydeOQrrvV
 6wUhg+y3mt6pwAKFO4lcUYOeHP9iq7TN0eRaGhJCmPpMCQ+Ib7aM5acwlu+J3UQXzj
 VNWMN494DVnKg==
Message-ID: <sashiko-outbox-255394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/13] drm/i915/ddi_mgr: Handle DDI pool system
 suspend and resume
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-13-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-13-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:35:34 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915: unavailable DDI connector aborts
  __intel_display_driver_resume()
- [Medium] drm/i915: stale or clobbered lane_reversal in
  resume_ddi_resource()
- [Medium] drm/xe/pm: direct_complete skips intel_ddi_mgr_resume() on
  integrated GPUs
- [Low] drm/i915: intel_ddi_mgr_resume() called directly outside display
  code
--

commit c61dd74e3d1a175533ff3203fabe1b253c8e30d5
Author: Imre Deak <imre.deak@intel.com>

drm/i915/ddi_mgr: Handle DDI pool system suspend and resume

This commit adds system suspend and resume handling for the dynamic DDI
pool, disconnecting HDMI DDC proxies on suspend and rebuilding legacy DDI
routes, HPD sources, and encoder state on resume.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/d=
rm/i915/display/intel_ddi_mgr.c
> index 5c8f985ff3a60..35924f8facfdb 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c

[ ... ]

> +static void resume_ddi_resource(struct intel_display *display,
> +				struct intel_encoder *encoder,
> +				const struct intel_ddi_route *old_route)
> +{
> +	struct intel_ddi_mgr *mgr =3D display->ddi_mgr;
> +	struct intel_digital_port *dig_port =3D enc_to_dig_port(encoder);
> +	const struct intel_ddi_route *new_route =3D &mgr->route[encoder->port -=
 PORT_TC1];
> +
> +	encoder->devdata =3D intel_ddi_mgr_get_devdata_for_ddi(display, encoder=
->port);
> +	dig_port->lane_reversal =3D intel_ddi_mgr_encoder_has_lane_reversal(enc=
oder);
> +
> +	if (mgr->enabled && old_route->mode =3D=3D new_route->mode &&
> +	    old_route->phy =3D=3D new_route->phy)
> +		return;

[Severity: Medium]
Can this set a stale dig_port->lane_reversal on a reassigned DDI, or clear
boot-detected lane reversal after S3/S4?

intel_ddi_buf_disable() clears only DDI_BUF_CTL_ENABLE during suspend,
leaving DDI_BUF_PORT_REVERSAL latched in DDI_BUF_CTL(port).  On s2idle
without DC9, intel_power_domains_suspend() skips display core uninit so
that bit survives suspend.

If configure_ddi_resources() then reassigns the disabled DDI to a legacy
PHY whose VBT has lane_reversal cleared,
intel_ddi_mgr_encoder_has_lane_reversal() still reads DDI_BUF_PORT_REVERSAL
without checking DDI_BUF_CTL_ENABLE, breaking DP/HDMI link training.

Updating dig_port->lane_reversal before the unchanged-route early return
also clobbers boot-detected lane_reversal with false after S3/S4 resets
DDI_BUF_CTL to 0 when VBT omits the flag, even if the DDI stays on the
same legacy PHY.

[ ... ]

> +static void resume_ddi_resources(struct intel_display *display)
> +{
> +	struct intel_ddi_mgr *mgr =3D display->ddi_mgr;
> +	struct intel_ddi_route old_route[INTEL_DDI_MGR_NUM_PORTS];
> +	struct intel_encoder *encoder;
> +	int err;
> +
> +	/* Only normal resume gets here, with HPD masked by IRQ postinstall. */
> +	memcpy(old_route, mgr->route, sizeof(old_route));
> +
> +	err =3D configure_ddi_resources(display, old_route);
> +	WRITE_ONCE(mgr->disabled_ddi_mask, 0);
> +	if (err)
> +		fallback_to_alt(mgr);
> +	else
> +		mgr->enabled =3D true;

[Severity: High]
Does rejecting an unavailable pool connector here abort
__intel_display_driver_resume() for all displays?

When a route changes or fallback_to_alt() runs, a previously active pool
connector (such as HDMI) fails intel_ddi_mgr_connector_available().
__intel_display_driver_resume() restores all pre-suspend CRTCs in one
atomic commit, and intel_digital_connector_atomic_check() returns -ENODEV.

Because that commit fails as a whole, intel_display_driver_pm_resume() only
logs the error and drops the duplicated state, leaving every CRTC disabled
after resume, including unaffected outputs like an internal eDP panel or
working DP display.

Detaching unavailable connectors (and disabling CRTCs left without
connectors) from the duplicated state before committing would let the
remaining displays restore.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i9=
15_driver.c
> index 017871b9aaa2d..fb78a743fb633 100644
> --- a/drivers/gpu/drm/i915/i915_driver.c
> +++ b/drivers/gpu/drm/i915/i915_driver.c
> @@ -54,6 +54,7 @@
>  #include "display/i9xx_display_sr.h"
>  #include "display/intel_cdclk.h"
>  #include "display/intel_crtc.h"
> +#include "display/intel_ddi_mgr.h"
>  #include "display/intel_display_device.h"
>  #include "display/intel_display_driver.h"
>  #include "display/intel_display_power.h"
> @@ -1243,6 +1244,12 @@ static int i915_drm_resume(struct drm_device *dev)
>  	 */
>  	intel_irq_resume(dev_priv);
> =20
> +	/*
> +	 * TODO: Move this to display code, keeping it before
> +	 * drm_mode_config_reset().
> +	 */
> +	intel_ddi_mgr_resume(display, false);
> +
>  	if (intel_display_device_present(display))
>  		drm_mode_config_reset(dev);

[Severity: Low]
This isn't a bug, but calling intel_ddi_mgr_resume() directly here and in
xe_display_pm_resume() pulls display/intel_ddi_mgr.h into core i915 code
and duplicates the intel_ddi_mgr_resume() plus drm_mode_config_reset() pair.

Both callers already run those two calls back to back at this site, so
wrapping them in a shared display driver helper in intel_display_driver.h
would keep intel_ddi_mgr.h internal to display code and avoid the TODO
without changing the resume order relative to i915_gem_resume().

> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe=
/display/xe_display.c
> index 795eee2537b9d..590a6617a0933 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -298,6 +298,12 @@ void xe_display_pm_resume(struct xe_device *xe, bool=
 suspend_failed)
> =20
>  	intel_dmc_resume(display);
> =20
> +	/*
> +	 * TODO: Move this to display code, keeping it before
> +	 * drm_mode_config_reset().
> +	 */
> +	intel_ddi_mgr_resume(display, suspend_failed);
> +
>  	if (intel_display_device_present(display))
>  		drm_mode_config_reset(&xe->drm);

[Severity: Medium]
Can PCI direct_complete skip intel_ddi_mgr_resume() on Xe integrated GPUs?

xe_pm_runtime_init() only sets DPM_FLAG_NO_DIRECT_COMPLETE for IS_DGFX(xe),
and xe_pm_ops has no .prepare callback.  If a runtime-suspended integrated
DISPLAY_VER >=3D 35 GPU enters suspend in PCI_D3hot with device_may_wakeup()
false and no backlight child, direct_complete skips xe_pci_resume().

If firmware changes DDI assignments during suspend, the next runtime resume
only calls intel_ddi_mgr_verify_state(), which cannot adopt reassigned DDIs
or refresh HPD/DDC/TC/VBT routes.  Those DDIs are marked in
mgr->disabled_ddi_mask, leaving the legacy ports disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D12
