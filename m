Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFC8606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6e87zTc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8237111317E;
	Thu, 17 Dec 2026 15:15:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58A9611316F;
 Thu, 17 Dec 2026 15:15:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6E0A061D30;
 Thu, 17 Dec 2026 15:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092301F000D9;
 Thu, 17 Dec 2026 15:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797520518;
 bh=eQH5i5+gbALBC+mPik3H/TXuOlTmVX7U/sY255BG4pA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=K6e87zTcAWD1ftOP2rq/lKYnb212+9BZo/NuXy7Ud+72igOrGLVaGMvby6CFTXbDP
 bxzEBuyUCmCI7hmozkygDI6ADGZyqQZ4/0C+gcFtks3vk2u9IYPhOJYDbFHyFY76FE
 Li9+QEoSMyPmnHaq8WDD+M+JgamLrruhh24acyhLPfCKKPjylDWeQTBf6V2dfD+7oV
 rgWce26hvdC+gdybtXgE1Nzv3McH1FNBP1W3n61Ogw1TzFhJl14aQFr91eDKxZXvG7
 /Cnrjj5dXPtvDG/Gj6fBJZhZRfOfYLkqlv7zh613AuSKxDFqOLxOny5DGWq6jcCupK
 F1L8CKmJhAa/A==
Message-ID: <sashiko-outbox-275533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] drm/i915/wa: Fix logical operator for
 Wa_16025596647
To: "Qianyou Wu" <qianywu@gmail.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217-i915-wa16025596647-resend-1-1797493497@gmail.com>
References: <20261217-i915-wa16025596647-resend-1-1797493497@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:15:17 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/psr: uncancelled psr_dc5_dc6_wa_work causes UAF on
  driver remove
- [Medium] drm/i915/psr: inverted pkg_c_latency_used check breaks
  psr_dc5_dc6_wa_work()
- [Low] drm/i915/psr: intel_psr_notify_pipe_change() leaks joiner
  secondary pipe bits
- [Low] drm/i915/psr: dead pre-update mask check in
  intel_psr_notify_pipe_change()
--

commit fb0f5f7babcdc7a00b73a7650c53fffe154ee48b
Author: Qianyou Wu <qianywu@gmail.com>

drm/i915/wa: Fix logical operator for Wa_16025596647

This commit changes the logical operator in the INTEL_DISPLAY_WA_16025596647
check from && to || so the workaround matches display version 20 or display
IP 30.00 step A0 instead of always returning false.

> diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.c b/drivers/gp=
u/drm/i915/display/intel_display_wa.c
> index cc0b28d524f6f..2b85dc1ca2634 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_wa.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_wa.c
> @@ -137,7 +137,7 @@ bool __intel_display_wa(struct intel_display *display=
, enum intel_display_wa wa,
>  		/* This is a GT workaround. */
>  		return display->parent->wa && display->parent->wa->wa_16023588340(disp=
lay->drm);
>  	case INTEL_DISPLAY_WA_16025596647:
> -		return DISPLAY_VER(display) =3D=3D 20 &&
> +		return DISPLAY_VER(display) =3D=3D 20 ||
>  			IS_DISPLAY_VERx100_STEP(display, 3000,
>  						STEP_A0, STEP_B0);

[Severity: High]
Does re-enabling Wa_16025596647 re-expose a use-after-free of
display->psr_dc5_dc6_wa_work and intel_dp on driver removal?

With INTEL_DISPLAY_WA_16025596647 active again, gen9_set_dc_state() queues
display->psr_dc5_dc6_wa_work on system_wq via intel_psr_notify_dc5_dc6(),
including during teardown power-domain transitions.  Driver removal only
flushes display->wq.* and never cancels display->psr_dc5_dc6_wa_work:

CPU0                              kworker
intel_display_driver_unregister()
  ...
  gen9_set_dc_state()
    intel_psr_notify_dc5_dc6()
      schedule_work(&display->psr_dc5_dc6_wa_work)
intel_display_driver_remove_noirq()
  intel_mode_config_cleanup()
intel_display_device_remove()
  kfree(display)
                                  psr_dc5_dc6_wa_work()
                                    for_each_intel_encoder_with_psr(...)
                                      mutex_lock(&intel_dp->psr.lock)
                                        <-- use-after-free

This runs on system_wq after encoders and struct intel_display are freed,
causing a use-after-free on the embedded work_struct and intel_dp->psr.lock.
Should driver removal cancel display->psr_dc5_dc6_wa_work with
cancel_work_sync() once DC transitions are stopped?

[Severity: Medium]
Can psr_dc5_dc6_wa_work() ever apply the workaround once Wa_16025596647 is
re-enabled?

drivers/gpu/drm/i915/display/intel_psr.c:psr_dc5_dc6_wa_work() {
    ...
		if (intel_dp->psr.enabled && !intel_dp->psr.panel_replay_enabled &&
		    !intel_dp->psr.pkg_c_latency_used)
			intel_psr_apply_underrun_on_idle_wa_locked(intel_dp);
    ...
}

intel_psr_apply_underrun_on_idle_wa_locked() immediately returns when
!intel_dp->psr.pkg_c_latency_used, so the stray negation makes this path a
no-op while still waking system_wq and taking intel_dp->psr.lock on every
DC transition.

By contrast, intel_psr_notify_vblank_enable_disable() checks
intel_dp->psr.pkg_c_latency_used without negation.

[Severity: Low]
Does intel_psr_notify_pipe_change() leave joiner secondary pipe bits stuck
in intel_dp->psr.active_non_psr_pipes?

intel_psr_set_non_psr_pipes() sets active_non_psr_pipes via
intel_calc_active_pipes(), including joiner secondary pipes of other CRTCs.
On disable, intel_commit_modeset_disables() skips joiner secondaries, so
intel_psr_notify_pipe_change() only clears BIT(crtc->pipe) for the primary.

This leaves secondary pipe bits set for the remainder of the PSR session,
keeping is_dc5_dc6_blocked() stuck true once pkg_c_latency_used is enabled.

[Severity: Low]
Is the (!enable && !intel_dp->psr.active_non_psr_pipes) check in
intel_psr_notify_pipe_change() dead code?

drivers/gpu/drm/i915/display/intel_psr.c:intel_psr_notify_pipe_change() {
    ...
		if (active_non_psr_pipes =3D=3D intel_dp->psr.active_non_psr_pipes)
			goto unlock;

		if ((enable && intel_dp->psr.active_non_psr_pipes) ||
		    (!enable && !intel_dp->psr.active_non_psr_pipes) ||
		    !intel_dp->psr.pkg_c_latency_used) {
    ...
}

When enable is false and intel_dp->psr.active_non_psr_pipes is 0, the
equality check above already jumps to unlock, so the negation is always
false.  Checking (!enable && active_non_psr_pipes) instead would skip
re-applying the workaround while other non-PSR pipes remain active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-i915-wa160=
25596647-resend-1-1797493497@gmail.com?part=3D1
