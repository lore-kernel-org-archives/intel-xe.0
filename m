Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95159606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT80bySV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5505210E9E8;
	Fri, 18 Dec 2026 08:18:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69A2110E9E8;
 Fri, 18 Dec 2026 08:18:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 67E2360E32;
 Fri, 18 Dec 2026 08:18:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B791F000D9;
 Fri, 18 Dec 2026 08:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797581927;
 bh=D+f0GebfX1EIlry3n+ypSRzbacbXYY1ruGcecpOIOPY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HT80bySVYTZJoJl0LJpyre1v0l5FxrX68J3d6yirOp/Kt007zTS1zBslVzZJ/NmSA
 SRm2aBjwrG5eQUf7eK8eq05qFy8TYkIDOGLScnYTwWpJOO3hkpmDay0AMcZ1YfUrBo
 S/zHy7ZGkZnfbnHuKTYIFAeEHwiL9YRoInrQlVMcXR1TCnzouxsh8VEdVPjgEagHw4
 PeLYKXJniJD9pvpSK/+X1j1fO9hP/OeH87zaej2I8l4ctrSbGrBAO8shCe1WYVVmNu
 CnJS5bwBXMWe7XsxkCDTTaWpImAcCFudZNIL8sMaYhTCD7vQeVn2E+VwJzvHYh92pE
 IVzatQ6HuVqow==
Message-ID: <sashiko-outbox-276978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/xe: Derive the initial FB stolen offset from
 its GGTT PTE
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218080618.3325585-2-suraj.kandpal@intel.com>
References: <20261218080618.3325585-1-suraj.kandpal@intel.com>
 <20261218080618.3325585-2-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:18:45 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: new GGTT mapping in initial_plane_bo() can overwrite
  live GOP PTEs
--

commit 995bd5624dd838d2b9d14619d4b26f11227c6fee
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/xe: Derive the initial FB stolen offset from its GGTT PTE

On integrated platforms, this commit derives the initial framebuffer's stol=
en
memory offset from its GGTT PTE minus xe_ttm_stolen_gpu_offset(), rather th=
an
assuming a 1:1 mapping from the GGTT address.

> diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/=
drm/xe/display/xe_initial_plane.c
> index 8988c07e61934..35c44c9fc0d1a 100644
> --- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
> +++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c

[ ... ]

> @@ -99,8 +99,31 @@ initial_plane_bo(struct xe_device *xe,
>  			return NULL;
>  		}
> =20
> -		phys_base =3D base;

[ ... ]

> +		phys_base =3D dma_addr - stolen_base;
>  		flags |=3D XE_BO_FLAG_STOLEN;
> +
> +		drm_dbg_kms(&xe->drm,
> +			    "Initial plane dma_addr=3D0x%llx phys_base=3D%pa (stolen)\n",
> +			    dma_addr, &phys_base);
>  	}
> =20
>  	bo =3D xe_bo_create_pin_map_at_novm(xe, tile0, size, phys_base,

[Severity: Medium]
Can the new GGTT binding created by xe_bo_create_pin_map_at_novm() overwrite
live GOP scanout PTEs?

Previously, phys_base equaled base, so __xe_bo_create_locked() passing
start + xe_bo_size(bo) to xe_ggtt_insert_bo_at() kept the new GGTT node
above the GOP's scanout range.  Now phys_base is a stolen offset (often 0),
and nothing reserves plane_config->base in ggtt->mm.

When the GOP maps the FB in a range overlapping the search starting at
max(phys_base + size, ggtt->start), __xe_ggtt_insert_bo_at() allocates over
it and overwrites live PTEs via xe_ggtt_map_bo() before
skl_fixup_initial_plane_config() redirects PLANE_SURF, corrupting scanout.

Reserving the GOP's GGTT range in ggtt->mm until the plane is switched over,
as i915 does in initial_plane_vma(), would prevent the overlap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080618.3325=
585-1-suraj.kandpal@intel.com?part=3D1
