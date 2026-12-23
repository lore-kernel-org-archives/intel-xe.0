Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3F7606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozm5Yrt+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E8E410E0D4;
	Wed, 23 Dec 2026 11:03:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3637F10E0D4;
 Wed, 23 Dec 2026 11:03:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F1E3143B77;
 Wed, 23 Dec 2026 11:03:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B807C1F000D9;
 Wed, 23 Dec 2026 11:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798023800;
 bh=I0ElAlWnKRwakKiwqUnlUmfOomJGFbc/sk/D5LF3qNM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ozm5Yrt+iVB/s4b8oMM20Vpe6J3OfnnNBumAHSD4zUWpmHyU85JEZ1/Lw1eqRVlxM
 3gx7Xp2O5w1QfX/fm90kbFXldwv2Y/h509mOoTCCFnMoVkDY+Rix9D8gnPcKiVZVla
 dMu6RwKaURpjGqm8Q0YgkcmmxDSc2fedN15wQ7l2oOY4JIaqcwlvxMCFn8zy186+z/
 wkXtpZajZZykR8oOMDBb/dzx5ii3WAdgppY4NQGvKC+pFYE6fzbK8z3q1YsTlJ0dPs
 UF9diwKK5eSm94S9fmaV5q6vTdGqq2GcOg1xrhQfSaFrft7jSByrpwsuC6auFseS8h
 FWKIYZOFbsc3Q==
Message-ID: <sashiko-outbox-285946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/2] drm/i915/bw: Start with max QGV peak BW on MTL+
To: "Vidya Srinivas" <vidya.srinivas@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223103821.2225036-3-vidya.srinivas@intel.com>
References: <20261221163905.2214677-1-vidya.srinivas@intel.com>
 <20261223103821.2225036-1-vidya.srinivas@intel.com>
 <20261223103821.2225036-3-vidya.srinivas@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:03:20 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/bw: prerequisite qgv_point_peakbw fix ordered after
  pmdemand change
- [Medium] drm/i915/bw: software qgv_point_peakbw init desyncs from
  pmdemand hardware
- [Low] drm/i915/bw: missing Fixes trailer for
  intel_bw_update_hw_state() bug fix
--

commit f045de044ae582fcc35d52a0f30bb3f10d2c63ae
Author: Vidya Srinivas <vidya.srinivas@intel.com>

> drm/i915/bw: Start with max QGV peak BW on MTL+
>
> Hardware state readout forces SAGV off on all pipes but leaves
> qgv_point_peakbw at 0. A PM Demand update that happens before the QGV
> points get recomputed then requests 0 QCLK GV BW while pipes are still
> active, e.g. when another firmware lit pipe is disabled at boot.
>
> Start with U16_MAX instead, which is what mtl_find_qgv_points() uses
> when SAGV can't be enabled.
>
> Signed-off-by: Vidya Srinivas <vidya.srinivas@intel.com>

[Severity: Low]
This fixes missing qgv_point_peakbw initialization in
intel_bw_update_hw_state() since force_check_qgv was removed.  Should
this include:

  Fixes: 67ad5b9babdc ("drm/i915: Drop force_check_qgv")

> diff --git a/drivers/gpu/drm/i915/display/intel_bw.c b/drivers/gpu/drm/i9=
15/display/intel_bw.c
> index 44024154cb274..e04509eac3783 100644
> --- a/drivers/gpu/drm/i915/display/intel_bw.c
> +++ b/drivers/gpu/drm/i915/display/intel_bw.c
> @@ -1458,6 +1458,13 @@ void intel_bw_update_hw_state(struct intel_display=
 *display)
> =20
>  	bw_state->pipe_sagv_reject =3D 0;
> =20
> +	/*
> +	 * SAGV is initially forced off, match that in the PM Demand
> +	 * request until the QGV points get computed.
> +	 */
> +	if (DISPLAY_VER(display) >=3D 14)
> +		bw_state->qgv_point_peakbw =3D U16_MAX;
> +
>  	for_each_intel_crtc(display, crtc) {
>  		const struct intel_crtc_state *crtc_state =3D
>  			to_intel_crtc_state(crtc->base.state);

[Severity: Medium]
Should this patch be ordered before commit "drm/i915/pmdemand: Use the
pmdemand state's own serialization"?

At that earlier commit, disabling one firmware-lit pipe in a single-CRTC
modeset while another stays active can leave qgv_point_peakbw at 0.
intel_pmdemand_post_plane_update() then drops the hardware register
floor and programs 0 for qclk_gv_bw, risking FIFO underruns.

Because that earlier commit also carries a Fixes: tag while this one
does not, bisecting onto it or backporting it alone exposes this
regression.

[Severity: Medium]
Can setting bw_state->qgv_point_peakbw to U16_MAX here without updating
hardware suppress a needed PM Demand update?

intel_pmdemand_init_pmdemand_params() reads the actual qclk_gv_bw from
XELPDP_INITIATE_PMDEMAND_REQUEST(0), which can be lower than U16_MAX.
If a later plane update or fastset still cannot enable SAGV and no other
PM Demand parameter changes, mtl_find_qgv_points() computes U16_MAX.

intel_bw_pmdemand_needs_update() only compares old and new
bw_state->qgv_point_peakbw, so U16_MAX =3D=3D U16_MAX returns false and
intel_pmdemand_atomic_check() skips programming hardware.  Punit is left
with the stale lower qclk_gv_bw, risking FIFO underruns.

Also, the new comment says SAGV is initially forced off, but
intel_bw_init() only calls icl_force_disable_sagv() on
IS_DISPLAY_VER(display, 11, 13), not DISPLAY_VER >=3D 14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223103821.2225=
036-1-vidya.srinivas@intel.com?part=3D2
