Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1063C606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 08:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkVGa9Ty
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C71F310E061;
	Wed, 16 Dec 2026 08:07:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB98210E1A5;
 Wed, 16 Dec 2026 08:07:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3A9A4423EB;
 Wed, 16 Dec 2026 08:07:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39A21F00936;
 Wed, 16 Dec 2026 08:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797408452;
 bh=CZOepPE878zV2rwY3CsdUd9uug470lOibJ4vWmWrP+8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fkVGa9TyRgAZbtu3VyelIfDRbM5FvA0fjUDcwZ+NY82yhILAUCegAN3jcLDosRfaN
 B82Vr/3nanBxe04DCFWGIH3yR+2UL/bKy4RVf35YbXnWfYMDT6GQIuMwpajMN6zQcm
 /fao1HQdZVPcrEUHc6A7jaeTv41JClXYZ+/M3dPQrCjI5P9ysywANWlgDp9/VIUEa2
 88ARedvvfHuMiXRRJubYqba98P9jSeAtFKgNG6RQq5AM4C6Ij1htcKWygPSHabDRSt
 GlxlOn9zkWLUNbgHQ9L9GD26vCrOlfmYlK0KqlZbTTlZcEHRa4rMmGmWIqKPhnGFWj
 Ec3LICV2JClfg==
Message-ID: <sashiko-outbox-272448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v1 3/6] drm/i915/display: Use MMIO commits for VRR with
 joiner
To: "Mitul Golani" <mitulkumar.ajitkumar.golani@intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261216074543.2320876-4-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216074543.2320876-1-mitulkumar.ajitkumar.golani@intel.com>
 <20261216074543.2320876-4-mitulkumar.ajitkumar.golani@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:07:31 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915: skl_commit_modeset_enables() breaks joiner order on
  DDB change
- [Medium] drm/i915: MMIO commits launch async DSB LUT writes racing
  TRANS_PUSH
- [Medium] drm/i915: per-pipe MMIO evasion allows VRR vmax split-frame
  joiner latch
--

commit d940163906791010db93833cbd35e554ee9a8069
Author: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>

drm/i915/display: Use MMIO commits for VRR with joiner

This commit routes VRR commits with joiner onto INTEL_COMMIT_MMIO in
intel_atomic_commit_type() instead of DSB or flip queue commits.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 2e6b0a7de5bbb..7447f5cf89e14 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7521,6 +7521,10 @@ intel_atomic_commit_type(struct intel_atomic_state=
 *state,
>  	if (new_crtc_state->do_async_flip)
>  		return INTEL_COMMIT_MMIO;
> =20
> +	/* TODO order the joined pipes' DSBs so that the primary pushes last */
> +	if (new_crtc_state->joiner_pipes && new_crtc_state->vrr.enable)
> +		return INTEL_COMMIT_MMIO;
> +
>  	/* TODO handle VRR with flip queue */
>  	if (intel_flipq_supported(display) &&
>  	    !new_crtc_state->vrr.enable &&

[Severity: Medium]
Can skl_commit_modeset_enables() still reorder or split joined pipes across
vblanks when a DDB allocation changes?

In skl_commit_modeset_enables(), the reverse pipe loop skips any pipe whose
new DDB overlaps another uncommitted pipe's old DDB, and waits for a vblank
whenever a pipe's DDB changes while other pipes remain:

drivers/gpu/drm/i915/display/intel_display.c:skl_commit_modeset_enables() {
    ...
			if (skl_ddb_allocation_overlaps(&new_crtc_state->wm.skl.ddb,
							entries, I915_MAX_PIPES, pipe))
				continue;
    ...
			intel_update_crtc(state, crtc);

			if (!skl_ddb_entry_equal(&new_crtc_state->wm.skl.ddb,
						 &old_crtc_state->wm.skl.ddb) &&
			    (update_pipes | modeset_pipes))
				intel_crtc_wait_for_next_vblank(crtc);
    ...
}

When joined pipes A and B are active on adlp_allowed_dbufs and a commit
enables or disables pipe C, secondary pipe B shares DBUF_S3|S4 with pipe C
so its DDB changes.  Calling intel_crtc_wait_for_next_vblank() on B before
primary pipe A runs stalls until a VRR vmax vblank and latches B's new
state alongside A's old state.

Separately, when joined pipes C and D are active and pipe A shrinks on
DBUF_S1|S2, secondary pipe D's new DDB overlaps pipe A's old DDB, so
skl_ddb_allocation_overlaps() defers D while primary pipe C updates and
sends TRANS_PUSH first.

Also, if a commit touches pipe C without touching joined pipes A and B,
skl_crtc_allocate_ddb() in intel_compute_global_watermarks() runs after
intel_joiner_add_affected_crtcs(), adding only secondary pipe B to the
state so primary pipe A never sends TRANS_PUSH.

[Severity: Medium]
Can non-modeset LUT updates still launch asynchronous DSB writes that race
with the primary pipe's TRANS_PUSH under INTEL_COMMIT_MMIO?

intel_atomic_dsb_prepare() still calls intel_color_prepare_commit() when
commit_type is INTEL_COMMIT_MMIO, which allocates crtc_state->dsb_color on
INTEL_DSB_0 on HAS_DOUBLE_BUFFERED_LUT(display) platforms.  Because
dsb_color is non-NULL, intel_atomic_dsb_finish() still builds dsb_commit
with a GOSUB to dsb_color.

In intel_update_crtc(), intel_dsb_commit(new_crtc_state->dsb_commit) starts
DSB0 asynchronously and returns immediately, then the CPU writes the armed
registers and calls intel_pipe_update_end() -> intel_vrr_send_push().
intel_atomic_dsb_wait_commit() does not run until intel_atomic_commit_tail()
after drm_atomic_helper_wait_for_flip_done().

Both pipes' DSB0 LUT writes can therefore race with the primary's MMIO
TRANS_PUSH, latching partially written or stale LUT entries on one or both
joined pipes.  Suppressing DSB color commits or waiting for DSB0 before
pushing when VRR is enabled with the joiner would avoid this.

[Severity: Medium]
Can separate per-pipe vblank evasion windows allow a VRR vmax vblank to
latch the joiner secondary without the primary?

skl_commit_modeset_enables() runs an independent intel_update_crtc() for
each pipe.  After the secondary arms its registers, intel_pipe_update_end()
re-enables interrupts and preemption before the primary enters
intel_pipe_update_start() and calls intel_vblank_evade():

CPU (skl_commit_modeset_enables)       VRR timing generator
intel_update_crtc(secondary)
  ... arm secondary registers ...
  intel_pipe_update_end()
    local_irq_enable()
intel_update_crtc(primary)
  intel_pipe_update_start()
    intel_vblank_evade()
      schedule_timeout()
                                       vmax vblank fires
                                       <-- latches secondary alone (frame N)
  ... arm primary & TRANS_PUSH ...
                                       <-- latches primary on frame N+1

If preemption, interrupts, or intel_psr_wait_for_idle_locked() places the
scanline in the VRR vmax evasion window, the primary sleeps across the
autonomous vmax vblank.  Hardware then latches the secondary's new state
with the primary's old state, tearing across the joiner seam.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074543.2320=
876-1-mitulkumar.ajitkumar.golani@intel.com?part=3D3
