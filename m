Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C821E606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZMx5zv/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82CA310EFD3;
	Wed, 23 Dec 2026 09:56:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3ECA10E363;
 Wed, 23 Dec 2026 09:56:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F0DB7601EE;
 Wed, 23 Dec 2026 09:56:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6951F000D9;
 Wed, 23 Dec 2026 09:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798019770;
 bh=MNiiKPZxrmgEnGumWnmTmmF4O1Y/yNd+ejRKQvhL5vA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iZMx5zv/d6FqKlqpSxoYmc2oH2tgTyzz7T+z3mfJsTVxaWgAuZGpo18X9VfoXuPaE
 RR3wPUl0VxxcFVjn3htzsG77u7oTJx7vKITg5HzKaXuH3gmA5G/CtkpNNRcXO/R7ID
 yXHP6ZKqFx4Q+at8t63p+t3hSQzUvN9tvkSqJZRgR5QNM98tI2O9I+fBjck5RW+eN3
 0Vp89mDrlN/XV1zG/gV5lA/jcVX8uBZ1czJ0BGX0VZ3JzdyTOvRHniG3Ek2vh2jYs4
 Rn6uYuEIw0/LxrkcllC/Gb42SU8v3+N9bzBx5YtHXfkbpJeiLGfoYRCdtsX/WcTOE6
 JODmURR9jW0BA==
Message-ID: <sashiko-outbox-285884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/xe/display: Bind the initial FB at the
 firmware's GGTT address
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261223093947.2381297-5-suraj.kandpal@intel.com>
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
 <20261223093947.2381297-5-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:56:10 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: initial_plane_bo() may bind stolen BO outside BAR 2
  aperture
- [Medium] drm/xe: initial_plane_bo() high GGTT binding fragments SR-IOV
  PF pool
- [Medium] drm/xe: error teardown clears live scanout GGTT PTEs before
  plane disable
- [Low] drm/xe: commit message misstates i915 initial_plane_vma() GGTT
  placement
--

commit 5540209c28a06799890737cd485690061c083a01
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/xe/display: Bind the initial FB at the firmware's GGTT address

This commit switches initial_plane_bo() to xe_bo_create_pin_map_at_ggtt_nov=
m()
so the initial framebuffer is bound at the firmware's GGTT address instead =
of
an arbitrary GGTT offset, and logs the resulting binding.

> Bind it at the GGTT address the firmware used instead, like i915 does.

[Severity: Low]
Is this description of i915 accurate?  In
drivers/gpu/drm/i915/i915_initial_plane.c:initial_plane_vma(), i915 sets
base =3D 0 first (while reserving plane_config->base to avoid overlapping
live scanout PTEs) and only falls back to plane_config->base if pinning
at 0 fails.

> diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/=
drm/xe/display/xe_initial_plane.c
> index 95c07b0303960..90943a41499dc 100644
> --- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
> +++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c
> @@ -120,8 +120,8 @@ initial_plane_bo(struct xe_device *xe,
>  			    dma_addr, &phys_base);
>  	}
> =20
> -	bo =3D xe_bo_create_pin_map_at_novm(xe, tile0, size, phys_base,
> -					  ttm_bo_type_kernel, flags, 0, false);
> +	bo =3D xe_bo_create_pin_map_at_ggtt_novm(xe, tile0, size, phys_base, ba=
se,
> +					       ttm_bo_type_kernel, flags, 0, false);

[Severity: High]
Can this bind a stolen BO outside the PCI BAR 2 aperture on pre-1270
integrated GPUs?

When xe_ttm_stolen_cpu_access_needs_ggtt(xe) is true, stolen memory CPU
access goes through PCI BAR 2 (mgr->io_base, typically 256 MiB), but
neither initial_plane_bo() nor xe_bo_ggtt_insert_at() caps placement to
pci_resource_len(pdev, 2) (unlike i915's PIN_MAPPABLE).

xe_bo_create_pin_map_at_aligned() then calls xe_bo_vmap(bo) ->
__xe_ttm_stolen_io_mem_reserve_stolen(), adding xe_bo_ggtt_addr(bo) to
mgr->io_base without checking BAR 2 length.  If firmware placed the FB
above BAR 2, ioremap_wc() maps past the BAR and can corrupt MMIO or RAM.

[Severity: Medium]
Does binding at the firmware GGTT address fragment the SR-IOV PF
shareable GGTT pool?

On SR-IOV PF devices, VF ranges come top-down from the shareable pool, so
ggtt_usable_insert_flags() forces DRM_MM_INSERT_LOW for PF allocations.
Because xe_bo_ggtt_insert_at() tries [base, base + size) before [0, base),
a high firmware FB address bypasses DRM_MM_INSERT_LOW.

When xe_display_bo_fbdev_bios_fb_takeover() keeps the original BO for
fbdev (on DGFX or stolen-preferred platforms), that high GGTT node stays
pinned indefinitely and can cause VF GGTT provisioning to fail.

[Severity: Medium]
Can error teardown clear live scanout GGTT PTEs while the primary plane is
still active?

With bo bound in-place at [base, base + size), if xe_bo_pin() or
xe_bo_vmap() fails in xe_bo_create_pin_map_at_aligned(), dropping the BO
reference runs xe_ggtt_remove_bo() -> ggtt_node_remove() ->
xe_ggtt_clear().

During xe_display_init_early(), XE_GGTT_FLAGS_ONLINE is already set while
ggtt->scratch is still NULL, so xe_ggtt_clear() writes zeroed non-present
PTEs across the live scanout range.  intel_find_initial_plane_obj() only
disables the plane after returning NULL, causing display GGTT/DMAR faults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223093947.2381=
297-1-suraj.kandpal@intel.com?part=3D4
