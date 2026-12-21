Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3786606A332
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 11:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeXH6jCR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BF9F10F54A;
	Mon, 21 Dec 2026 11:00:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C671C10F551;
 Mon, 21 Dec 2026 11:00:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9381840B61;
 Mon, 21 Dec 2026 11:00:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B0F1F000D9;
 Mon, 21 Dec 2026 11:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797850848;
 bh=sBcoOFBGU3EDC/A6vYmDs/FIs0vpzRkfRi7nFHZus3k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SeXH6jCRlQu3on69AAAEpktKOsRM4j3JhD2mDcpZECpBDUp7NTphzEAB1VrO3F4ah
 lsnodwkd1bmdRMwNW4Kt4qYeEakv1eSS7ppbBSFVbCz26tdclIJRe1MaYNW3Qc8qt2
 xz+aXy0CtfspYvbgGE1Fi0xtQArC3L+rkvbeREWsRgPijgKNtpK/rAkweOEK/ZA1Mj
 iG6c0QjQi9Wg6z33N5IR9CInI9CunUTRVW86WDhMFMGBrzxPPmQNpzDW75WNWmcXXI
 /caYJMmyBODCG2g1oG/52Lp5AJgP5qTXi7pcE9HpUELk4W2BIGth3zgiBDqb1H52TC
 HxB8NNNPUbLqA==
Message-ID: <sashiko-outbox-281510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] drm/i915/wm: Recompute the final watermarks for
 pipes added by the ddb code
To: "Mika Kahola" <mika.kahola@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261221104915.289330-2-mika.kahola@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-2-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:00:48 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/wm: missing Fixes trailer for commit ef79d62b5ce5
--

commit 74ac03f6761603b0a10ba76ea7a014eb466322cb
Author: Mika Kahola <mika.kahola@intel.com>

> drm/i915/wm: Recompute the final watermarks for pipes added by the ddb co=
de
>
> The final watermarks are reloaded from the raw ones only for the pipes
> already in the atomic state. A pipe added by the ddb allocation keeps
> its old final watermarks, where the levels that did not fit are zeroed.
> The plane ddb allocation then starts from a zeroed level and skips the
> pruning of the levels below it.
>
> On Lunar Lake, enabling a third pipe for the second time next to a pipe
> with three planes left two of the planes with 11 blocks of ddb each,
> while their enabled level 0 watermark needs 16.
>
> Reload the final watermarks after the ddb allocation has added its
> pipes.
>
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>
> Reviewed-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

[Severity: Low]
This fixes a regression from commit ef79d62b5ce5 ("drm/i915: Encapsulate
dbuf state handling harder"), which moved adding DDB-affected CRTCs into
skl_crtc_allocate_ddb() after the skl_build_pipe_wm() loop had already
reloaded wm.skl.optimal from wm.skl.raw.  Should this include:

  Fixes: ef79d62b5ce5 ("drm/i915: Encapsulate dbuf state handling harder")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221104915.2893=
30-1-mika.kahola@intel.com?part=3D1
