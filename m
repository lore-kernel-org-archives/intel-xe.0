Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3599606A32E
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR6WB8SP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B591210E1BC;
	Thu, 10 Dec 2026 09:55:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D13A710E1BC;
 Thu, 10 Dec 2026 09:55:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EE171624C3;
 Thu, 10 Dec 2026 09:55:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF961F0092B;
 Thu, 10 Dec 2026 09:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796896536;
 bh=w/6mND86Q9w1xTWxfTs5e2QfJUOjdLJLGf0JB5MPmmM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aR6WB8SPm6Y0NOa3XqTg34WXXhcR9i2LZg27Jgm5GdkX2j7gB8qGi8QuQjO04nL4q
 9lo0Gd3JuWoXkQnl34VNHVFbCtBXDgxwyBljgOUWyJEFjyA0IGVw0jiUpTd1DRJTXM
 gx0u1vn1rVzfdrQLLhnKkOgVmEVAD7/5CcRymZv7Y31G/BKw0jTW3BvXimcneePTgH
 jAOvGvkkGTnOML09NdDVOIGphR7ytkFbfpw4jFYwsqLZT23H+E0NfR+wP737p7Lvit
 jdXCf9OHiAXg+hGlDbO4JzHr+pleQkQrPtJAqtYgLT6OkBtiHgeqsLoCx+eo3osYLG
 2dcDptLmCUaSw==
Message-ID: <sashiko-outbox-260732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on
 crtc state duplication
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:55:36 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/i915: clearing plane_color_changed undersizes DSB for
  unchanged planes
--

commit 2841badb129eb12aab20ba2f0b9796d76767f7c9
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/color: Clear plane_color_changed on crtc state duplication

This commit resets crtc_state->plane_color_changed to false in
intel_crtc_duplicate_state() so that the flag does not stay set across
subsequent commits on the same CRTC.

> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/dr=
m/i915/display/intel_atomic.c
> index b042c3cc78e11..e80f19cb91735 100644
> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c
> @@ -269,6 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
>  	crtc_state->update_wm_post =3D false;
>  	crtc_state->fifo_changed =3D false;
>  	crtc_state->preload_luts =3D false;
> +	crtc_state->plane_color_changed =3D false;

[Severity: High]
Can clearing plane_color_changed here overflow the commit DSB buffer when
an unchanged plane with an active color pipeline is added to update_planes?

When a plane has an active 3D LUT and a later commit changes another plane's
DDB or watermarks, skl_ddb_add_affected_planes() runs after
intel_plane_atomic_check().  It adds the unchanged plane to update_planes
with its duplicated hw.lut_3d intact while plane_color_changed stays false.

commit_dsb_max_cmds() then sizes the DSB buffer for 1024 commands, but
icl_plane_update_noarm() still calls intel_color_plane_program_pipeline()
-> glk_load_lut_3d(), emitting 4915 writes.  This overflows the buffer in
assert_dsb_has_room() and drops later commands, causing flip_done timeouts.

Commit "drm/i915/color: Skip plane color pipeline programming when
unchanged" later in the series gates intel_color_plane_program_pipeline(),
so moving it before this patch and adding Cc: stable would avoid breaking
bisection and v6.19+ stable kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091340.1257=
377-1-chaitanya.kumar.borah@intel.com?part=3D1
