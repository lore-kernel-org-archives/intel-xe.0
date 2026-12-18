Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D47606A6B5
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 10:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lv5QegPR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A50A10E2F6;
	Fri, 18 Dec 2026 10:20:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C07110E2F6
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 10:20:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD8206249A;
 Fri, 18 Dec 2026 10:20:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639EC1F000D9;
 Fri, 18 Dec 2026 10:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589235;
 bh=gh6rIrm1dfVuK5zWlprk+eF23tRxba/uD28Pale9/rQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Lv5QegPRi8WS16k6Pr9Rr05FBy3dLBEJ9WOExWgIDMmxcqHqn7XFzrMgcF1OQK74+
 OzS4gHzKkWsuOeb2J9M/6vtC3Nk0V1zk2cxUbil1hTxB0Z17mhYr0e5e6Ip2dMLysc
 Cfs4ed8ydcD+Vztcx+7DHieStriVY+AFeEe5WYVFCcsSRM85t2r0qR5jAJrgTv5D7J
 Amnhj9x5uN2kB1SGNCM91Ne65MQ4Agh7CqpO9aMoltSJqxBU0OU4zthF9RdegYTdTL
 S1bMyvhiPz5Q+9i9Hpw7b2hTSjMqHehdTOihOZ7jllwELW4wnnXe3mWDmmCtLy3+DF
 OLCt3J7X9aXFg==
Message-ID: <sashiko-outbox-277287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe/svm: Record pagefault error on get_pages
 failure
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218101551.1564094-4-himal.prasad.ghimiray@intel.com>
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
 <20261218101551.1564094-4-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:20:34 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: enum xe_pagefault_error insertion shifts
  xe_pagefault_fail codes
--

commit 640ab47a3bce17fad52a3223ba009242e2d12694
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe/svm: Record pagefault error on get_pages failure

This commit adds XE_PAGEFAULT_ERROR_SVM_GET_PAGES to enum
xe_pagefault_error and records it when xe_svm_range_get_pages() fails
in __xe_svm_handle_pagefault().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe=
/xe_pagefault_types.h
> index 56defc05922e6..dae85afa0a051 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault_types.h
> +++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
> @@ -94,6 +94,11 @@ enum xe_pagefault_error {
>  	 * an SVM range covering the faulted address
>  	 */
>  	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
> +	/**
> +	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
> +	 * SVM range
> +	 */
> +	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
>  	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into =
page tables */
>  	XE_PAGEFAULT_ERROR_SVM_REBIND,
>  	/**

[Severity: Low]
Should XE_PAGEFAULT_ERROR_SVM_GET_PAGES be appended at the end of enum
xe_pagefault_error instead of inserted in the middle?

Inserting it before XE_PAGEFAULT_ERROR_SVM_REBIND shifts the numeric
values of XE_PAGEFAULT_ERROR_SVM_REBIND through
XE_PAGEFAULT_ERROR_SVM_SERVICE_FAILED by one.

xe_pagefault_service() passes xe_pagefault_get_error(pf) directly to
trace_xe_pagefault_fail(), which emits it as raw reason=3D%u without
symbolic translation, so trace parsers or filters matching those
numeric reason codes will misinterpret them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101551.1564=
094-3-himal.prasad.ghimiray@intel.com?part=3D2
