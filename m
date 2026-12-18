Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECCA606AAC0
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 12:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuDCZNju
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2924113642;
	Fri, 18 Dec 2026 12:30:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0ED210E0AD;
 Fri, 18 Dec 2026 12:30:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D2F586271D;
 Fri, 18 Dec 2026 12:30:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE9D1F000DE;
 Fri, 18 Dec 2026 12:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797597012;
 bh=1YSgLiHz2unYjuGFKUAfavPrP6bO+kmiGlbIUGm97Ro=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LuDCZNjuIarYVOpjbqw2dMwzbCABGJjp2kyFcpisnZWiz3a9IaaLWIoANmcpPXi5k
 rvh4EQZmBFfjt4bw/8lnQE/Pwu5Fr3/kvkI+cG155vzqeB/ZnPjZZ6YtP1P/iErHur
 SDzT1suIoHP3M0+WMMLpZXxsV5ZyLNIqtEipG524NOEl4sctTQsP0+S9OfKsig3HYj
 fYK4f6naWEVZ9PBTVsypY8zss2YTC0tllqe1OHIYW2njrogooK8K8v2eGFSPTFj2JE
 QSujjxKQsHdTjdgEVmBTNPj3vQ3IvGOz9il88jHoQHPBZjiEZdZOAcoAVNh9adOIeG
 u+WkXpOzsNe0g==
Message-ID: <sashiko-outbox-277617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/dsi: Allow 5 ms for link readiness
To: "Mika Kahola" <mika.kahola@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218121943.3767135-1-mika.kahola@intel.com>
References: <20261218121943.3767135-1-mika.kahola@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:30:12 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dsi: missing Fixes trailer for LINK_READY timeout bug
  fix
--

commit 28bead7ebf6daf6258ed6dd6469a4d641ce18304
Author: Mika Kahola <mika.kahola@intel.com>

> drm/i915/dsi: Allow 5 ms for link readiness
>
> Some DSI panels take longer than 2.5 ms to assert LINK_READY.
> Increase the wait timeout to 5 ms to accommodate them.
>
> v2: Add stable@vger.kernel.org (Jani)
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>
> Acked-by: Jani Nikula <jani.nikula@intel.com>

[Severity: Low]
As reported by Jani Nikula on v1 [1], this fixes a DSI LINK_READY timeout
for panels that take longer than 2.5 ms and is tagged for stable.  Should
this also include:

  Fixes: 70f4f502c47e ("drm/i915/icl: Program TRANS_DDI_FUNC_CTL registers")

[1] https://lore.kernel.org/r/834013101d0439639457d14d23167da584bf4e2d@inte=
l.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218121943.3767=
135-1-mika.kahola@intel.com?part=3D1
