Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCBC606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 07:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqabKTfH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F9D110F044;
	Mon,  7 Dec 2026 07:48:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C478A10F00F;
 Mon,  7 Dec 2026 07:48:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0EC0360CA6;
 Mon,  7 Dec 2026 07:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03751F00936;
 Mon,  7 Dec 2026 07:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796629697;
 bh=zZ8e3GmrZ9YRo7BqPCQ5ZDeiE81mB5dBN/+J/qMXeh4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PqabKTfH5OT1NOq8jk4AwIF5Lj+z2Zcru8K2AaMvn2jntwtUrG0UYDGIP4ZKW7gDY
 nPtAuXkiL3GjkZhsaAGVeSCnSjIHTxQ4cIRrlqnFm8R/4YZubODDt1N5zXjm/Ngmee
 3eKGp05f95HZZBc/4XGCr8/0APQ0bbZYTmKVSUmWpTs0IkHVs/y+JdlsWHffkTb4OF
 cDC+2sOJWZp5ynXZEQ3KHMu2D/eJXHRM6gWx01xtZN9H/84jRgicys31IDrRAVHJS8
 drIgNr3pH0tbWBmPYogb3jsR0bYAlot9gbLqM+mUAoLy5Vqz+zNYH5RRTP9cBf2mv8
 xU2qR0OxsfJQg==
Message-ID: <sashiko-outbox-253507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/i915/cmtg: Move CMTG disable conditions into
 intel_cmtg_disable()
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207073135.2336240-1-animesh.manna@intel.com>
References: <20261207073135.2336240-1-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:48:17 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/cmtg: intel_cmtg_is_allowed() left non-static in
  intel_cmtg.h
--

commit dca378a1826d034c2edb75d91c300b8175716e1f
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/cmtg: Move CMTG disable conditions into intel_cmtg_disable()

This commit moves the cmtg.enabled and intel_cmtg_is_allowed() checks
along with intel_cmtg_set_clk_select() from hsw_crtc_disable() and
intel_update_crtc() into intel_cmtg_disable().

> diff --git a/drivers/gpu/drm/i915/display/intel_cmtg.c b/drivers/gpu/drm/=
i915/display/intel_cmtg.c
> index 3c0f5b2fb2e70..b7f4c4755bf0b 100644
> --- a/drivers/gpu/drm/i915/display/intel_cmtg.c
> +++ b/drivers/gpu/drm/i915/display/intel_cmtg.c
> @@ -180,9 +180,11 @@ void intel_cmtg_disable(const struct intel_crtc_stat=
e *crtc_state)
>  	enum transcoder cmtg_transcoder =3D to_cmtg_transcoder(crtc_state->cpu_=
transcoder);
>  	u32 clk_sel_clr =3D 0, interrupt_mask =3D 0;
> =20
> -	if (!crtc->cmtg.enabled)
> +	if (!crtc->cmtg.enabled || !intel_cmtg_is_allowed(crtc_state))
>  		return;

[Severity: Low]
Can intel_cmtg_is_allowed() be made static and removed from intel_cmtg.h
now?

With hsw_crtc_disable() and intel_update_crtc() no longer calling it,
intel_cmtg_is_allowed() has no callers outside intel_cmtg.c.  It is
currently defined below intel_cmtg_disable(), so making it static would
also mean moving it above intel_cmtg_disable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207073135.2336=
240-1-animesh.manna@intel.com?part=3D1
