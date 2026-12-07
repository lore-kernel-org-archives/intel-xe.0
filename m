Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9189606A326
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 17:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDxsTyXq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFBA010E5D0;
	Mon,  7 Dec 2026 17:15:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCE4E10E602;
 Mon,  7 Dec 2026 17:15:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86FEC42E0D;
 Mon,  7 Dec 2026 17:15:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF321F0093B;
 Mon,  7 Dec 2026 17:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663723;
 bh=QsHMI5IXcOZXb/OKUutVgskGKnguYMgg/JSubdgih94=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QDxsTyXqbN6dvoXbPfK7uvrt+lRkmqoCf5eOcvfQn4mAufjznYMw9+ub+ctB4Ls5Z
 pdx6uqo+xv8o6MpwnB9rwdWJTRtaIZ5HTVDP52Xxx30K6gPogrd3yxtXT3hFbQgDfz
 JdxcAn8QAIcod7oo1V13IR8q+z9znrtRjilRflS7qWf2WqDtgAdCQHO4Mn4qNzkggB
 ZY5c55usXuUBqcmbHiUtwOTZKcRDBgaDIhVRbGHevLGq/1uXouWbfBuWydAMGu9nQu
 N9Z2mAV4GDPUin2RdAqZEoRvJlxYN0Ei+iFzCjCZwzjw3CXoT4X8V/yq4xab0NYt/Y
 /ahaW7bqgjUag==
Message-ID: <sashiko-outbox-254567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] drm/i915/display: Wait for the ddb update after
 the joiner primary commits
To: "Mika Kahola" <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261207145541.1667401-4-mika.kahola@intel.com>
References: <20261203084518.179927-1-mika.kahola@intel.com>
 <20261207145541.1667401-1-mika.kahola@intel.com>
 <20261207145541.1667401-4-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:15:22 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/display: deferred joiner DDB wait races with primary
  DSB push
- [Medium] drm/i915/display: skl_joiner_defer_ddb_wait() restricts
  deferral to PSR push
--

commit d349b66ede46eee104eddae3a4927cab72252e14
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/display: Wait for the ddb update after the joiner primary commits

This patch adds skl_joiner_defer_ddb_wait() to defer a joiner secondary's
DDB vblank wait until after the joiner primary commits when PSR trans push
is used.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 5ca0929c63f15..cd7f5c9ee641e 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7249,6 +7249,44 @@ static void intel_commit_modeset_enables(struct in=
tel_atomic_state *state)
[ ... ]
> +/* Can the ddb wait of @crtc_state be left to its joiner primary's commi=
t? */
> +static bool skl_joiner_defer_ddb_wait(struct intel_atomic_state *state,
> +				      const struct intel_crtc_state *crtc_state,
> +				      const struct skl_ddb_entry *entries,
> +				      u8 update_pipes)
> +{
[ ... ]
> +	/* Without the trans push each pipe sends its own frame change */
> +	if (!intel_psr_use_trans_push(crtc_state))
> +		return false;

[Severity: Medium]
Does restricting skl_joiner_defer_ddb_wait() to
intel_psr_use_trans_push() cause a vblank stall regression on non-PSR
and pre-DISPLAY_VER 20 PSR joined displays?

Commit "drm/i915/wm: Keep joined pipes together when the ddb changes"
now adds the unchanged joiner primary to update_pipes whenever a
secondary's DDB changes.  When disabling a third pipe whose DBUF slice
is shared with the secondary, returning false here leaves the primary
in update_pipes, so skl_commit_modeset_enables() stalls on
intel_crtc_wait_for_next_vblank() between the secondary and primary
commits.

That adds an extra frame of latency (~16.7 ms at 60 Hz) and commits the
joined pipes a frame apart, even though joined pipes share one timing
generator and skl_joiner_defer_ddb_wait() already checks the primary's
DDB against both entries and the secondaries' old DDB.

[ ... ]

> @@ -7312,16 +7352,26 @@ static void skl_commit_modeset_enables(struct int=
el_atomic_state *state)
> =20
>  			intel_update_crtc(state, crtc);
> =20
> +			if (!skl_ddb_entry_equal(&new_crtc_state->wm.skl.ddb,
> +						 &old_crtc_state->wm.skl.ddb))
> +				wait_pipes |=3D BIT(pipe);
> +
> +			/* The joiner primary sends the PSR frame change for the secondaries =
too */
> +			if (skl_joiner_defer_ddb_wait(state, new_crtc_state,
> +						      entries, update_pipes))
> +				continue;
> +
>  			/*
>  			 * If this is an already active pipe, it's DDB changed,
>  			 * and this isn't the last pipe that needs updating
>  			 * then we need to wait for a vblank to pass for the
>  			 * new ddb allocation to take effect.
>  			 */
> -			if (!skl_ddb_entry_equal(&new_crtc_state->wm.skl.ddb,
> -						 &old_crtc_state->wm.skl.ddb) &&
> +			if ((wait_pipes & joined_pipes) &&
>  			    (update_pipes | modeset_pipes))
>  				intel_crtc_wait_for_next_vblank(crtc);
> +
> +			wait_pipes &=3D ~joined_pipes;
>  		}
>  	}

[Severity: Medium]
Can deferring the secondary's DDB wait let a subsequent pipe overlap
the secondary's still-active old DDB under INTEL_COMMIT_DSB?

On DISPLAY_VER >=3D 20, intel_atomic_commit_type() selects
INTEL_COMMIT_DSB for active non-modeset PSR pipes.  intel_update_crtc()
starts each pipe's DSB asynchronously and returns immediately, while
intel_atomic_dsb_wait_commit() does not run until
intel_atomic_commit_tail(), after skl_commit_modeset_enables() has
finished all update_pipes and modeset_pipes.

When PIPE_C is enabled or grows into joiner secondary PIPE_B's old DDB
on DBUF_S3|S4 while primary PIPE_A stays on DBUF_S1|S2, PIPE_B's DSB
writes all plane DDB and arming registers whereas PIPE_A's DSB has no
plane writes.  Because the two DSBs run without synchronization,
PIPE_A's DSB can send TRANS_PUSH and latch on vblank N before PIPE_B's
DSB finishes arming:

CPU                        PIPE_B DSB              PIPE_A DSB
entries[B] =3D new_ddb
intel_dsb_commit(B)  --->  write plane DDBs
wait_pipes |=3D BIT(B)         ...
defer wait                   ...
intel_dsb_commit(A)  ----------------------------> intel_vrr_send_push()
wait_for_next_vblank(A)                              [latches vblank N]
  [returns on vblank N]    (stalls to vblank N+1)
wait_pipes &=3D ~joined
enable/update PIPE_C   <-- overlaps PIPE_B's still-active old DDB

skl_joiner_defer_ddb_wait() only checks the primary's new DDB against
old_entries, and entries[PIPE_B] was already overwritten with PIPE_B's
new DDB.  Once PIPE_A's vblank wait returns and clears wait_pipes,
PIPE_C can be committed or enabled into DDB blocks PIPE_B is still
scanning out, risking FIFO underruns or visual corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207145541.1667=
401-1-mika.kahola@intel.com?part=3D3
