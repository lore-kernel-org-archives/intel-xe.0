Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EF3606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 17:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZcUbJol
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86BA910F7E1;
	Mon, 21 Dec 2026 17:08:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBCD610F7B3;
 Mon, 21 Dec 2026 17:08:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8D671446D9;
 Mon, 21 Dec 2026 17:08:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DAD1F000DA;
 Mon, 21 Dec 2026 17:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797872899;
 bh=2hh/7Z1USSDPc3vcU6tfL7rWRlngf9ACELYxhtOnZuI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cZcUbJolnJUO8eMhjgyosXb+x+GlPQPX6Mi/n2wnmBadCZZzkR65O9vOOeinrYqJf
 L2ZASuy9YL/mdbz7nS3jHDBwc2q0soRaJM/ZoxGAmtWF8tq4O2HKx741/Wly+bmVkO
 xZNAa8IJ7iPkkhG2ecL3icHWYdzJX13VebNiClefZHddZ6Vcnd79qXROENvf0V6g/c
 g77Ujz1OnEHAuxHRwl7jbzg6l4ugcy+ljilGXLHzrXTjN1Rpc0BalTllvRbldPZW17
 NJH66uf7urrYd1gv7lajQgGIiffjeih5EIlIDvZ2YOia1SRFFaQ620fm2OLgLQxlCY
 vaEgbAzFDi1ag==
Message-ID: <sashiko-outbox-281994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/i915/pmdemand: Replace firmware PM Demand
 values on first modeset
To: "Vidya Srinivas" <vidya.srinivas@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221163905.2214677-1-vidya.srinivas@intel.com>
References: <20261221163905.2214677-1-vidya.srinivas@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:08:18 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/i915/pmdemand: flawed fw_params clear check sticks or
  clears prematurely
- [Medium] drm/i915/pmdemand: pulling all CRTCs risks EBUSY and misses
  post-boot
- [Medium] drm/i915/pmdemand: allow_modeset guard misses fastboot
  takeover commits
- [Medium] drm/i915/pmdemand: intel_pmdemand_post_plane_update() skips
  fw_params flush
- [Medium] drm/i915/pmdemand: early exit on joiner secondary skips
  serialization
- [Medium] drm/i915/pmdemand: async lockless fw_params clear races with
  atomic check
- [Medium] drm/i915: intel_pmdemand_fw_params_pending() omits
  allow_modeset check
- [Low] drm/i915/pmdemand: missing Fixes trailer for commit e0aee99015a7
--

commit bf2becdc66fd898a010c75f2379314670c7fad0f
Author: Vidya Srinivas <vidya.srinivas@intel.com>

> drm/i915/pmdemand: Replace firmware PM Demand values on first modeset
>
> When the firmware lit pipe is taken over without a full modeset of all
> CRTCs (e.g. to keep the boot logo), PM Demand keeps the values firmware
> programmed. On PTL that is QCLK GV BW 0xffff, which keeps SAGV disabled
> and memory at its max frequency (~800 mW extra at idle).
>
> Values read out at probe can only be lowered by a serialized commit
> (all CRTCs in the state), other commits use the current register value
> as a floor. If userspace only touches the inherited pipe, that never
> happens and the firmware values stay until suspend/resume.
>
> Pull all CRTCs into the first userspace modeset so it is serialized,
> and compute a real QGV peak BW for it. Skip while another active pipe
> is still inherited to not force a modeset on it, and keep retrying
> until a non-max QCLK GV BW has been written.
>
> Signed-off-by: Vidya Srinivas <vidya.srinivas@intel.com>

[Severity: Low]
This fixes a regression introduced when commit e0aee99015a7 ("drm/i915:
Rework global state serializaiton") stopped adding all CRTCs in
intel_atomic_serialize_global_state() without updating
intel_atomic_global_state_is_serialized().  Should this include:

  Fixes: e0aee99015a7 ("drm/i915: Rework global state serializaiton")

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_pmdemand.c b/drivers/gpu/=
drm/i915/display/intel_pmdemand.c
> index f96545a5b8819..2925205e1ff9d 100644
> --- a/drivers/gpu/drm/i915/display/intel_pmdemand.c
> +++ b/drivers/gpu/drm/i915/display/intel_pmdemand.c

[ ... ]

> @@ -316,6 +319,65 @@ static bool intel_pmdemand_needs_update(struct intel=
_atomic_state *state)
>  	return intel_pmdemand_connector_needs_update(state);
>  }
> =20
> +/*
> + * Firmware may leave PM Demand at its max (QCLK GV BW 0xffff keeps SAGV
> + * off). Those values can only be lowered by a serialized commit (all
> + * CRTCs in the state), otherwise the current register value acts as a
> + * floor. If the firmware lit pipe is taken over without such a commit,
> + * the firmware values stay until the next suspend/resume.
> + */
> +bool intel_pmdemand_fw_params_pending(struct intel_atomic_state *state)
> +{
> +	struct intel_display *display =3D to_intel_display(state);
> +
> +	return HAS_PMDEMAND(display) && !state->internal &&
> +		READ_ONCE(display->pmdemand.fw_params) &&
> +		intel_atomic_global_state_is_serialized(state);
> +}

