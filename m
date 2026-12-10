Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4AC606A68B
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHIVsVHy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83D5D10F4C9;
	Thu, 10 Dec 2026 10:44:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47F5F112857
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:44:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8754E61B5A;
 Thu, 10 Dec 2026 10:44:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6521F0092B;
 Thu, 10 Dec 2026 10:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796899443;
 bh=hdYijACYjiUXgcCUe/ujUfheRJSTDA0SGOIOU794A+g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YHIVsVHy8gVl81+M1EYJVXEpvubpyn6rcS6v3xhxm0Dp9zPNQ2cf1m6yeetpEk2OQ
 weAku4KM+dpjB2dkT453EofgHSv1+fFN/rnSjZ9E52fGqwTf9wVp6zax+5OFPpVNob
 VwtaJ+krUmb4C+oruBwGDcgDNTknOZhSHFuq9ak48KZFO/7HE5wiJC7gUtd6sjaX0R
 RXZjyGUCFt6e1QF7YiRxl9IVN0fJ+P5haUc4nzaLPzBlYGgWBSNPxNOkiIJ4rlvlxI
 GguK43Ea+5jPC+f8txnZs3jtOLUTtkMTXX43hJVI7+WCcjs+Gy+/4U7f1EPgJpJCQ4
 iJ/8oHig9IWNw==
Message-ID: <sashiko-outbox-260837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] drm/xe/pagefault: Use xe_log_err_atomic() for
 queue full errors
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210100520.2552419-11-mallesh.koujalagi@intel.com>
References: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
 <20261210100520.2552419-11-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:44:02 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: xe_wedge_declare() calls sleeping xe_log_err_fatal() in
  hard IRQ
- [Medium] drm/xe: bisection window sleeps in xe_pagefault_queue_add()
  after 6c658af4fedc
--

commit 532d911a80909df76aacf93f627c86995fb19cc0
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/pagefault: Use xe_log_err_atomic() for queue full errors

This commit switches the queue-full error log in xe_pagefault_queue_add()
from xe_log_err() to xe_log_err_atomic() because the function runs with
pf_queue->lock held.

> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pa=
gefault.c
> index fdc20ddfac27f..ecb6bb0a12127 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -376,7 +376,7 @@ xe_pagefault_queue_add(struct xe_pagefault_queue *pf_=
queue,
>  	do {
>  		/* Not possible, warn on and drop page fault */
>  		if (WARN_ON_ONCE(xe_pagefault_queue_full(pf_queue))) {
> -			xe_log_err(xe, PAGEFAULT, -ENOSPC, "Queue full!\n");
> +			xe_log_err_atomic(xe, PAGEFAULT, -ENOSPC, "Queue full!\n");
>  			return NULL;
>  		}

[Severity: Medium]
Does the patch order in this series leave a bisection window where
xe_pagefault_queue_add() sleeps under pf_queue->lock?

Commit "drm/xe/cper: Add gfp argument to xe_cper_emit()" switches
log_emit_cper() from GFP_NOWAIT to GFP_KERNEL before this patch converts
xe_pagefault_queue_add() and before commit "drm/xe/guc_ct: Use atomic
logging under ct->fast_lock" converts xe_guc_ct.c.

Because commit "drm/xe/log: Add xe_log_* logging helpers for atomic
context" already adds xe_log_err_atomic(), ordering the atomic-caller
conversions ahead of the GFP_KERNEL switch keeps every commit
bisect-safe.

[Severity: High]
Does xe_wedge_declare() in drivers/gpu/drm/xe/xe_wedge.c also need to be
converted to xe_log_err_fatal_atomic()?

xe_wedge_declare() is documented as safe for atomic callers and is
invoked from hard IRQ context via dg1_irq_handler() ->
xe_mert_irq_handler() -> mert_handle_cat_error() -> xe_wedge_declare().

After commit "drm/xe/cper: Add gfp argument to xe_cper_emit()",
xe_log_err_fatal() reaches cper_emit_sw_err() and allocates with
GFP_KERNEL in hard IRQ context on devices with has_driver_cper and
has_mert enabled, causing a sleeping-in-atomic bug.

This caller is not updated by commit "drm/xe/guc_ct: Use atomic logging
under ct->fast_lock" either.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100520.2552=
419-7-mallesh.koujalagi@intel.com?part=3D4
