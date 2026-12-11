Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300D2606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 11:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZHtfdyn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF22B10E03A;
	Fri, 11 Dec 2026 11:00:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21A1110E03A
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 11:00:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD273411C8;
 Fri, 11 Dec 2026 11:00:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9698F1F00A10;
 Fri, 11 Dec 2026 11:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796986824;
 bh=NqTvcFyHpfZ/4Xg0VthBWUB8E6RkBEX40ljJtj+4c2I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iZHtfdynKfzmrBir9pr/OsUwOd1Vi+4vsyXxDgGqr4NeEJ8yJSkIs8lKKGrvbBo2Q
 tZL1vAPm3yciVEcAKVUhsGepRyiy9aqwvpdl2YIwUN4pnlGjQZ4JJKLMWpPwYcUoN6
 l8xuQ3wW/m93XFYiA4kKEFPw+Cv5sQ6Fq7rV92PdnueSNYj6cb/Sgl/AXZf0Us6nhq
 YCTRFZ0HZhn6LoyaKWZBX2StlJelb0YkBx5j5pRYwCVH6Vr0+IpFyu3DDmktZrL7C1
 coP3ueP6V/1sOwTqqysdBuKQSo7fG9UBm2iM4TnbwpDMElPEK4ySsoc3bXxQ3kNvZ7
 JIHVoGgKvIYMw==
Message-ID: <sashiko-outbox-263196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] drm/xe/vf: Query and reserve bad LMEM pages at init
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211101318.3556727-4-lukasz.laguna@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-4-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:00:24 +0000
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
- [Medium] drm/xe/vf: unbounded pagination loop in
  vf_query_and_reserve_bad_pages()
--

commit aab42a1ccb57337f3d591626b4fbff35eb981198
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Query and reserve bad LMEM pages at init

This commit queries the PF for bad LMEM pages during VF initialization via
the VF2PF_QUERY_BAD_PAGES relay action and reserves them in the VRAM
manager on a best-effort basis.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> new file mode 100644
> index 0000000000000..dfe925e44ca43
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c

[ ... ]

> +repeat:
> +	request[1] =3D FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_TILE, gt_=
to_tile(gt)->id) |
> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);

[ ... ]

> +	if (remaining) {
> +		/* PF must make progress, otherwise we would loop forever */
> +		if (unlikely(!num))
> +			return -EPROTO;
> +		start +=3D num;
> +		goto repeat;
> +	}

[Severity: Medium]
Can this pagination loop still spin forever if a buggy PF keeps returning
num > 0 with remaining > 0?

VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START is a 28-bit field, and
FIELD_PREP() silently truncates runtime values exceeding the mask.  Once
start reaches 0x10000000 it wraps back to 0 in request[1], and start +=3D n=
um
is never checked for overflow or against any upper bound.

Because this runs during VF initialization from
vf_guc_min_load_for_hwconfig(), a non-conforming PF hangs VF probe
indefinitely while holding GT forcewake and PCI probe locks.

Checking FIELD_FIT(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start) along
with an upper bound (such as the initial total or the tile LMEM page count)
and verifying that remaining strictly decreases would close the loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101318.3556=
727-1-lukasz.laguna@intel.com?part=3D3
