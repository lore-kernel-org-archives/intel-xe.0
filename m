Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4A1606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1uiEi7q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5522410E1D7;
	Fri, 11 Dec 2026 10:46:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA82210E1D7
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:46:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2563B6131B;
 Fri, 11 Dec 2026 10:46:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE93F1F00A06;
 Fri, 11 Dec 2026 10:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796985989;
 bh=DRk2bQmHMDY6I/LH6TSaO3K2LEd81kUo+/WM2ZvbtEA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=G1uiEi7qHTK4MxFiJQdWL01j3HXZCAvVzhKm+fZiolMod0tjSIFFzml+JS4R0by9c
 Le3yDQbMYmLK52yWmyqftCjfuC0SXBPzPJcofnmhsG+/lOBByFipPz0dXMPxlTPxmT
 UnpLmcR1GcXqB2Rq8o9+iVOvflsdNJ/8TPkgp0qCG1TvFFjYJQSS5zGgV6sgk0SVfU
 9cW0EIir8aMcx6BVn+Hi/f+noa8FwhHNYjttk+GD1svTOAf9JRA7h3vDxvbI0EtPjW
 HeViT9CR+QTBCFzkc4o58qYepSiTOnv/++PrrbX9CWxmso96WCp40g0MSITzK+pmMk
 eNDqfNfSriujg==
Message-ID: <sashiko-outbox-263148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] drm/xe/vf: Make VF/PF ABI version check public
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211101318.3556727-3-lukasz.laguna@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-3-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:46:29 +0000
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
- [Low] drm/xe: expose VF/PF ABI version check at device level instead
  of GT level
--

commit 389891eebb354287249806c4391ddb41eedb7714
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Make VF/PF ABI version check public

This commit renames vf_is_negotiated() to xe_gt_sriov_vf_is_negotiated() and
exports it in xe_gt_sriov_vf.h so callers outside xe_gt_sriov_vf.c can check
the negotiated VF/PF ABI version.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_=
gt_sriov_vf.c
> index f28af714e7849..8e929e459d887 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -1013,7 +1013,17 @@ void xe_gt_sriov_vf_migrated_event_handler(struct =
xe_gt *gt)
>  	vf_start_migration_recovery(gt);
>  }
> =20
> -static bool vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
> +/**
> + * xe_gt_sriov_vf_is_negotiated() - Check if the VF/PF ABI version is su=
pported.
> + * @gt: the &xe_gt
> + * @major: the major version of the VF/PF ABI
> + * @minor: the minor version of the VF/PF ABI
> + *
> + * This function is for VF use only.
> + *
> + * Return: true if the negotiated VF/PF ABI version supports @major.@min=
or.
> + */
> +bool xe_gt_sriov_vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
>  {
>  	struct xe_device *xe =3D gt_to_xe(gt);

[Severity: Low]
Should this be exposed as a device-level helper in xe_sriov_vf.h taking
struct xe_device * instead of a per-GT helper in xe_gt_sriov_vf.h?

Commit b533b8e5a1f9 ("drm/xe/vf: Store negotiated VF/PF ABI version at devi=
ce
level") moved pf_version to xe->sriov.vf.pf_version, and
xe_gt_sriov_vf_is_negotiated() reads no per-GT state beyond converting gt w=
ith
gt_to_xe(gt).

Keeping this in xe_gt_sriov_vf.h blurs the line with the per-GT GuC ABI
version (gt->sriov.vf.guc_version) and diverges from
xe_sriov_pf_service_is_negotiated() and other device-level VF helpers in
xe_sriov_vf.h, forcing non-GT callers to pass an arbitrary struct xe_gt *.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101318.3556=
727-1-lukasz.laguna@intel.com?part=3D2
