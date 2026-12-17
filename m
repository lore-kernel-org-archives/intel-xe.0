Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA47606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 13:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJW9D+gC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E55B311306E;
	Thu, 17 Dec 2026 13:19:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6812C11305C
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 13:19:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 50CE143BF0;
 Thu, 17 Dec 2026 13:19:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1A51F00936;
 Thu, 17 Dec 2026 13:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513543;
 bh=gRMO7OghQ8QlQ1in3+Yazydtt0wquv8/Ue8EGuSdSWA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GJW9D+gCMmUDZNDq1qkLZQvAO/mtrUMjMHIHyIuXx83eR2tMgSd6BChJSbhbvYUDi
 UEq0DAgT3aU7RD0J1igfTogBnLWK9bZMjZ3AXUSz/OSGeL4BxXwdIe9wLTGWKFFc3p
 j8AbVRRh8lruCSTpVO2k8aJe6UsZfgYNt7D+PBGx11XG/KEJRRLTYRHftb/9S3Nekm
 3sjr6ksKSLMfF7Ndh4FshPhhtThYdtbxgOuE97l2YcgI4h0frMMZDwA3HtrYd21SBm
 1CYBth0kEdqELhHemjG/ciLEuwmQjEBXqM9ADU10ZkcImc4ALNxRm+OAMe+ZZrw/mD
 I2oNi9TkxYCIA==
Message-ID: <sashiko-outbox-275325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/svm: Limit get_pages retries in the SVM page
 fault handler
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217131208.1397925-2-himal.prasad.ghimiray@intel.com>
References: <20261217131208.1397925-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:19:02 +0000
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
- [Medium] drm/xe: xe_log_err() newly reachable on non-atomic and
  prefetch SVM faults
--

commit f0d5b10293d4022e2900075b5e673d20d8e84987
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe/svm: Limit get_pages retries in the SVM page fault handler

This commit caps xe_svm_range_get_pages() retries in
__xe_svm_handle_pagefault() to three attempts so permanent errors on
non-atomic faults do not loop indefinitely.

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57b..0a2e2f847f16b 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c

[ ... ]

> @@ -1384,7 +1385,9 @@ static int __xe_svm_handle_pagefault(struct xe_vm *=
vm, struct xe_vma *vma,
>  	/* Corner where CPU mappings have changed */
>  	if (err =3D=3D -EOPNOTSUPP || err =3D=3D -EFAULT || err =3D=3D -EPERM) {
>  		ctx.timeslice_ms <<=3D 1;	/* Double timeslice if we have to retry */
> -		if (migrate_try_count > 0 || !ctx.devmem_only) {
> +		/* Bound retries: some failures, e.g. SIGBUS on a truncated file, are =
permanent */
> +		if (--get_pages_try_count > 0 &&
> +		    (migrate_try_count > 0 || !ctx.devmem_only)) {
>  			drm_dbg(&vm->xe->drm,
>  				"Get pages failed, falling back to retrying, asid=3D%u, gpusvm=3D%p,=
 errno=3D%pe\n",
>  				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));

[Severity: Medium]
Should the else branch still call xe_log_err() now that it is reachable
for non-atomic and prefetch faults?

Previously, !ctx.devmem_only kept non-atomic faults out of that branch.
Now permanent failures like a truncated memfd hit xe_log_err(), emitting
un-ratelimited pci_err() logs and recoverable CPER records when
has_driver_cper is set.

This conflicts with xe_pagefault_queue_work(), which logs failed
non-prefetch faults with xe_log_err_info() and failed
XE_PAGEFAULT_ACCESS_PREFETCH faults with xe_gt_dbg().

Because failed prefetch faults do not terminate the context, an
unprivileged workload prefetching across a truncated memfd can flood
dmesg with error messages and emit spurious CPER records.

Downgrading this message to drm_dbg() would leave the fault severity
policy to xe_pagefault_queue_work().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217131208.1397=
925-2-himal.prasad.ghimiray@intel.com?part=3D1
