Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA434606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 11:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ST1H68d4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7112610F572;
	Mon, 21 Dec 2026 11:04:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D95010EC08;
 Mon, 21 Dec 2026 11:04:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6E28609F5;
 Mon, 21 Dec 2026 11:04:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8174F1F000D9;
 Mon, 21 Dec 2026 11:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797851051;
 bh=MaSNX7bg55uaszWQc23szTw2O24VY6zzMIl3dfoOKDM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ST1H68d4URxvv9YUnxlath5AEuD4EmhUy4/H3xlOyPIAt+/ud1o3GlUXOs8yzcT91
 vMv7Vh+G1eMmShOQkP4wgf1Wm/uH2t1asINW2R0EvXtDwsVNKCS6g30ZykYQqs71uY
 +29vGgxlD9MfLGVJvt+4VcOqox4epJJCot1WT9YN9tTQ8lS29oeC9InTquaal/kPzG
 jdPP+EzvbO8Gm0JW3RkEg6ErymD1Nf3SvpTyNyTNNUIC9WmegJOu+nk5UTT9BNvT/+
 iReK3X1gMOnkaJE4/mjtnMGuSvHX/M69usWWFQNI/BFXBeMbNTcN0/cDQQPudjhJy2
 PGaaUpxYpKrFQ==
Message-ID: <sashiko-outbox-281516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/5] drm/i915/psr: Don't use the trans push with joiner
To: "Mika Kahola" <mika.kahola@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261221104915.289330-6-mika.kahola@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-6-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:04:11 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/display: inverted vblank/PSR idle wait in
  intel_atomic_dsb_finish()
--

commit 96529e9c7cf7ffd7e6327f54b457fa8b9d4d0c51
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/psr: Don't use the trans push with joiner

This commit disables TRANS_PUSH frame change handling for joined pipes on
display version 20+ by returning false from intel_psr_use_trans_push() and
omitting LNL_TRANS_PUSH_PSR_PR_EN in trans_vrr_push().

> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index 7576017ec57dc..af830c00c5272 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -4812,6 +4812,10 @@ bool intel_psr_use_trans_push(const struct intel_c=
rtc_state *crtc_state)
>  {
>  	struct intel_display *display =3D to_intel_display(crtc_state);
> =20
> +	/* FIXME the DSBs of the joined pipes are not synchronized for the tran=
s push */
> +	if (crtc_state->joiner_pipes)
> +		return false;
> +
>  	return HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display) && crtc_state->has_psr;
>  }

[Severity: Medium]
Can returning false here expose an inverted vblank and PSR idle wait in
intel_atomic_dsb_finish()?

On display version 20+, intel_atomic_commit_type() still selects
INTEL_COMMIT_DSB for joined pipes with PSR2 selective update even when
intel_psr_use_trans_push() returns false.  intel_atomic_dsb_finish() then
emits the vblank wait before intel_psr_wait_for_idle_dsb() and skips the
post-idle vblank wait:

drivers/gpu/drm/i915/display/intel_display.c:intel_atomic_dsb_finish() {
	...
	if (!intel_psr_use_trans_push(new_crtc_state))
		intel_dsb_wait_vblanks(new_crtc_state->dsb_commit, 1);
	...
	intel_psr_wait_for_idle_dsb(new_crtc_state->dsb_commit,
				    new_crtc_state);
	...
	if (intel_psr_use_trans_push(new_crtc_state))
		intel_dsb_wait_vblanks(new_crtc_state->dsb_commit, 1);
	...
}

As noted in commit 74222f79bc16 ("drm/i915/psr: Wait for idle only after
possible send push"), intel_psr_wait_for_idle_dsb() must precede the
vblank wait for both frame-change mechanisms.

When a commit arrives as PSR2 enters DEEP_SLEEP, the earlier vblank wait
can finish before DEEP_SLEEP is reached, and
intel_dsb_wait_for_delayed_vblank() only waits a fixed microsecond delay.

intel_dsb_interrupt() can then signal flip completion before the first
post-wakeup vblank latches the new plane updates, allowing old
framebuffers to be unpinned prematurely or selective updates to be missed.

Should intel_atomic_dsb_finish() wait for vblank after
intel_psr_wait_for_idle_dsb() whenever has_psr is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221104915.2893=
30-1-mika.kahola@intel.com?part=3D5
