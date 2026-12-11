Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE67F606A32F
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 06:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp/dIhGb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADB7D10E7B0;
	Fri, 11 Dec 2026 06:23:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 206D810E7B0;
 Fri, 11 Dec 2026 06:23:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 99D64611EC;
 Fri, 11 Dec 2026 06:23:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3425F1F0093B;
 Fri, 11 Dec 2026 06:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796970215;
 bh=4rn9OKeMruSLIdM0jlF9+tOU3fINBE6YJVkaHeA7rns=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Sp/dIhGbWgkojRaU/1ud0RhGjmUxWiF+DQ9fmUpvxxZzo430vCcRtn6HzdV56vLXy
 M2SgbfSP2Unw978bPR8wi/iw6mOVj8oq7oXS3UK80cMBbU1sNJ+U6mFY9K4SmG+St4
 h7geqQI+JGVsmuVdgepMygxb5L2UqGNBHC2quST+++I45kB7FjJ5BB9AX/6Oisj3oy
 Wj/oqwcaIf2YFdUzQ1aLtZ0NlqqDVEwgHLULDtD26wUace7yr7u066+VsmJs46JBzW
 cSW15M6HatYIv/smcA3kYjskhDIfwYfrK4GQl4LZhrp+qjWUKAeR6wZ57XcnkKajrI
 IGy1Mmqm+b16A==
Message-ID: <sashiko-outbox-262670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/display: Set conn_state crtc during sanitize
 encoder disable
To: "Ankit Nautiyal" <ankit.k.nautiyal@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211055303.2030126-1-ankit.k.nautiyal@intel.com>
References: <20261211055303.2030126-1-ankit.k.nautiyal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:23:34 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/display: missing Fixes trailer for
  intel_sanitize_encoder() bug fix
--

commit 822ed5459a66f18233206a4d8794f7a72317b61f
Author: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

> drm/i915/display: Set conn_state crtc during sanitize encoder disable
>
> intel_sanitize_encoder() calls the encoder disable hooks before the
> connector atomic state is updated, so conn_state->crtc can still be NULL.
> Hooks like vlv_disable_backlight() use it and can oops.
>
> Temporarily set conn_state->crtc along with best_encoder.
>
> Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

[Severity: Low]
This fixes a NULL pointer dereference introduced when vlv_disable_backlight=
()
was changed to dereference old_conn_state->crtc unconditionally.  Should th=
is
include:

  Fixes: 7d025e0804f2 ("drm/i915: Pass atomic state to backlight enable/dis=
able/set callbacks.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211055303.2030=
126-1-ankit.k.nautiyal@intel.com?part=3D1
