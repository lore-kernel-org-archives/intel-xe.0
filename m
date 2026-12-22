Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF704606A334
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 05:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjoOvNzy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2DEC10E2D0;
	Tue, 22 Dec 2026 05:07:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5797D10E2D0
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 05:07:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8CDC060171;
 Tue, 22 Dec 2026 05:07:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3115F1F000D9;
 Tue, 22 Dec 2026 05:07:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797916035;
 bh=CT8QEGHFLD/KV3kbGeufVcyF/iwkY0n4gUPerYj3z9Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OjoOvNzyEXO2y6NbRX9ltNNKRkPdNFGA+YDPWfjeB5oSwOipOvNNdDUGTYOiZgIpa
 Pj+QEl5lo742OhV2gQfbfs2q2Yo3CUeV6EzH5X7fiFjrf5ZDxDxaCSsB2D+HOK5iGN
 +LL66zKtV7LJzNMSuz8zbb/XBHJo/7HaKdZKC+nYuSPXwa2/5Mdf3wm46hWrL7KumV
 AjucOJNh2RYS6dBx+rLEgLSVbmBk5COEVsI/f+fYDBX4+lRBjVQvMDsXJOdWv6htUl
 /vgwtYyT4MRF8/S4v0NDvwkPteOi6bW0k7KWVRARilWGneeRFCrY50UwNKZL5Ro5q4
 Ktm0n+xLmDOyg==
Message-ID: <sashiko-outbox-283785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/xe/svm: Use drm_dbg for get_pages retry
 exhaustion
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222050306.1674758-3-himal.prasad.ghimiray@intel.com>
References: <20261222050306.1674758-3-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:07:14 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/svm: commit message contradicts unbounded get_pages
  retry condition
- [Low] drm/xe/svm: missing Fixes trailer for commit 36ba01e43061
--

commit fa6df5af117b3c9f79280c8bc3a206cede978831
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

> drm/xe/svm: Use drm_dbg for get_pages retry exhaustion
>
> With bounded get_pages retries, non-atomic and prefetch faults can now
> reach the retry-exhaustion path. Logging there with xe_log_err() lets
> user-triggerable permanent failures (e.g. truncated memfd) flood dmesg
> and emit CPER records. Use drm_dbg() and leave severity policy to
> xe_pagefault_queue_work().

[Severity: Medium]
Is a prerequisite commit that bounds get_pages retries missing from this
series?

In __xe_svm_handle_pagefault(), the retry check is still
if (migrate_try_count > 0 || !ctx.devmem_only).  Since
xe_vma_need_vram_for_atomic() returns false for non-atomic faults,
ctx.devmem_only is false for non-atomic and prefetch faults, so they
take goto retry and never reach the modified else branch.

Even for atomic faults with ctx.devmem_only set, a truncated memfd is
file-backed, so drm_gpusvm_range_find_or_insert() leaves migrate_devmem
false and __xe_svm_handle_pagefault() exits with -EACCES before calling
xe_svm_range_get_pages().

>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>

[Severity: Low]
This fixes user-triggerable error logging and CPER emission on the
retry-exhaustion path.  Should this include:

  Fixes: 36ba01e43061 ("drm/xe/svm: Report terminal page-fault failures usi=
ng SIGID")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222050306.1674=
758-3-himal.prasad.ghimiray@intel.com?part=3D1