[Severity: Medium]
Should intel_pmdemand_fw_params_pending() also check
state->base.allow_modeset?

intel_atomic_global_state_is_serialized() returns true whenever every
CRTC is in the commit, regardless of allow_modeset.  On a 4-display
setup on a 4-pipe system while fw_params is true, every non-modeset page
flip will trigger intel_bw_atomic_check() and
intel_pmdemand_atomic_check() to duplicate four global states (bw,
pmdemand, dbuf, cdclk), recalculate QGV points, and lock and swap both
bw and pmdemand global states on every frame.

> +
> +/* Pull all CRTCs into the first userspace modeset to replace them. */
> +int intel_pmdemand_add_crtcs_for_fw_params(struct intel_atomic_state *st=
ate)
> +{
> +	struct intel_display *display =3D to_intel_display(state);
> +	struct intel_crtc *crtc;
> +	int ret;
> +
> +	if (!HAS_PMDEMAND(display) || state->internal ||
> +	    !state->base.allow_modeset ||
> +	    !READ_ONCE(display->pmdemand.fw_params))
> +		return 0;

[Severity: Medium]
Does the !state->base.allow_modeset check miss fastboot takeover commits
that do not set DRM_MODE_ATOMIC_ALLOW_MODESET?

When userspace takes over a firmware-lit pipe with allow_modeset =3D=3D
false, intel_crtc_check_fastset() clears uapi.mode_changed so
drm_atomic_check_only() lets the commit succeed.  Because the other
inactive CRTCs were skipped here, their pipe_sagv_reject bits from
intel_bw_update_hw_state() remain set and firmware's 0xffff QCLK GV BW
stays in hardware indefinitely unless a later allow_modeset commit runs.

> +
> +	/*
> +	 * Don't pull in another pipe still lit by firmware, that would
> +	 * force a modeset on it. Retry once userspace has taken it over.
> +	 */
> +	for_each_intel_crtc(display, crtc) {
> +		const struct intel_crtc_state *crtc_state;
> +
> +		if (intel_atomic_get_new_crtc_state(state, crtc))
> +			continue;
> +
> +		ret =3D drm_modeset_lock(&crtc->base.mutex,
> +				       state->base.acquire_ctx);
> +		if (ret)
> +			return ret;
> +
> +		crtc_state =3D to_intel_crtc_state(crtc->base.state);
> +		if (crtc_state->hw.active && crtc_state->inherited)
> +			return 0;
> +	}

[Severity: Medium]
Can a firmware-lit pipe joiner configuration cause this loop to return
early and skip serialization?

intel_atomic_check() calls intel_pmdemand_add_crtcs_for_fw_params()
before intel_atomic_check_config() -> intel_joiner_add_affected_crtcs().
Userspace only includes the primary pipe in its first modeset, so the
joiner secondary pipe is not yet in state, still has hw.active and
inherited set, and triggers the early return.  The secondary pipe is
pulled in later and loses its inherited flag, leaving all active pipes
taken over without adding the remaining inactive pipes and keeping
hardware floored at 0xffff.

> +
> +	for_each_intel_crtc(display, crtc) {
> +		struct intel_crtc_state *crtc_state =3D
> +			intel_atomic_get_crtc_state(&state->base, crtc);
> +
> +		if (IS_ERR(crtc_state))
> +			return PTR_ERR(crtc_state);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does pulling all CRTCs into userspace allow_modeset commits reintroduce
cross-CRTC -EBUSY failures while leaving post-boot single-CRTC modesets
unable to lower PM Demand registers?

When another active non-inherited CRTC has a pending flip while
fw_params is still true, adding it to a nonblocking allow_modeset commit
causes stall_checks() in drm_atomic_helper_setup_commit() to fail with
-EBUSY.  That is the interference commit e0aee99015a7 ("drm/i915: Rework
global state serializaiton") removed from
intel_atomic_serialize_global_state().

Because intel_atomic_global_state_is_serialized() still checks that
every CRTC is in state even though intel_pmdemand_atomic_check() already
calls intel_atomic_serialize_global_state() on allow_modeset commits,
fixing PM Demand serialization directly would also allow post-boot
single-CRTC modesets (such as hot-unplugging a display) to lower PM
Demand registers.

[ ... ]

> @@ -672,4 +736,9 @@ void intel_pmdemand_post_plane_update(struct intel_at=
omic_state *state)
> =20
>  	intel_pmdemand_program_params(display, new_pmdemand_state, NULL,
>  				      intel_atomic_global_state_is_serialized(state));

[Severity: Medium]
Can intel_pmdemand_post_plane_update() return early on
!intel_pmdemand_state_changed() before flushing firmware registers or
clearing fw_params?

If earlier non-serialized commits lowered software pmdemand_state->params
while hardware stayed floored at firmware's 0xffff (or on resume when
restored params match hardware readout after
intel_pmdemand_init_pmdemand_params() sets fw_params =3D true), a later
serialized commit computes matching software params.  The early return
then skips intel_pmdemand_program_params() and leaves hardware stuck at
0xffff and fw_params stuck true.

Bypassing the !intel_pmdemand_state_changed() check when
intel_pmdemand_fw_params_pending(state) is true would flush the stale
hardware registers and clear fw_params.

> +
> +	/* Keep retrying while SAGV is still blocked (e.g. pipe still inherited=
) */
> +	if (intel_atomic_global_state_is_serialized(state) &&
> +	    new_pmdemand_state->params.qclk_gv_bw !=3D U16_MAX)
> +		WRITE_ONCE(display->pmdemand.fw_params, false);
>  }

[Severity: High]
Can fw_params stay permanently stuck true when SAGV is legitimately
blocked, or clear prematurely during intel_initial_commit()?

mtl_find_qgv_points() sets qgv_point_peakbw =3D U16_MAX whenever
intel_crtc_can_enable_sagv() returns false (such as enable_sagv=3D0, an
interlaced mode, or plane watermarks rejecting SAGV).  In those
configurations fw_params never clears, so every subsequent allow_modeset
commit and legacy KMS ioctl (which defaults allow_modeset =3D true in
drm_atomic_commit_init()) pulls all CRTCs into state, risking -EBUSY on
unrelated flipping displays and globally serializing commits.

In addition, omitting !state->internal lets intel_initial_commit()
(which includes all CRTCs while active pipes are still inherited) clear
fw_params prematurely when bw_state->qgv_point_peakbw is still
uninitialized at 0.  If intel_pmdemand_program_params() aborts because
intel_pmdemand_check_prev_transaction() fails, fw_params is also cleared
without writing the registers.

[Severity: Medium]
Can clearing display->pmdemand.fw_params asynchronously in commit_work
race with a concurrent nonblocking modeset on another CRTC?

CPU0 (Commit 1 / kworker)           CPU1 (Commit 2, Pipe B)
intel_atomic_commit(Pipe A)
  pull in all CRTCs (A, B, ...)
  swap state, queue commit_work
  drm_modeset_drop_locks()
                                    intel_atomic_check(Pipe B)
                                      READ_ONCE(fw_params) =3D=3D true
                                      pull in Pipe A  <-- stale
                                    drm_atomic_helper_setup_commit()
                                      stall_checks(Pipe A)  <-- -EBUSY
intel_atomic_commit_tail()
  intel_pmdemand_post_plane_update()
    WRITE_ONCE(fw_params, false)

Because Commit 1 drops modeset locks before commit_work clears
fw_params, a concurrent nonblocking allow_modeset commit targeting only
inactive Pipe B pulls active Pipe A into its state and fails with
-EBUSY.  Within a single intel_atomic_check(), fw_params is also read
locklessly three separate times, so commit_work can flip it mid-check.

Tracking fw_params inside struct intel_pmdemand_state so it swaps
synchronously in intel_atomic_swap_state() would avoid both the stale
post-swap window and the intra-check race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221163905.2214=
677-1-vidya.srinivas@intel.com?part=3D1
