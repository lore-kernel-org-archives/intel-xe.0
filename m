Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3A0606A333
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGr9emLc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5A2510E03F;
	Wed, 23 Dec 2026 03:40:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B879B10E03F
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 03:40:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78F6E61CD9;
 Wed, 23 Dec 2026 03:40:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2801F00AEB;
 Wed, 23 Dec 2026 03:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797997234;
 bh=Ss778wtjCliAwSHSvUOkJzvzGsX2og9+NwIN5tp5eic=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GGr9emLccqEwGY62hH7+RbBtW7/+JyFk+gzW7OCh3AkVf40lMgQqwMCfeaYAwJPtd
 r+bmyFHi1EhTECLwUzH0HaKAUi2V3CKzB4Cyvl6zyXRjFKl612SjVRNsXxn5MfGcTz
 I4d2w5k9eStbHDXW6I+vVf38UUvp935XEkxMKaESFlfbfSWRgSCEQZxLQzqQamudz4
 RoXrjNc0Z4NGr5xTXa3BQCoLeOav89dMKkDR2Mp7kn/NGBCgBQ+kOFXgbP+RPVY0fJ
 lrnHPGwEpvC+/GS4eJMXkK9JuqXWMlJvAsgO5WUy+cVBtiLhbNLp1Hd73HaetZP7zu
 sqCAcxVLmRAew==
Message-ID: <sashiko-outbox-285394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/svm: Avoid drm_pagemap_put() on
 xe_pagemap_create() failure
To: "Varun Gupta" <varun.gupta@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223032437.2992500-2-varun.gupta@intel.com>
References: <20261223032437.2992500-2-varun.gupta@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:40:33 +0000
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
- [Medium] drm/xe: use-after-free of vr in xe_peer_to_dev() during
  device teardown
--

commit d685a3d2cf42fbbbae617c26b77161b9d61912cf
Author: Varun Gupta <varun.gupta@intel.com>

drm/xe/svm: Avoid drm_pagemap_put() on xe_pagemap_create() failure

This commit moves drm_pagemap_init() after devm_memremap_pages() in
xe_pagemap_create() so failure paths can unwind directly without calling
drm_pagemap_put().  It also updates xe_peer_to_dev() to obtain the
struct device through xpagemap->vr->xe instead of dpagemap.drm.

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index 0a2e2f847f16b..bebf461215cb5 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -881,7 +881,7 @@ static void xe_svm_put_pagemaps(struct xe_vm *vm)
>  static struct device *xe_peer_to_dev(struct drm_pagemap_peer *peer)
>  {
>  	if (peer->private =3D=3D XE_PEER_PAGEMAP)
> -		return container_of(peer, struct xe_pagemap, peer)->dpagemap.drm->dev;
> +		return container_of(peer, struct xe_pagemap, peer)->vr->xe->drm.dev;
> =20
>  	return container_of(peer, struct xe_vm, svm.peer)->xe->drm.dev;
>  }

[Severity: Medium]
Can this dereference a freed struct xe_vram_region during device teardown?

xe_device_init_early() registers xe_device_destroy(), which drains
xe->destroy_wq, before xe_vram_region_alloc() allocates vr with
drmm_kzalloc().  Because drm_managed_release() runs in reverse order, vr
is freed before xe->destroy_wq is drained.

When a device is unplugged, drm_pagemap_release() queues
xpagemap->destroy_work on xe->destroy_wq and concurrently queues
drm_pagemap_dev_unhold_work() on system_dfl_wq.  Until destroy_work calls
drm_pagemap_release_owner(), another GPU or VM can traverse xpagemap->peer:

CPU0 (system_dfl_wq)              CPU1 (other Xe GPU / VM)
drm_pagemap_dev_unhold_work()
  drm_dev_put()
    drm_managed_release()
      free_dr(vr)
                                  drm_pagemap_acquire_owner()
                                    xe_has_interconnect()
                                      xe_peer_to_dev()
                                        xpagemap->vr->xe
                                          <-- use-after-free
      xe_device_destroy()
        destroy_workqueue(xe->destroy_wq)

Previously dpagemap.drm->dev remained valid until after
xe_device_destroy() drained xe->destroy_wq.  Dereferencing the freed vr
can cause a kernel oops.  Storing struct xe_device * directly in
struct xe_pagemap would avoid dereferencing vr here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032437.2992=
500-2-varun.gupta@intel.com?part=3D1
