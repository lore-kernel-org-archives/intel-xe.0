Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A51606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 15:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHZT13WH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D91FA11233D;
	Wed,  9 Dec 2026 15:05:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82B9111233D;
 Wed,  9 Dec 2026 15:05:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3843042A7E;
 Wed,  9 Dec 2026 15:05:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24F01F0092B;
 Wed,  9 Dec 2026 15:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796828708;
 bh=+Qk5pzS29m8Y01/O0pesv2f026VIGm6CFw3IgKufZV0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KHZT13WHErSdaBnpLexywJAmm48eUBmw3xuXcYy6pasvkg/pNB15ogiCcw/BPQaCD
 iwFriay0+FR0jLVluM9vbRdO/R9PQgTUEnXdYgGTJ/7JNixPq4VI0AfUhhN+BDiGZe
 HCTIrvoNlNRopKvho2MznfGiIS0OmqMIUp0Vo+67974HlGa1U+aMeGST2N3MSoNktc
 pI8XNZSt5M/3/ybOcWUMxEvPiIjBFc4MbOEJ2ZE4+TxBV/Vaqt98YtlQCYw7O61Fz3
 2/r8APtCTgZ9EJ56oYmUeZqO7Rwbb0bwu2cZXWM3V1btbOZJlySwET+U8lhbDlNSFw
 mLIC8ReOf73XQ==
Message-ID: <sashiko-outbox-258987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] drm/i915/wm: Recompute the final watermarks for
 pipes added by the ddb code
To: "Mika Kahola" <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <d42b4ba44c67fe9f1cf2064c319afe5d0dad70a7.1796827660.git.mika.kahola@intel.com>
References: <20261207145541.1667401-1-mika.kahola@intel.com>
 <cover.1796827660.git.mika.kahola@intel.com>
 <d42b4ba44c67fe9f1cf2064c319afe5d0dad70a7.1796827660.git.mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:05:07 +0000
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
- [Low] drm/i915/wm: missing Fixes trailer referencing commit
  ef79d62b5ce5
--

commit ff9f3d6e2cd60553d53b31f9b0e4a34c4ac27289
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

[Severity: Low]
This fixes a regression introduced when adding affected CRTCs moved into
skl_compute_ddb(), after skl_build_pipe_wm() already reloaded
wm.skl.optimal from wm.skl.raw.  Should this include:

  Fixes: ef79d62b5ce5 ("drm/i915: Encapsulate dbuf state handling harder")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796827660.gi=
t.mika.kahola@intel.com?part=3D1
