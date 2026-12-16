Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DC2606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 08:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrfUzZTe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD8A7112527;
	Wed, 16 Dec 2026 08:29:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C60D010E4F5;
 Wed, 16 Dec 2026 08:29:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A14FD61828;
 Wed, 16 Dec 2026 08:29:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D0771F00936;
 Wed, 16 Dec 2026 08:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409746;
 bh=IdiMSe3VDJ+vh8T4jcWev5udBroRLV8rCbsHraJOaRY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WrfUzZTe1QryvSpV0FJAQ8ONhjQueqts4C8GcuVmkMvi0TDe5ybHLsWULMApyUtLq
 CH3MNonjFxHG8FvE+OqTeXJIY/T/p6KfCy5jWn6q0e8XYChBW1+exYTKXjZQzsQu7l
 Lxj5yHiew86jaJeZlJZeqn0A6PhO4ow0LfSJiikV5zeNeJxZ/ES+dMSLi+KMet+ZkD
 xIlajzKWudkWtEOzS716ICNyyjhewokBNeoOG1p3VUOGn6apwDjJapv6/ZMKPkJVYc
 6XN9CpGYKeBQVKD+0XR6vRjtmCFveBQOHn30EptO0luqsaXG1G7xOr/03X2cjWwALf
 wC2MK2KFPNKYQ==
Message-ID: <sashiko-outbox-272509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v1 6/6] drm/i915/vrr: Allow VRR with joiner on platforms
 always using VRR TG
To: "Mitul Golani" <mitulkumar.ajitkumar.golani@intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261216074543.2320876-7-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216074543.2320876-1-mitulkumar.ajitkumar.golani@intel.com>
 <20261216074543.2320876-7-mitulkumar.ajitkumar.golani@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:29:05 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/i915/display: skl_commit_modeset_enables() breaks joiner
  VRR push order
- [High] drm/i915/display: skl_crtc_allocate_ddb() omits joiner primary
  for VRR push
- [High] drm/i915/vrr: 32-bit signed overflow in
  intel_vrr_compute_vmax() with joiner
- [Medium] drm/i915/display: CMTG VRR teardown lacks joiner secondary
  guard
- [Medium] drm/i915/display: per-pipe vblank evasion splits joiner VRR
  MMIO flips
- [Medium] drm/i915/display: MMIO VRR push races with async color DSB
  LUT load on joiner
- [Medium] drm/i915/cursor: TOCTOU race with intel_vrr_send_push()
  splits joined cursors
- [Low] drm/i915/display: per-pipe active timing updates desync joiner
  secondary
--

commit 1bd1a27ee331aa63c4190b73783d30495aa1d384
Author: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>

drm/i915/vrr: Allow VRR with joiner on platforms always using VRR TG

This commit allows VRR and LRR with pipe joiner on platforms where
intel_vrr_always_use_vrr_tg() is true, keeping other platforms restricted to
fixed refresh rate with the joiner.

> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i=
915/display/intel_vrr.c
> index d7ca4d6e65e80..6e50e7bbc4ea0 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -499,14 +499,11 @@ intel_vrr_compute_config(struct intel_crtc_state *c=
rtc_state,
>  		intel_vrr_is_in_range(connector, drm_mode_vrefresh(adjusted_mode));
> =20
>  	/*
> -	 * Allow fixed refresh rate with VRR Timing Generator.
> -	 * For now set the vrr.in_range to 0, to allow fixed_rr but skip actual
> -	 * VRR and LRR.
> -	 * #TODO For actual VRR with joiner, we need to figure out how to
> -	 * correctly sequence transcoder level stuff vs. pipe level stuff
> -	 * in the commit.
> +	 * Allow VRR with joiner only where the VRR timing generator is always
> +	 * enabled. Elsewhere allow just fixed refresh rate with the VRR timing
> +	 * generator, skipping actual VRR and LRR.
>  	 */
> -	if (crtc_state->joiner_pipes)
> +	if (crtc_state->joiner_pipes && !intel_vrr_always_use_vrr_tg(display))
>  		crtc_state->vrr.in_range =3D false;
> =20
>  	vmin =3D intel_vrr_compute_vmin(crtc_state);

[Severity: High]
Can intel_vrr_compute_vmax() overflow signed 32-bit int for high-dotclock
joiner modes?

With joiner unlocked on DISPLAY_VER >=3D 30, 2-pipe and 4-pipe modes can ex=
ceed
INT_MAX / 1000 (2147483 kHz), such as 8K@60Hz at 2376000 kHz.  In
intel_vrr_compute_vmax(), adjusted_mode->crtc_clock * 1000 is evaluated in
signed 32-bit arithmetic:

drivers/gpu/drm/i915/display/intel_vrr.c:intel_vrr_compute_vmax() {
	...
	vmax =3D adjusted_mode->crtc_clock * 1000 /
		(adjusted_mode->crtc_htotal * info->monitor_range.min_vfreq);
	vmax =3D max_t(int, vmax, adjusted_mode->crtc_vtotal);
	...
}

For clocks between 2147484 and 4294967 kHz this wraps negative, clamping vm=
ax
to crtc_vtotal (vmin) and silently disabling VRR; above 4294967 kHz (such as
8K@120Hz) it can wrap to a small positive value and program an invalid
TRANS_VRR_VMAX.  Using 64-bit arithmetic such as
div_u64(mul_u32_u32(adjusted_mode->crtc_clock, 1000), ...) would avoid the
overflow.

[Severity: High]
Can skl_commit_modeset_enables() break the joiner primary-last VRR push
ordering when DDB allocations change?

On DISPLAY_VER >=3D 13, adlp_allowed_dbufs[] shares DBUF_S1|S2 between PIPE=
_A
and PIPE_D while PIPE_C uses DBUF_S3|S4.  With joined PIPE_C (primary) and
PIPE_D (secondary) running VRR alongside active PIPE_A, shrinking PIPE_A
while expanding PIPE_D causes skl_ddb_allocation_overlaps() to defer PIPE_D
on the first reverse pass; PIPE_C then commits and sends TRANS_PUSH_SEND
first, latching PIPE_C's new state with PIPE_D's old state, while PIPE_D
later skips intel_vrr_send_push() and stays unpushed until Vmax.

Even without overlap deferral, if a joiner secondary's DDB changes while the
primary is still pending in update_pipes, skl_commit_modeset_enables() calls
intel_crtc_wait_for_next_vblank() right after updating the secondary.  Beca=
use
the secondary skipped TRANS_PUSH_SEND, that wait stalls until Vmax and
latches the secondary one frame ahead of the primary.

[Severity: High]
Can skl_crtc_allocate_ddb() pull a joiner secondary into the atomic state
without its joiner primary, leaving VRR unpushed?

In intel_atomic_check(), intel_joiner_add_affected_crtcs() runs before
intel_compute_global_watermarks().  When an unrelated commit enables or
disables Pipe C on a system with joined Pipe A (primary, DBUF_S1|S2) and
Pipe B (secondary, DBUF_S3|S4) running VRR, only Pipe B's DDB changes, so
skl_crtc_allocate_ddb() adds only Pipe B to the state.

Pipe B then updates its plane DDB registers and skips intel_vrr_send_push()
as a joiner secondary, while Pipe A is absent and never sends
TRANS_PUSH_SEND.  If other pipes remain in update_pipes or modeset_pipes,
intel_crtc_wait_for_next_vblank() stalls until Vmax; otherwise no wait
happens (secondaries have no uapi flip event), letting post-plane
watermark/DBUF updates and state verification run before Pipe B's DDB
latches.

[Severity: Medium]
Does the CPU MMIO TRANS_PUSH_SEND race with asynchronous color DSB LUT
loading on DISPLAY_VER >=3D 30?

Commit "drm/i915/display: Use MMIO commits for VRR with joiner" forces join=
ed
VRR commits onto INTEL_COMMIT_MMIO, while HAS_DOUBLE_BUFFERED_LUT() is true
on DISPLAY_VER >=3D 30.  When a non-modeset commit updates pre_csc_lut or
post_csc_lut, intel_color_prepare_commit() still prepares a GOSUB dsb_color
buffer, and intel_update_crtc() starts it asynchronously via
intel_dsb_commit() without waiting for completion.

On the joiner primary, intel_pipe_update_end() immediately writes
TRANS_PUSH_SEND via CPU MMIO.  When the scanline is already in the VRR
extended vblank window, that push can terminate vblank before the primary or
secondary DSB finishes streaming LUT writes, latching a partial or mismatch=
ed
LUT across the joined pipes.

[Severity: Medium]
Can per-pipe vblank evasion in the INTEL_COMMIT_MMIO path split a joined VRR
flip across frames?

In skl_commit_modeset_enables(), intel_update_crtc() runs separate
intel_pipe_update_start() and intel_pipe_update_end() critical sections for
each joined pipe.  After the secondary arms its plane registers,
intel_pipe_update_end() re-enables interrupts and drops intel_dp->psr.lock
without sending a push.

If the secondary passed intel_vblank_evade() just before evade.min, or if an
IRQ, preemption, or PSR lock delay occurs before the primary runs
intel_pipe_update_start(), the primary can land inside the evasion window a=
nd
sleep across vblank in intel_vblank_evade().  Hardware then latches the
already-armed secondary for frame N while the primary scans out frame N-1 a=
nd
commits for frame N+1, tearing across the joiner seam.

[Severity: Medium]
Is there a race between intel_legacy_cursor_update() and a concurrent VRR
push that can split a joined cursor across frames?

On a nonblocking primary-plane VRR flip, intel_cursor_joiner_commits_idle()
only checks pending commits on PLANE_CURSOR, so intel_legacy_cursor_update()
stays on the fastpath and runs concurrently with the flip worker:

CPU0 (flip worker)                CPU1 (cursor ioctl)
                                  intel_legacy_cursor_update()
                                    vrr_vblank_start()
                                      intel_vrr_is_push_sent() -> false
                                    local_irq_disable()
                                    arm primary cursor (i =3D 0)
intel_pipe_update_end()
  intel_vrr_send_push()           <-- terminates vblank, latches pipes
                                    arm secondary cursor (i =3D 1)

Because vrr_vblank_start() reads TRANS_PUSH_SEND unsynchronized, CPU1 can s=
ee
no push sent and skip vblank evasion inside the VRR blanking window.  If CP=
U0
writes TRANS_PUSH_SEND between arming the primary and secondary cursor
planes, the primary latches the new cursor while the secondary latches the
old one, splitting the cursor across the joiner seam and logging an atomic
update failure.

[Severity: Medium]
Does intel_cmtg_is_allowed() need to exclude joiner secondaries on
DISPLAY_VER =3D=3D 35 eDP?

copy_joiner_crtc_state_modeset() copies cpu_transcoder and output_types to
joiner secondaries, so intel_cmtg_is_allowed() returns true for both primary
and secondary CRTCs on joined DISPLAY_VER =3D=3D 35 eDP panels.  During a
seamless VRR enable, intel_update_crtc() runs on the secondary first,
disabling CMTG on the shared transcoder before the primary enables VRR or
sends TRANS_PUSH; the primary then runs intel_cmtg_set_clk_select() and
intel_cmtg_disable() a second time on the already-disabled CMTG.

In addition, intel_cmtg_program() double-programs CMTG during modeset enabl=
e,
and hsw_crtc_disable() runs only on the primary, leaving
secondary->cmtg.enabled stale.

[Severity: Low]
Can per-pipe intel_crtc_update_active_timings() calls desynchronize the
joiner secondary's vblank state during VRR or LRR transitions?

During VRR enable or LRR fastsets, intel_update_crtc() updates the secondary
CRTC's mode_flags and vmax_vblank_start before the primary programs the
shared transcoder; conversely, during VRR disable, intel_pre_plane_update()
clears them on the primary in forward pipe order before the secondary is
updated.  Any vblank interrupt or scanout position query on the secondary
during those windows will compute timestamps against mismatched VRR flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074543.2320=
876-1-mitulkumar.ajitkumar.golani@intel.com?part=3D6
