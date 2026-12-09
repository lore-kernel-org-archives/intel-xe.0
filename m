Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C3F606A334
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 15:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZHybflW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F2AA112361;
	Wed,  9 Dec 2026 15:18:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACAF0112361;
 Wed,  9 Dec 2026 15:18:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7CB64452FD;
 Wed,  9 Dec 2026 15:18:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481701F00A1C;
 Wed,  9 Dec 2026 15:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796829532;
 bh=MhsnVw42IdYuwAx3YgXtn2J4WqeojB7YQdxZjCeQSmA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DZHybflW8IEMPA59zKhwueffc26tqhP5r9IierpFs4xfymk9hKORloXITR6CE+nnq
 yRPjpKZWl7nkKU1fNw069C/5pOtYB4kMTuxRqB8z8W2sswdBIu64qXHuUvjnXdTZwj
 7BeUnNO0vLtEECLP/oNX9Sb97JW/5JVQ4pAlDWzsieqOa7VW9IMtGmgxDfv0hewv8u
 /fxwqfu/pxwEe4X/aXm8+QyXh2QeA54D3tR22xWiAej6gUH0VDsfjXL/UaBvPGMuEr
 EcIs2WzkT5x6PoU+fbUaUl5Guy25O8Orc4UVBMOdEhWji96UMe7CMdqZ9tceT8imzr
 Z7zQ1vqPS9HCg==
Message-ID: <sashiko-outbox-259024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] drm/i915/display: Wait for the ddb update after
 the joiner primary commits
To: "Mika Kahola" <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <6118500b7db864aab6a028df417792235b74c5ee.1796827660.git.mika.kahola@intel.com>
References: <20261207145541.1667401-1-mika.kahola@intel.com>
 <cover.1796827660.git.mika.kahola@intel.com>
 <6118500b7db864aab6a028df417792235b74c5ee.1796827660.git.mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:18:51 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/display: deferred joiner DDB wait races with primary
  DSB commit
- [Low] drm/i915/display: skl_joiner_defer_ddb_wait() checks retired
  secondary DDBs
--

commit bfa3222421666b959a2362b8cc4ca451c2260b7d
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/display: Wait for the ddb update after the joiner primary commits

This commit defers the vblank wait after a joiner secondary pipe's DDB
update in skl_commit_modeset_enables() until the joiner primary commits,
provided the primary is updated in the same pass and its new DDB does not
overlap any secondary's old DDB.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 5ca0929c63f15..e4ca0afb2bfde 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7249,6 +7249,40 @@ static void intel_commit_modeset_enables(struct in=
tel_atomic_state *state)
>  	}
>  }
> =20
> +/* Can the ddb wait of @crtc_state be left to its joiner primary's commi=
t? */
> +static bool skl_joiner_defer_ddb_wait(struct intel_atomic_state *state,
> +				      const struct intel_crtc_state *crtc_state,
> +				      const struct skl_ddb_entry *entries,
> +				      u8 update_pipes)
> +{
> +	struct intel_crtc *primary_crtc =3D intel_primary_crtc(crtc_state);
> +	u8 secondary_pipes =3D intel_crtc_joiner_secondary_pipes(crtc_state);
> +	const struct intel_crtc_state *primary_crtc_state, *old_crtc_state;
> +	struct skl_ddb_entry old_entries[I915_MAX_PIPES] =3D {};
> +	const struct skl_ddb_entry *ddb;
> +	struct intel_crtc *crtc;
> +
> +	if (!intel_crtc_is_joiner_secondary(crtc_state))
> +		return false;
> +
> +	if ((update_pipes & BIT(primary_crtc->pipe)) =3D=3D 0)
> +		return false;
> +
> +	primary_crtc_state =3D intel_atomic_get_new_crtc_state(state, primary_c=
rtc);
> +	ddb =3D &primary_crtc_state->wm.skl.ddb;
> +
> +	/* A secondary may still use its old ddb when the primary's update latc=
hes */
> +	for_each_old_intel_crtc_in_state(state, crtc, old_crtc_state) {
> +		if (secondary_pipes & BIT(crtc->pipe))
> +			old_entries[crtc->pipe] =3D old_crtc_state->wm.skl.ddb;
> +	}
> +
> +	return !skl_ddb_allocation_overlaps(ddb, entries, I915_MAX_PIPES,
> +					    primary_crtc->pipe) &&
> +		!skl_ddb_allocation_overlaps(ddb, old_entries, I915_MAX_PIPES,
> +					     primary_crtc->pipe);
> +}

