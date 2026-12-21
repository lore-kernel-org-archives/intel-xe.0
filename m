Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E01606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 16:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUUGqoYd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C94D10F76A;
	Mon, 21 Dec 2026 16:02:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0D5D10EDF7
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 16:02:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B0CF24349B;
 Mon, 21 Dec 2026 16:02:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829EC1F000D9;
 Mon, 21 Dec 2026 16:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797868946;
 bh=rYH9y8+/q5Xf39A5W8z+nMHxJcXb6nwqc0c9Um9OAEI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RUUGqoYdK+8zvXeUtHB2b/y2FwMvYyoDWQZdN2NFltrzWdhIbZba4T1XGI0FWfkCf
 cEwsfwS7Phb4XtkCup0XnuiPPrZRMb+OPea4jpcSuVBCtHbnm7SWl/bOxNtADoZLvY
 HKJqA89ea6zyBP6wtKzfpHTmm1wcg2j3wiYPkar2z6WrVqXflcXHv7/g6WmE9I8G1F
 etBZH2oSGFqfrF5Nrwc8188d+yOVSCtGHkLgT1FhgybD7mBZVZYfdVzIH4w4QuI8wI
 BWSCy1cJkeoHq0jl4+VYkmr/SCj8fr49ClUFqqdgzvUQPbC8fYN5Z8p5UZsxqdU3/w
 c/K747ogxZjJw==
Message-ID: <sashiko-outbox-281906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] drm/xe/pagefault: drop vm->lock across -EAGAIN retries
To: "Matthew Auld" <matthew.auld@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-1-643450ccc271@intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-1-643450ccc271@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 16:02:26 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: unbounded -EAGAIN retry in xe_pagefault_service()
  bypasses repin timeout
--

commit e5e3db898c2af8e0cc8f494de2bfa9e545522f71
Author: Matthew Auld <matthew.auld@intel.com>

drm/xe/pagefault: drop vm->lock across -EAGAIN retries

This commit moves the -EAGAIN retry loop out of xe_pagefault_handle_vma()
into xe_pagefault_service() so vma->fault_lock and vm->lock are dropped
across retries, re-checking VM closure and re-looking up the VMA on each
attempt.

> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pa=
gefault.c
> index fdc20ddfac27f..038d09557041d 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c

[ ... ]

> @@ -300,6 +297,10 @@ static int xe_pagefault_service(struct xe_pagefault =
*pf)
> =20
>  	xe_migrate_ulls_enter(gt_to_tile(gt)->migrate);
> =20
> +retry:
> +	vma =3D NULL;
> +	xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
> +
>  	down_read(&vm->lock);
> =20
>  	if (xe_vm_is_closed(vm)) {
> @@ -328,9 +329,16 @@ static int xe_pagefault_service(struct xe_pagefault =
*pf)
>  		err =3D xe_svm_handle_pagefault(vm, vma, pf, gt,
>  					      xe_pagefault_addr(pf), atomic);
>  	else
> -		err =3D xe_pagefault_handle_vma(gt, vma, pf, atomic);
> +		err =3D xe_pagefault_handle_vma(gt, vma, pf, atomic, retry);
> =20
>  unlock_vm:
> +	if (err =3D=3D -EAGAIN) {
> +		up_read(&vm->lock);
> +		retry =3D true;
> +		cond_resched();
> +		goto retry;
> +	}
> +
>  	if (err)
>  		trace_xe_pagefault_fail(xe, vm, vma, asid,
>  					xe_pagefault_addr(pf),

[Severity: High]
Can this retry loop run indefinitely and bypass userptr_repin_timeout_ms?

The repin timeout state lives per-VMA in uvma->userptr.repin inside
xe_vma_userptr_pin_pages().  Because vm->lock is now dropped across
retries, userspace can replace the userptr VMA via DRM_IOCTL_XE_VM_BIND
and invalidate its CPU range, resetting the timeout on each new VMA.

Similarly, if xe_vma_userptr_pin_pages() succeeds and clears
uvma->userptr.repin, a subsequent -EAGAIN from xe_vma_rebind() loops
without any overall timeout.

By triggering concurrent faults at distinct addresses, an unprivileged
user can pin all xe->usm.pagefault_wq workers indefinitely, starving
fault servicing for other users and blocking FLR in
xe_migrate_flr_prepare() and teardown in xe_pagefault_fini().

Tracking a stack-local struct xe_userptr_repin across retries in
xe_pagefault_service(), as xe_vm_bind_ioctl() does, would keep the
retry loop bounded by userptr_repin_timeout_ms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-numa-userp=
tr-fault-mode-v1-0-643450ccc271@intel.com?part=3D1
