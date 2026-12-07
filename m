Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E35606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvgjYOvP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EC4710E577;
	Mon,  7 Dec 2026 16:18:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A486910E577;
 Mon,  7 Dec 2026 16:18:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 28100615E8;
 Mon,  7 Dec 2026 16:18:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65391F00A07;
 Mon,  7 Dec 2026 16:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796660298;
 bh=TsOyc7RUQo58QAqcFBl48ANyt2SynM3I/yqlEkz0vok=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UvgjYOvPwpJh5D6p+uYzmhGusgiDtn9zkQu4Dn+i3J4kPqCYrM7yfQFa32qfVN6sr
 hCmq8qActnLIess3xEvW4gbyMuhw65CL/2ikU8aCS7jX2pDvivPExzN+boRFDGRU7E
 aj2tOSve40HyL4l3iXuY4SuKhBbnuCrr9hp8XEUcqCUtLu2D/45CL3q0fHpFjGoFTg
 DdpJAfy6lLaq6i1ppZ8k9X4ztzfND7iVe6jPNYrh4CfyBGfX1V8KV8n55lmIM/BrQT
 xgJ553KVkV2xvaSow0YwmcOKn0+NThul3FDFb4KO+rPG6bTqiFM/RiViCpGEDstT5e
 Pe276067x8Xgg==
Message-ID: <sashiko-outbox-254451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] drm/i915/wm: Keep joined pipes together when the
 ddb changes
To: "Mika Kahola" <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261207145541.1667401-2-mika.kahola@intel.com>
References: <20261203084518.179927-1-mika.kahola@intel.com>
 <20261207145541.1667401-1-mika.kahola@intel.com>
 <20261207145541.1667401-2-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:18:18 +0000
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
- [High] drm/i915/wm: CRTCs added in skl_crtc_allocate_ddb() skip
  skl_build_pipe_wm()
- [Medium] drm/i915: skl_crtc_allocate_ddb() triggers extra vblank wait
  for joined pipes
--

commit 0bc9135edac837ba1932c1d05a4a3ea386b73b05
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/wm: Keep joined pipes together when the ddb changes

This commit extracts intel_joiner_add_crtcs() from
intel_joiner_add_affected_crtcs() and calls it in skl_crtc_allocate_ddb()
so that all pipes in a joiner set are added to the atomic state whenever
one pipe's DDB allocation changes.

> diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/d=
rm/i915/display/skl_watermark.c
> index ec1bfe46edefa..ddb0da1690dc4 100644
> --- a/drivers/gpu/drm/i915/display/skl_watermark.c
> +++ b/drivers/gpu/drm/i915/display/skl_watermark.c
> @@ -577,6 +577,11 @@ skl_crtc_allocate_ddb(struct intel_atomic_state *sta=
te, struct intel_crtc *crtc)
>  	if (IS_ERR(crtc_state))
>  		return PTR_ERR(crtc_state);
> =20
> +	/* Joined pipes are committed as one unit */
> +	ret =3D intel_joiner_add_crtcs(state, crtc_state->joiner_pipes);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * Used for checking overlaps, so we need absolute
>  	 * offsets instead of MBUS relative offsets.

[Severity: High]
Does adding unchanged joined CRTCs here leave their wm.skl.optimal state
stale for skl_crtc_allocate_plane_ddb()?

skl_compute_wm() runs skl_build_pipe_wm() before skl_compute_ddb(), so CRTCs
added here never reload wm.skl.optimal from wm.skl.raw.  If an untouched
joined partner had its highest watermark level disabled in an earlier commi=
t,
skl_check_wm_level() zeroed that level's min_ddb_alloc in wm.skl.optimal.

When enabling or disabling another pipe changes the joiner secondary's DDB,
skl_crtc_allocate_plane_ddb() runs on the added partner, sees
min_ddb_alloc =3D=3D 0 at the top level, and breaks immediately.  It then
reallocates plane DDB from a zero base and skips the watermark pruning loop.

With two or more active non-cursor planes having different min_ddb_alloc to
rel_data_rate ratios, a plane's DDB can shrink below its still-enabled
watermark levels.  skl_ddb_add_affected_planes() then commits mismatched
PLANE_BUF_CFG and PLANE_WM registers, which can cause FIFO underruns.

Calling skl_build_pipe_wm() for CRTCs added during skl_crtc_allocate_ddb()
would refresh wm.skl.optimal before plane DDB allocation.

[Severity: Medium]
Can pulling the unaffected joiner primary into the atomic state insert an
unnecessary vblank wait between the joined pipes in
skl_commit_modeset_enables()?

When disabling a pipe sharing DBUF slices with a joiner secondary, both
joined pipes end up in update_pipes.  The reverse loop updates the secondary
first while the primary remains in update_pipes, causing a vblank wait befo=
re
the primary commits even though its DDB is unchanged and non-overlapping.

This splits the joined pipes' commit across two frames and adds a full frame
of modeset latency.

Commit "drm/i915/display: Wait for the ddb update after the joiner primary
commits" only defers this wait when intel_psr_use_trans_push() is true,
leaving non-PSR and pre-Xe2 PSR2/Panel Replay joined displays affected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207145541.1667=
401-1-mika.kahola@intel.com?part=3D1
