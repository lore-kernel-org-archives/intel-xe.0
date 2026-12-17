Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FE5606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JIr8bUsF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0F96113001;
	Thu, 17 Dec 2026 12:54:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50D4C113001
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 12:54:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797512060; x=1829048060;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=xylYll/kp03VhmpXGoOUiFaRumdkw7o+Htl0wvohJ3g=;
 b=JIr8bUsFcnVyYFGDD5fYYlZFe5vwbgK0FltlnzEW3EVE1kymZ8qjrDSg
 QETMzFvmskhDc/XNFO7CCTvbtq5XS49g3wM2wmjuyNs4Aqi9SfJg5Cv7i
 69x7cIXvqP1KdnBTnn2GW/9ZZsgbVTNeE7/lw+6PjklMIioynGX1MyWzT
 BfdAO2Z71MEmiRHSdVkv2RiYtV1ogBX0jK7L0HmM7iwJv7HMgvVzwTluk
 XD+UStHpxAcZeCM8AmvTGYzikvaRxIgbTQkLEaeEN83Sblvie94f5ZbsA
 4vWcl2eBZiuMmR7TANaBBoSuXLG3IsD3MLJ4TS0vvxLfpUA6Olscsq6EO w==;
X-CSE-ConnectionGUID: my9oCc/hQB6kl6EDXvAYMQ==
X-CSE-MsgGUID: 49aDhI67RYW5OkFuULvs6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6504030"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6504030"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:54:20 -0800
X-CSE-ConnectionGUID: EdkpAgicTKe1O/1MNg7hkg==
X-CSE-MsgGUID: ea3K4445To6PkWCxZkvHLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17906262"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.162])
 ([10.245.245.162])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:54:19 -0800
Message-ID: <2eecdbe0a945401e3d9051bcfc3c4bb13411d685.camel@linux.intel.com>
Subject: Re: [PATCH 1/6] drm/xe/bo: check placement before early return in
 xe_bo_migrate()
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Matthew Auld <matthew.auld@intel.com>, intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
Date: Thu, 17 Dec 2026 13:54:16 +0100
In-Reply-To: <20261216-drm-tip-v1-1-0c580467a11d@intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-1-0c580467a11d@intel.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 21:44 +0000, Matthew Auld wrote:
> xe_bo_migrate() returns 0 early when bo->ttm.resource->mem_type
> already
> matches mem_type before calling xe_bo_can_migrate(). When a VRAM-only
> user BO is evicted to XE_PL_TT under VRAM pressure, a subsequent
> DRM_XE_VM_BIND_OP_PREFETCH to XE_PL_TT succeeds instead of returning
> -EINVAL and binds live GPU PTEs to the evicted system memory pages.
> On
> an LR / fault-mode VM, where exec does not re-validate BOs, the GPU
> can
> then access the VRAM-only BO directly in system memory without
> restoring
> it to VRAM (or restoring backed-up FlatCCS metadata on platforms
> where
> xe_bo_needs_ccs_pages() is true).
>=20
> Validate that mem_type is an allowed placement before the early
> return,
> while preserving the early 0 return for already-resident
> ttm_bo_type_sg
> BOs (whose xe_bo_can_migrate() returns false) and keeping the
> mem_type
> check ahead of xe_bo_is_pinned().
>=20
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel
> GPUs")
> Cc: <stable@vger.kernel.org> # v6.12+
> Cc: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>

Reviewed-by: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>


> ---
> =C2=A0drivers/gpu/drm/xe/xe_bo.c | 5 ++++-
> =C2=A01 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe..82a32259a731 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -4120,13 +4120,16 @@ int xe_bo_migrate(struct xe_bo *bo, u32
> mem_type, struct ttm_operation_ctx *tctx
> =C2=A0	xe_bo_assert_held(bo);
> =C2=A0	tctx =3D tctx ? tctx : &ctx;
> =C2=A0
> +	if (bo->ttm.type !=3D ttm_bo_type_sg && !xe_bo_can_migrate(bo,
> mem_type))
> +		return -EINVAL;
> +
> =C2=A0	if (bo->ttm.resource->mem_type =3D=3D mem_type)
> =C2=A0		return 0;
> =C2=A0
> =C2=A0	if (xe_bo_is_pinned(bo))
> =C2=A0		return -EBUSY;
> =C2=A0
> -	if (!xe_bo_can_migrate(bo, mem_type))
> +	if (bo->ttm.type =3D=3D ttm_bo_type_sg)
> =C2=A0		return -EINVAL;
> =C2=A0
> =C2=A0	xe_place_from_ttm_type(mem_type, &requested);
