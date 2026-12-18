Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4741060A263E
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 10:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxl9BOkN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A033113571;
	Fri, 18 Dec 2026 10:23:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54E1A113571
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 10:23:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 95444611E1;
 Fri, 18 Dec 2026 10:23:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE031F008B0;
 Fri, 18 Dec 2026 10:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589384;
 bh=zYm8q8S0H2YevNI3/X2eCTNz5g94fhb8XzrZMgwPe/I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Xxl9BOkNcjdTneCn0plON4UPzaOEuJ/JNcFDeYfKnHT1yBUr/EN6ZJwtDYyRoAuJ6
 e/tnBBCvO9O57w5FLRd4zOKr+5S9wWOr+1PeYIeJxy8PL6MBHJOp1Jni3YGlGnqa5a
 XY4nL0JtNGC2KfCI15bNvbOH05GMXVHGc/1akBFwdX5JIsyEUKfAAzqQFM6bE5e6GQ
 lfbVhP6Qzd3gAYdwIIJuIVNcXTDmsB+I4t/+vAa0XV9+esgOVIy17oNaEp96d5v5xn
 wNOqXUJmZ5giV7lABXGOaC7gcCAGR+CL9r0hYlDvUFBRcDszrFQXP2au9DLk2DrGAp
 qUxtyy1UgiP9g==
Message-ID: <sashiko-outbox-277294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/xe/svm: Use drm_dbg for get_pages retry exhaustion
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:23:03 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: commit message claims bounded get_pages retries not
  present in code
- [Low] drm/xe: missing Fixes trailer for commit 36ba01e43061 in commit
  message
--

commit ffde7bc704c9ed5f9515f66425a31d968800c597
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

> drm/xe/svm: Use drm_dbg for get_pages retry exhaustion
>
> With bounded get_pages retries, non-atomic and prefetch faults can now
> reach the retry-exhaustion path. Logging there with xe_log_err() lets
> user-triggerable permanent failures (e.g. truncated memfd) flood dmesg
> and emit CPER records. Use drm_dbg() and leave severity policy to
> xe_pagefault_queue_work().

[Severity: Medium]
Are get_pages retries actually bounded for non-atomic and prefetch
faults?

In __xe_svm_handle_pagefault(), ctx.devmem_only is always false for
non-atomic faults and non-discrete GPUs because
xe_vma_need_vram_for_atomic() returns false for them, so the retry
check stays true and keeps looping to retry:

drivers/gpu/drm/xe/xe_svm.c:__xe_svm_handle_pagefault() {
    ...
	if (err =3D=3D -EOPNOTSUPP || err =3D=3D -EFAULT || err =3D=3D -EPERM) {
		ctx.timeslice_ms <<=3D 1;	/* Double timeslice if we have to retry */
		if (migrate_try_count > 0 || !ctx.devmem_only) {
    ...
}

Because of !ctx.devmem_only, non-atomic and prefetch faults never reach
the modified else branch.  Is a prerequisite patch bounding get_pages
retries missing from this series?

>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

[Severity: Low]
This looks like a bug fix for user-triggerable error logging on retry
exhaustion.  Should this include:

  Fixes: 36ba01e43061 ("drm/xe/svm: Report terminal page-fault failures usi=
ng SIGID")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101551.1564=
094-3-himal.prasad.ghimiray@intel.com?part=3D1
