Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B488C606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 08:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psmc0fF8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C35410E85D;
	Wed, 16 Dec 2026 08:09:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C3BA10E1A5;
 Wed, 16 Dec 2026 08:09:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 57A9E6189E;
 Wed, 16 Dec 2026 08:09:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8FC01F00936;
 Wed, 16 Dec 2026 08:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797408555;
 bh=HJFCBZR3IL9z80XnZKUdCrG1gaYXlLHcvAT+Nu0DUAw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Psmc0fF86AbgX95Zq4yPgE4y6ja7V6TW2bHY+67zeT71pp63su/FFO4Ugf0ZOMr0r
 YeFFq80bkk7Axo/BjfJ7q6F2Xc3C0fjsFy6uifEnTuurccYyLxXycog77EQbtjdVBu
 0PIBWcbyZn4to0GGfjtm81SulgDQyFsK91r5er+uupEgIxprq96/MFDq4gTbV5lMKE
 NL7ZV0PD9Qg0n84JbUENJI+TbDR0R9J5nawAEImSm0P5ApRlfghKwFyFKNqLO1bRSy
 vlM3XSEABa2NoR/UwUO0drQrvtw8baSrJqiacci7ONoEOJbZHbTXWX6KJLHKh7nRT2
 NoE3EXF1FWgrg==
Message-ID: <sashiko-outbox-272453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v1 4/6] drm/i915/vrr: Send VRR push only from the joiner
 primary
To: "Mitul Golani" <mitulkumar.ajitkumar.golani@intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261216074543.2320876-5-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216074543.2320876-1-mitulkumar.ajitkumar.golani@intel.com>
 <20261216074543.2320876-5-mitulkumar.ajitkumar.golani@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:09:14 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/vrr: VRR push omitted when DDB realloc adds only
  joiner secondary
- [Medium] drm/i915/vrr: intel_vrr_send_push() skip breaks on DDB
  reorder and vblank wait
--

commit 93c0b32f58fbe078b9e07ef0b42074d574536df1
Author: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>

drm/i915/vrr: Send VRR push only from the joiner primary

This commit skips sending TRANS_PUSH and checking the push-sent bit on
joiner secondary pipes when VRR is enabled, relying on the joiner primary
to send the single push for all joined pipes.

> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i=
915/display/intel_vrr.c
> index d7267d7b722f8..b828d99697c0a 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -776,6 +776,10 @@ void intel_vrr_send_push(struct intel_dsb *dsb,
>  	if (!crtc_state->vrr.enable && !intel_psr_use_trans_push(crtc_state))
>  		return;
> =20
> +	/* A second push would terminate the next frame's vblank early */
> +	if (crtc_state->vrr.enable && intel_crtc_is_joiner_secondary(crtc_state=
))
> +		return;
> +
>  	if (dsb)
>  		intel_dsb_nonpost_start(dsb);

[Severity: High]
Can this omit TRANS_PUSH completely when DDB reallocation adds only a
joiner secondary CRTC to the atomic state?

In intel_atomic_check(), intel_joiner_add_affected_crtcs() runs before
intel_compute_global_watermarks() -> skl_compute_ddb() ->
skl_crtc_allocate_ddb(), which only adds CRTCs whose own DDB or DBUF
slice mask changed.

On DISPLAY_VER >=3D 13 (adlp_allowed_dbufs), joined PIPE_A (primary) uses
DBUF_S1|S2 while PIPE_B (secondary) shares DBUF_S3|S4 with PIPE_C.
Enabling or disabling PIPE_C changes only PIPE_B's DDB, so PIPE_B is
committed without PIPE_A and no pipe sends TRANS_PUSH.

When enabling PIPE_C, skl_commit_modeset_enables() stalls PIPE_B in
intel_crtc_wait_for_next_vblank() until vmax, risking a vblank timeout
and underruns; when disabling PIPE_C, PIPE_B's new DDB remains unlatched
while intel_atomic_commit_tail() proceeds with post-DDB updates.

Pulling in the joiner primary after DDB allocation would ensure it is
always present to send the push.

[Severity: Medium]
Even when both joined pipes are in the commit, does
skl_commit_modeset_enables() guarantee that the joiner primary always
updates last in the same frame?

skl_commit_modeset_enables() walks update_pipes in reverse pipe order.
If joined PIPE_A (DBUF_S1|S2) and PIPE_B (DBUF_S3|S4) both update while
PIPE_B's DDB changes, PIPE_B skips TRANS_PUSH and hits
intel_crtc_wait_for_next_vblank() because BIT(PIPE_A) is still pending.

PIPE_B then stalls until vmax and latches a frame before PIPE_A updates
and pushes, tearing the joined display halves across frames.

Separately, skl_ddb_allocation_overlaps() can defer a secondary behind
its primary (e.g. PIPE_D on DBUF_S1|S2 overlapping a shrinking PIPE_A
while primary PIPE_C proceeds first), so PIPE_C sends the sole
TRANS_PUSH and completes flip-done before PIPE_D arms its registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074543.2320=
876-1-mitulkumar.ajitkumar.golani@intel.com?part=3D4
