Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CEC606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 04:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCFUZlEc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B7A210E33E;
	Thu, 24 Dec 2026 04:06:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D1C410E6E2;
 Thu, 24 Dec 2026 04:06:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8B0BC609E8;
 Thu, 24 Dec 2026 04:06:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EE81F000D9;
 Thu, 24 Dec 2026 04:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798085210;
 bh=NOH1PwJpqH9pcZzcZbhiUzAxzP6/7/CogISBalBUgHE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hCFUZlEcO1bMYmQ1jMSgkLkaQzC16IHIvnxlFemaB4wN3kKN+F+8to/T6nYobY29X
 JAblDqlgp3Ogp0+VYtgJm2wF/JkScA6Gfzh9hhDKMVC3xzxH++iGSCbIZJbt+Bx11y
 ttN/MJkwYQ0Qe/0RFEAYrWus3tN5PGK0oXUs8wAhhSsGF1E0s5dn92DG3LIuzO1nZd
 ZRyvuwgNbEndS1uz07HtJ6o5xwS1blfAyCJPLeZINIWmA/7nZ5yucWSXdi/yBecI57
 lfULT79MTyLAxXrwWzVyoDH137WdcVzyeyqtbTPVBT5COYJ1bjQKaW43IJEJe3B0Ci
 WjESnNPZTZCnQ==
Message-ID: <sashiko-outbox-286841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] drm/xe/display: Don't bind the initial FB over
 the firmware's GGTT range
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261224035412.3035032-5-suraj.kandpal@intel.com>
References: <20261224035412.3035032-1-suraj.kandpal@intel.com>
 <20261224035412.3035032-5-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:06:49 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/display: initial_plane_bo() can overwrite another
  pipe's live GGTT PTEs
--

commit 68641378dfb477482add7bb5b95ac45b6fd2c287
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/xe/display: Don't bind the initial FB over the firmware's GGTT range

This commit switches initial_plane_bo() to
xe_bo_create_pin_map_at_novm_avoid_ggtt() so the initial framebuffer's new
GGTT binding avoids the firmware's GGTT range, and logs the chosen GGTT
address.

> diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/=
drm/xe/display/xe_initial_plane.c
> index 95c07b0303960..5fdfb71cc86a9 100644
> --- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
> +++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c
> @@ -120,8 +120,9 @@ initial_plane_bo(struct xe_device *xe,
>  			    dma_addr, &phys_base);
>  	}
> =20
> -	bo =3D xe_bo_create_pin_map_at_novm(xe, tile0, size, phys_base,
> -					  ttm_bo_type_kernel, flags, 0, false);
> +	bo =3D xe_bo_create_pin_map_at_novm_avoid_ggtt(xe, tile0, size, phys_ba=
se,
> +						     base, ttm_bo_type_kernel,
> +						     flags, 0, false);

[Severity: Medium]
Can this overwrite another active pipe's live GGTT PTEs on a multi-display
boot?

intel_initial_plane_config() handles active CRTCs one by one, binding each
pipe before querying the next pipe's PLANE_SURF.  Passing only the current
pipe's base as ggtt_avoid lets xe_bo_ggtt_insert_avoid() bind low in the GG=
TT
without knowing about other active pipes' firmware ranges.

If firmware has a second pipe scanning out a distinct framebuffer at a lower
GGTT address, binding the first pipe overwrites the second pipe's live PTEs.
When the loop reaches the second pipe, xe_ggtt_read_pte() reads the
overwritten PTE, causing takeover to fail and the plane to be disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224035412.3035=
032-1-suraj.kandpal@intel.com?part=3D4
