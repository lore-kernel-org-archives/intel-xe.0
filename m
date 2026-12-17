Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30E4606A32F
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 16:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJxtOCjB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BA8610EB27;
	Thu, 17 Dec 2026 16:57:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23E8410EB27
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:57:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 64EB261212;
 Thu, 17 Dec 2026 16:57:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A87D1F000DA;
 Thu, 17 Dec 2026 16:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797526632;
 bh=5LYFD2ftoENcgkgovgUOU8yfmueXBhxBmsYmXn4so+0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aJxtOCjBsZfqJMJQcbF3VtCRc2HnGYgLS1QO4T0wrEzbDz8en4QMh7oGryjK1iv2W
 k3nmXCkIyXjXaVET5siP/N8JY5dirp8H3cwDtT5txnx/A1fbA0arChCfLC4SRxNT2Y
 O3Irx3ujplaMGUzTgy0O65uqDo5woq3LVMWym9kbir6Lket9qcovtDWdGTUMSrurg0
 gTYwZt33/Msb2O7VEL+CBlaKsXTnRV3jUIZfYxFOU1VXmt6xwAoHnPKtciEKaeC7/6
 LM0jjgh1CR4sTYU/7augc9gteFjdhuXBLBX4miTQLy6HFdiTI63PiQSfTThLcpwAYY
 fea5A1K5sSpHw==
Message-ID: <sashiko-outbox-275714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] drm/xe/vf: Query and reserve bad LMEM pages at init
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217164428.4126895-5-lukasz.laguna@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-5-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:57:11 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: VF bad LMEM page reservations not refreshed on
  migration
--

commit 07914a40bab0c0c5cc0782a15178cf57cdb748d6
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Query and reserve bad LMEM pages at init

This commit queries the PF for bad LMEM pages via the VF2PF_QUERY_BAD_PAGES
relay action during VF initialization and reserves them in the VRAM manager.

> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 2201038774138..1e7aab166dc45 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c

[ ... ]

> @@ -1348,6 +1349,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_g=
uc *guc)
>  	if (ret)
>  		goto err_out;
> =20
> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
> +
>  	return 0;
> =20
>  err_out:

[Severity: Medium]
As reported by Piotr Pi=C3=B3rkowski on v1 [1], what happens to these bad-p=
age
reservations after VF live migration to a different physical GPU?

vf_guc_min_load_for_hwconfig() runs only during probe, and
vf_reserve_bad_page() passes permanent =3D true to
xe_ttm_vram_handle_addr_fault(), marking those entries as
XE_PAGE_OFFLINE_HARD until driver unload.

During live migration, vf_post_migration_recovery() refreshes state for
the destination GPU without clearing the source GPU's reserved pages or
re-querying VF2PF_QUERY_BAD_PAGES from the destination PF.

As a result, healthy LMEM pages on the destination GPU remain permanently
offlined while actual bad pages on the destination GPU can be allocated.

[1] https://lore.kernel.org/r/20261214130442.vcvzf4pu4utarfd4@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217164428.4126=
895-1-lukasz.laguna@intel.com?part=3D4
