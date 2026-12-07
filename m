Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C914606A32D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 23:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbJWI1od
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 626E110E6B8;
	Mon,  7 Dec 2026 23:11:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6AB810E6B8;
 Mon,  7 Dec 2026 23:11:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ECCB5624A3;
 Mon,  7 Dec 2026 23:11:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887BC1F00A04;
 Mon,  7 Dec 2026 23:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796685069;
 bh=sn2YlztVk2XsGEMIXFDfsajbEmRURyUsBpO3p9U1pbc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BbJWI1odrdD+x+/c1InTY4ZOTDm+HRfV8ui1reRDj4tS5Fd/boVb4JT00zFi/4Sub
 naBpPZUzOsOnKRKwaIJsQVjkbL3sTjZP++mvG9QXYNoX9ir5V0bb98a1XqnHxwV1Zt
 5feEoi+YPjenq3tJmdKpAla2RyR3IlhoV583aBdKME14l7i6IQSmdgbIeWCfF7mEsJ
 wxdRVCtGRHmHhTeCUrprZ+Ykx50srXqJkq2MGzc87Nvrkj7PWVd7dCFdQcBNZ0t0qc
 vS56QAUvd/0HY/B7o5Hbx5SdywtwDn/4FkfB8420STcgLQwUXbVhXNquY39wFBQUUe
 1EM+BXxVju4MA==
Message-ID: <sashiko-outbox-255361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/13] drm/i915/ddi_mgr: Verify and restore DDI
 allocations after runtime resume
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-12-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-12-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:11:09 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/ddi_mgr: intel_ddi_mgr_verify_state() fails open on
  iom_lock() error
- [Low] drm/i915/ddi_mgr: intel_dp_aux_transfer() skips resume on stale
  disabled DDI
- [Low] drm/xe/display: direct intel_ddi_mgr_verify_state() call in
  xe_display.c
--

commit f1c4333cfe1a6e411a432e03b580ce80db9c8da7
Author: Imre Deak <imre.deak@intel.com>

drm/i915/ddi_mgr: Verify and restore DDI allocations after runtime resume

This commit verifies and restores legacy DDI allocations in
IOM_DP_RESOURCE_MNG after runtime resume and Xe D3cold resume, tracking
unrestorable DDIs in disabled_ddi_mask and rejecting AUX transfers, TC
operations, and active atomic commits on them.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/d=
rm/i915/display/intel_ddi_mgr.c
> index 3792ca9394f2e..5c8f985ff3a60 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c

[ ... ]

> @@ -225,6 +234,11 @@ intel_ddi_mgr_get_devdata_for_ddi(struct intel_displ=
ay *display, enum port ddi)
> =20
>  bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder)
>  {
> +	struct intel_display *display =3D to_intel_display(encoder);
> +
> +	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
> +		return false;
> +
>  	return !intel_ddi_mgr_is_legacy_pool_encoder(encoder) ||
>  		intel_bios_encoder_supports_dp(encoder->devdata);
>  }

[Severity: Low]
Can this check prevent direct DP AUX transfers from waking the device to
restore a freed legacy DDI?

intel_dp_aux_transfer() calls intel_ddi_mgr_aux_available() and returns
-ENXIO before intel_dp_aux_xfer() acquires runtime PM.  If firmware freed a
previously disabled legacy DDI while the device was runtime suspended, a
direct AUX access such as /dev/drm_dp_aux* sees the stale disabled_ddi_mask
and fails without resuming to run intel_ddi_mgr_verify_state().

Once intel_dp_aux_xfer() wakes and locks the port,
intel_digital_port_connected_locked() -> intel_tc_port_connected() already
checks intel_ddi_mgr_is_ddi_disabled() and aborts if the DDI is still
unavailable.

[ ... ]

