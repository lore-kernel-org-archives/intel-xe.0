Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEFE606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRjeNA/n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 770E910FA44;
	Wed, 16 Dec 2026 07:09:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 854DF10E79F;
 Wed, 16 Dec 2026 07:09:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3A86944030;
 Wed, 16 Dec 2026 07:09:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0194A1F00936;
 Wed, 16 Dec 2026 07:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797404970;
 bh=lqbnZYCtHdSzTxyRtZGap/3Ww7yFHBqNBZFPlU9uyUk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hRjeNA/nIKeaMCNLeoJNIP1vg1OVVosUGdOFd6ibSA/TA43Kf7TfHkQXuxQ4PYlxz
 wTEUy/z0D9X691zOxExwObh0g9/KAJ4OUwQJjekHs4ENrRGByW0oMPk3ZvdREhWh/7
 CMOY7jBzvc/3L9jr1NTL2cqG81hmBJfPct7D653l6Ty0qhxG2FBBf5WFknBzGppNBn
 IfVToi44GNt7HVWvAt2EvO7n+swqxGKB5qRjAaVULGWEEQfRrDxqCUkkC4c3+8tA4M
 tHOOIKa6g7P8c4mLqEWZIgYDIeiR/xsfcAWpZlTDz9zzR+kuxWIbmcX4W7mclm5wJk
 HS+Ty8juvz5Uw==
Message-ID: <sashiko-outbox-272355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/display: Join MBUS before writing the new DDB
 allocation
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216064954.2147507-1-suraj.kandpal@intel.com>
References: <20261216064954.2147507-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:09:29 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/display: missing Fixes trailer for
  skl_commit_modeset_enables()
--

commit a4de98a96f043ab3479e2d626c8d045243ac88b7
Author: Suraj Kandpal <suraj.kandpal@intel.com>

> drm/i915/display: Join MBUS before writing the new DDB allocation
>
> Bspec says MBUS joining must be configured first and the DBUF
> reallocated afterwards when going down to a single pipe. On the MMIO
> commit path intel_pre_update_crtc() already writes PLANE_BUF_CFG via
> the plane noarm hooks, and that currently happens before
> intel_dbuf_mbus_pre_ddb_update() sets MBUS_JOIN. So for a split ->
> joined transition with pipe A/B staying active pipe A gets its >2048 block
> allocation written while MBUS_CTL still says split.
>
> Do the MBUS join update before the noarm plane programming.
>
> Bspec: 68868, 68907
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

[Severity: Low]
This fixes the MBUS join versus DDB programming order introduced when
intel_dbuf_mbus_pre_ddb_update() was placed after the
intel_pre_update_crtc() loop in skl_commit_modeset_enables().  Should this
include:

  Fixes: 8c5dbb5039fd ("drm/i915: Implement vblank synchronized MBUS join c=
hanges")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216064954.2147=
507-1-suraj.kandpal@intel.com?part=3D1
