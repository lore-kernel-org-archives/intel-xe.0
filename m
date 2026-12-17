Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D58606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CI3eku1V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 565C410E889;
	Thu, 17 Dec 2026 00:36:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FE7210E889
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:36:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 70FE560A78;
 Thu, 17 Dec 2026 00:36:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9A11F00936;
 Thu, 17 Dec 2026 00:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797467765;
 bh=U2awSrPk+ik9AS8Cxg5py5VwrRteNsVJhdZPG6BLUaU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CI3eku1VvA6WBnlEuHZaHxEMzJLYg9IZxvqZvE1Hrqqk/XFsCriBjJ/Q0sucFXszS
 TW5hpPzM9QRLzxmUfZjNpVQ5Ov0D+ZrmGwed9N697eq2Vrmyr7E7atyTDabrk+kEzK
 HiU/rp5UGCWhrT4qk1p9U859OXwPSImCS9RqqR6OwC+gLhkkCCOYy4b56nR9TQ2rNT
 F/7eho14tOqRJeUsW+lWTjV6WgxHxHZcS7AhHTBTvuyD4T9h6R9I/NRzIebtk5URAX
 +7zuXgSKYf1F2LBqu+1ri+ksWljxbhl7BjF5IponiNLKDx9htnXuKVeG6JkvcdHREU
 cWpBMKIatJ1dg==
Message-ID: <sashiko-outbox-274270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] drm/xe: Move debug configfs entries to
 xe_configfs_debug.c
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261217002505.916684-11-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-11-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:36:04 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: double free and invalid kfree() in
  xe_configfs_debug_release_config()
- [Medium] drm/xe: breaking configfs paths and gating attributes on
  CONFIG_DRM_XE_DEBUG
- [Low] drm/xe: orphaned debug configfs kernel-doc in
  xe_configfs_debug.c
- [Low] drm/xe: unused header includes in xe_configfs_debug and caller
  files
--

commit 61c941ac509728bceaf4bd1224ff569f20493b74
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Move debug configfs entries to xe_configfs_debug.c

This commit moves nine debug-oriented configfs attributes from
xe_configfs.c into xe_configfs_debug.c under a new debug/ subgroup gated
on CONFIG_DRM_XE_DEBUG, and updates callers to include
xe_configfs_debug.h.

> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_con=
figfs.c
> index 3a05e1cd9ddad..89ea5a94b3816 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c

[ ... ]

>  static struct configfs_attribute *xe_config_device_attrs[] =3D {
> -	&attr_ctx_restore_mid_bb,
> -	&attr_ctx_restore_post_bb,
> -	&attr_engines_allowed,
> -	&attr_gt_types_allowed,
> -	&attr_migrate_ulls_period_ms,
> -	&attr_survivability_mode,
> -	&attr_enable_multi_queue,
> -	&attr_enable_psmi,
> -	&attr_enable_vram_page_offline,
>  	&attr_bad_page_decay_secs,
> -	&attr_force_ocode_load,
> +	&attr_survivability_mode,
>  	NULL,
>  };

[Severity: Medium]
Does relocating these attributes under debug/ and gating them on
CONFIG_DRM_XE_DEBUG break existing userspace scripts and tooling?
Attributes such as engines_allowed, gt_types_allowed, ctx_restore_mid_bb,
ctx_restore_post_bb, and enable_psmi were already exposed at the top level
without requiring CONFIG_DRM_XE_DEBUG.

Gating on CONFIG_DRM_XE_DEBUG (which defaults to n and depends on EXPERT
and !COMPILE_TEST) also couples performance tuning via
migrate_ulls_period_ms (added in cb85dddfeedf ("drm/xe: add migrate ULLS
period configfs attribute")) to extra debug overhead, hides the
enable_vram_page_offline RAS control while bad_page_decay_secs stays
top-level, and drops xe_configfs_debug.c from allmodconfig/allyesconfig
compile-test coverage.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.c b/drivers/gpu/drm/xe/=
xe_configfs_debug.c
> index 45617282cec54..38c056296b64c 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug.c
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug.c
> @@ -3,12 +3,1098 @@
>   * Copyright =C2=A9 2026 Intel Corporation
>   */
> =20
> +#include <linux/bitops.h>
>  #include <linux/configfs.h>
>  #include <linux/module.h>
> +#include <linux/cleanup.h>
> +#include <linux/find.h>
> +#include <linux/pci.h>
> +#include <linux/string.h>
> =20
> +#include "abi/guc_log_abi.h"
> +#include "instructions/xe_mi_commands.h"
> +#include "xe_configfs.h"
>  #include "xe_configfs_debug.h"
>  #include "xe_configfs_types.h"
> +#include "xe_gt_types.h"
> +#include "xe_hw_engine_types.h"
> +#include "xe_pci_types.h"

[Severity: Low]
Is the new include of abi/guc_log_abi.h needed here?  Nothing from that
header is used in xe_configfs_debug.c.

Similarly, xe_configfs_debug.h adds an unused include of linux/bits.h, and
nine of the updated callers (xe_guc.c, xe_guc_ads.c, xe_hw_engine.c,
xe_late_bind_fw.c, xe_lrc.c, xe_migrate.c, xe_psmi.c, xe_ras.c, and
xe_rtp.c) keep an unused include of xe_configfs.h after switching to
xe_configfs_debug.h.

> +
> +/**
> + * DOC: Xe Configfs Debug Attributes
> + *
> + * Overview
> + * =3D=3D=3D=3D=3D=3D=3D=3D

[Severity: Low]
Should Documentation/gpu/xe/xe_configfs.rst be updated to include
drivers/gpu/drm/xe/xe_configfs_debug.c?  Right now it only pulls kernel-doc
from xe_configfs.c, so this new DOC section and the moved debug helper API
documentation are omitted from the generated Sphinx docs.

[ ... ]

> +/**
> + * xe_configfs_debug_release_config - release debug-specific config reso=
urces
> + * @config: xe config device structure
> + *
> + * Frees any memory allocated for debug configfs parameters.
> + */
> +void xe_configfs_debug_release_config(struct xe_config_device *config)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < XE_ENGINE_CLASS_MAX; i++) {
> +		kfree(config->debug.ctx_restore_mid_bb[i].cs);
> +		kfree(config->debug.ctx_restore_post_bb[i].cs);
> +	}
> +}

[Severity: High]
Does this loop cause a double free and invalid kfree() when a configfs
device group with ctx_restore_mid_bb or ctx_restore_post_bb configured is
removed?

wa_bb_store() allocates a single contiguous buffer anchored at wa_bb[0].cs
and points wa_bb[1..XE_ENGINE_CLASS_MAX - 1].cs into that same allocation.
When rmdir tears down the group, i =3D 0 frees the buffer and the remaining
iterations pass already-freed or interior pointers to kfree(), corrupting
slab state or crashing the kernel.

Freeing only index 0, as xe_config_device_release() did before, avoids this
regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002505.9166=
84-9-stuart.summers@intel.com?part=3D2