> +void intel_ddi_mgr_verify_state(struct intel_display *display)
> +{
> +	struct intel_ddi_mgr *mgr =3D display->ddi_mgr;
> +	u8 old_disabled_ddi_mask, disabled_ddi_mask;
> +	u32 resources;
> +	int err;
> +
> +	if (!intel_ddi_mgr_is_enabled(mgr))
> +		return;
> +
> +	old_disabled_ddi_mask =3D READ_ONCE(mgr->disabled_ddi_mask);
> +
> +	err =3D iom_lock(display);
> +	if (err)
> +		return;
> +
> +	resources =3D intel_de_read(display, IOM_DP_RESOURCE_MNG);
> +	verify_ddi_counts(display, resources);
> +
> +	err =3D verify_ddi_pool(display, resource_to_pool_ddi_mask(resources));
> +	if (err)
> +		goto out;
> +
> +	if (!legacy_ddi_mismatch_mask(mgr, resources))
> +		goto out;
> +
> +	drm_dbg_kms(display->drm,
> +		    "DDIMGR: Legacy DDI allocations changed during runtime suspend: 0x=
%08x\n",
> +		    resources);
> +
> +	resources =3D restore_legacy_allocations(display, resources);
> +
> +out:
> +	iom_unlock(display);
> +
> +	disabled_ddi_mask =3D legacy_ddi_mismatch_mask(mgr, resources);
> +	if (disabled_ddi_mask =3D=3D old_disabled_ddi_mask)
> +		return;
> +
> +	WRITE_ONCE(mgr->disabled_ddi_mask, disabled_ddi_mask);
> +	drm_dbg_kms(display->drm, "DDIMGR: Disabled DDIs: 0x%02x -> 0x%02x\n",
> +		    old_disabled_ddi_mask, disabled_ddi_mask);
> +}

[Severity: Medium]
Does returning early on iom_lock() failure fail open and leave
mgr->disabled_ddi_mask stale?

If iom_lock() times out during runtime or Xe D3cold resume while
disabled_ddi_mask was 0, the driver continues treating unverified legacy
DDIs as owned by display.  Paths such as xe_display_disable_d3cold() ->
drm_mode_config_reset() -> xelpdp_tc_phy_get_hw_state() or later
xelpdp_tc_phy_connect() can then operate on DDIs that firmware cleared or
reassigned while suspended.

Unlike verify_ddi_pool() failure, which still updates disabled_ddi_mask,
iom_lock() failure bypasses it.  Failing closed by marking all recorded
legacy DDIs disabled (for example with legacy_ddi_mismatch_mask(mgr, 0))
until a later resume verifies them would keep those DDIs guarded.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe=
/display/xe_display.c
> index 0f35105b7d29c..795eee2537b9d 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -13,6 +13,7 @@
>  #include <drm/intel/display_member.h>
>  #include <drm/intel/display_parent_interface.h>
> =20
> +#include "intel_ddi_mgr.h"
>  #include "intel_display.h"
>  #include "intel_display_core.h"
>  #include "intel_display_device.h"
> @@ -337,6 +338,12 @@ static void xe_display_disable_d3cold(struct xe_devi=
ce *xe)
> =20
>  	intel_dmc_resume(display);
> =20
> +	/*
> +	 * TODO: Move this to display code, keeping it before
> +	 * drm_mode_config_reset().
> +	 */
> +	intel_ddi_mgr_verify_state(display);
> +
>  	if (intel_display_device_present(display))
>  		drm_mode_config_reset(&xe->drm);

[Severity: Low]
As reported by Jani Nikula on v1 [1], should intel_ddi_mgr_verify_state()
be kept inside shared display code instead of adding an intel_ddi_mgr.h
dependency to xe_display.c?

Unlike i915_drm_resume(), which interleaves i915_gem_resume() between
drm_mode_config_reset() and intel_display_driver_init_hw(),
xe_display_disable_d3cold() runs as a single display block in
xe_pm_runtime_resume() with no interleaved GEM or GT calls, and i915 has no
D3cold runtime resume path.  Moving this sequence (or a D3cold runtime
resume helper alongside intel_display_driver_pm_runtime_resume()) into
intel_display_driver.c avoids exposing intel_ddi_mgr.h to xe without
changing GEM call ordering.

[1] https://lore.kernel.org/r/ba22619bb6a72f0148c62f1ce123fc5c67c37f53@inte=
l.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D11
