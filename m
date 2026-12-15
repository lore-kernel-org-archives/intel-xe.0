Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329B2606A322
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akOZF57D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F072610E2B2;
	Tue, 15 Dec 2026 12:56:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1772510E2B2;
 Tue, 15 Dec 2026 12:56:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3C4BD621AA;
 Tue, 15 Dec 2026 12:56:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C91F51F00936;
 Tue, 15 Dec 2026 12:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797339380;
 bh=qhFIKi7UKSVRMMb8IMTOEts/1pcTx0traS25gci8uyQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=akOZF57Du/Ut2+CtcUBjsAA5E/FVQw4DGO+G9YTnvUJeiiKhUy36Ql1SG7jdUW6hZ
 cwQAzsgoOoGJY5W89m6Wz95+ZCybz2kwaA0jiSXWA2ugKiL00bTA6Wy2GZx05tD/VU
 sVifmXtKgX7mtIgl0jd8C5DRJ7Yy8zW4DnKfRmJ7pS9jS/JSF0Ywr3rDNq5NZ7t9Bo
 qOHy9lBaiBlk+0eDAK5+d8aBNStCzz5nyuv35jIbMetJ/aH5WDi58y0YhKKgv5tKAM
 55XOcZGMYGCc8PVtoT3BXYvvU0kdOFPLcy2CHZwagsK4u9nXqTpuBc5qqtaTE9dSMV
 xdln0z/NDBxKA==
Message-ID: <sashiko-outbox-270625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] drm/i915/wm: Recompute the final watermarks for
 pipes added by the ddb code
To: "Mika Kahola" <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261215124429.2987831-2-mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <20261215124429.2987831-1-mika.kahola@intel.com>
 <20261215124429.2987831-2-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:56:20 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/wm: missing Fixes trailer for commit ef79d62b5ce5
--

commit 105227dc54301ac9b5422cc65b34728daf729b20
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
This fixes a regression introduced when adding ddb-affected pipes was
moved into skl_crtc_allocate_ddb() inside skl_compute_ddb(), after
skl_build_pipe_wm() has already reloaded wm.skl.optimal from wm.skl.raw.
Should this include:

  Fixes: ef79d62b5ce5 ("drm/i915: Encapsulate dbuf state handling harder")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215124429.2987=
831-1-mika.kahola@intel.com?part=3D1
