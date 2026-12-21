Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8798606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 11:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oX4Exa+d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FBD010F55E;
	Mon, 21 Dec 2026 11:11:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34FA310F564;
 Mon, 21 Dec 2026 11:11:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 540E0609E8;
 Mon, 21 Dec 2026 11:11:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17871F000D9;
 Mon, 21 Dec 2026 11:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797851489;
 bh=3qZVM7MT8z681GZ12t1blMI2w5Q62z5PlO1cOwM1QMc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oX4Exa+dtHggPrXJ3fG3dV+ZTw1gdaXIFJp9u+yGx341GsGdadQykfrN/Oy4Oh76N
 xBRs8A27PMJg5a/l3YmYV4Ed4atjIOttESQy20vc0Ho0LIP8wTnwhmjkuPbmYEBtl2
 umU8PvL94f8RfJXI8lXwkkHh6TE7J/8geobX3DTA/ReLTM5CCnlNNVtrqVna9FBXBj
 wYw+i5wliBnUGsy5pQYyiq77mbKvYQg2FPioN2fZxDDEVI2dO6fDnejQVES1g7jmQX
 S+CTUMEMq5kEolBSXeHPNY6wcEf1340nrcJbWW0FfyhFyT2ih+y90cyePCJ+tAtlH7
 AmgDgY06G00KQ==
Message-ID: <sashiko-outbox-281525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/5] drm/i915/wm: Add all planes of a selective fetch
 pipe when the ddb changes
To: "Mika Kahola" <mika.kahola@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261221104915.289330-4-mika.kahola@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-4-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:11:28 +0000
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
- [Medium] drm/i915: stale Early Transport plane positions after
  skl_compute_ddb()
--

commit 752f13cbe61c9d62f9e3b58071e65e3b9a332942
Author: Mika Kahola <mika.kahola@intel.com>

drm/i915/wm: Add all planes of a selective fetch pipe when the ddb changes

This commit adds all enabled planes of a selective fetch pipe to the
atomic state in skl_compute_ddb() after skl_ddb_add_affected_planes().

> diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/d=
rm/i915/display/skl_watermark.c
> index c851a811329b2..e1ec221bf3ef5 100644
> --- a/drivers/gpu/drm/i915/display/skl_watermark.c
> +++ b/drivers/gpu/drm/i915/display/skl_watermark.c
> @@ -2604,6 +2604,13 @@ skl_compute_ddb(struct intel_atomic_state *state)
>  		ret =3D skl_ddb_add_affected_planes(state, crtc);
>  		if (ret)
>  			return ret;
> +
> +		/* Selective fetch is computed from all the planes of the pipe */
> +		if (new_crtc_state->enable_psr2_sel_fetch) {
> +			ret =3D intel_plane_add_affected(state, crtc);
> +			if (ret)
> +				return ret;
> +		}

[Severity: Medium]
Can this leave Early Transport plane positions (SEL_FETCH_PLANE_POS and
CURPOS_ERLY_TPT) stale when a pipe is pulled into state here?

skl_compute_ddb() runs after intel_plane_atomic_check(), so planes added
by intel_plane_add_affected() bypass intel_plane_atomic_check_with_state()
and do not get marked in new_crtc_state->update_planes (initialized to 0
by intel_crtc_duplicate_state()).

If the previous commit did a partial Early Transport update with
old_crtc_state->psr2_su_area.y1 > 0 enclosing a visible cursor or overlay
whose DDB does not change, duplicating the plane states clears
fb_damage_clips.

psr2_sel_fetch_compute_su_area() then computes a new psr2_su_area starting
at y1 =3D 0, while psr2_sel_fetch_area stays identical for the enclosed
plane, so psr2_sel_fetch_apply_su_area() leaves its bit clear in
update_planes.

During commit, intel_psr2_program_trans_man_trk_ctl() updates
PSR2_MAN_TRK_CTL and PIPE_SRCSZ_ERLY_TPT for y1 =3D 0, while
intel_crtc_planes_update_noarm() and skl_crtc_planes_update_arm() skip the
plane, leaving SEL_FETCH_PLANE_POS and CURPOS_ERLY_TPT with the old
relative y offset and shifting the plane or cursor vertically on screen.

Setting update_planes for planes added here, or marking visible planes in
psr2_sel_fetch_apply_su_area() whenever enable_psr2_su_region_et is active
and psr2_su_area.y1 changes, would avoid the stale position registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221104915.2893=
30-1-mika.kahola@intel.com?part=3D3