[Severity: Low]
Can skl_joiner_defer_ddb_wait() end up testing against a secondary pipe's
already-retired old DDB on 4-pipe ultrajoiner commits?

On a BIOS-inherited fastset where old PIPE_D overlaps new PIPE_A, PIPE_D
commits first in reverse order, fails deferral, waits a vblank (retiring
old PIPE_D in hardware), and clears wait_pipes.

When PIPE_C and PIPE_B commit next, old_entries[] still copies
old_crtc_state->wm.skl.ddb for every pipe in secondary_pipes, so PIPE_D's
retired old DDB forces up to two unnecessary vblank waits and splits
PIPE_C, PIPE_B, and PIPE_A across separate frames.

Passing wait_pipes into skl_joiner_defer_ddb_wait() and filtering
old_entries[] by wait_pipes & secondary_pipes would skip retired
secondaries while entries[] still covers uncommitted ones.

[ ... ]

> @@ -7312,16 +7348,26 @@ static void skl_commit_modeset_enables(struct int=
el_atomic_state *state)
> =20
>  			intel_update_crtc(state, crtc);
> =20
> +			if (!skl_ddb_entry_equal(&new_crtc_state->wm.skl.ddb,
> +						 &old_crtc_state->wm.skl.ddb))
> +				wait_pipes |=3D BIT(pipe);
> +
> +			/* Don't split the joined pipes across frames */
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
Does deferring the vblank wait allow a joiner primary's DSB to race ahead
of its secondary's DSB and expose a live DDB overlap to a third pipe?

Consider joined PIPE_A (DBUF_S1|DBUF_S2) and PIPE_B (DBUF_S3|DBUF_S4) on
DISPLAY_VER >=3D 13 when PIPE_C is enabled or grows into PIPE_B's old DDB
range.  PIPE_B's DDB shrinks so its planes all need noarm DDB/watermark
updates, while PIPE_A's DDB is unchanged and has no plane updates.

Under INTEL_COMMIT_DSB, intel_update_crtc() starts each DSB asynchronously
and returns before intel_atomic_dsb_wait_commit() runs later in
intel_atomic_commit_tail().  With PSR2 trans-push, dsb_chicken() sets
DSB_SKIP_WAITS_EN, letting PIPE_A push TRANS_PUSH before PIPE_B finishes:

CPU                       PIPE_B DSB                PIPE_A DSB
intel_update_crtc(B)
  intel_dsb_commit(B) --> plane noarm DDB writes
  defer vblank wait
intel_update_crtc(A)
  intel_dsb_commit(A) ----------------------------> skips vblank evade
                                                    TRANS_PUSH (wakes PSR)
                          (still writing / evades;
                           keeps old DDB at vbl N)  vblank N latches A
wait_for_next_vblank(A)
  wait_pipes &=3D ~joined
commit PIPE_C into old B DDB  <-- live DDB overlap

When vblank N completes, intel_crtc_wait_for_next_vblank() returns and
clears wait_pipes for all joined pipes even though PIPE_B still scans out
its old DDB until vblank N+1.

Because entries[PIPE_B] already holds PIPE_B's shrunk DDB, PIPE_C is then
committed into PIPE_B's active old DDB blocks, which can cause FIFO
underruns, visual corruption, or DSB idle timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796827660.gi=
t.mika.kahola@intel.com?part=3D4
