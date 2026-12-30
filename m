Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8366F606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 23:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxOpIrVt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EFBB10E021;
	Wed, 30 Dec 2026 23:36:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8F2D10E021
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 23:36:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BDD8E601BF;
 Wed, 30 Dec 2026 23:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61AD61F000DA;
 Wed, 30 Dec 2026 23:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798673768;
 bh=rY44Vo2vHSIH315PATfiJWhsGFuRKcltqAeRbH9nzt4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TxOpIrVtBtHZai2ungHGhHvf66UMUJOu+NMi6TFZkV6DVnuP+baXiSWEvbCw0Uzhi
 pbH+wiLpVSukgwEOqpKeCf+mthjAVE/Uq0QpCVwz41CMZ5xrLuyxs5cmudTDqAtAKE
 ZIUyaRwkVmkxBy8nHqxZj/aasSXq0xyFzhNUOiPHq5wL87TBVscOoCgP+k77BSaR0p
 r2gobBAQDDx/XmoK4svRbpSDpPY4jpiVMLRInfIcSDzafC6W77hp3qzqw0S+vvkh9m
 Wc//XaOQFjsXHNqUUimxi2QjJQiRk1dabkOBPEkKrZ9Ep08A1+i2evbO5PAyooRJYx
 g+KdVJJxDYotQ==
Message-ID: <sashiko-outbox-293412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/guc: Complete pending TLB invalidations when
 stopping CT
To: "Zongyao Bai" <zongyao.bai@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261230232123.784125-1-zongyao.bai@intel.com>
References: <20261230232123.784125-1-zongyao.bai@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:36:07 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: xe_guc_ct_stop() resets TLB fences before stopping
  submission or GuC
- [Low] drm/xe: Fixes trailer points to c20678d43df7 instead of
  introducing commit
--

commit cef768e2c9716f1658c27f256438254c37cb71fa
Author: Zongyao Bai <zongyao.bai@intel.com>

> drm/xe/guc: Complete pending TLB invalidations when stopping CT
>
> Commit c20678d43df7 ("drm/xe/guc: Reset TLB invalidation state in submit
> fini") resets the TLB invalidation state after stopping CT in
> guc_submit_fini(), but the suspend path, xe_uc_suspend() -> xe_uc_stop(),
> still stops CT without doing so. Done messages for invalidations still in
> flight are then lost, and the fences only complete when the TDR fires,
> which reports a timeout and captures a devcoredump of a healthy device.
>
> Call xe_tlb_inval_reset() from xe_guc_ct_stop() so every CT stop
> completes pending invalidations, and drop the now redundant calls in
> its callers.
>
> Fixes: c20678d43df7 ("drm/xe/guc: Reset TLB invalidation state in submit =
fini")
> Cc: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>
> Cc: Fei Yang <fei.yang@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?

Commit c20678d43df7 ("drm/xe/guc: Reset TLB invalidation state in submit
fini") only touched guc_submit_fini() and did not introduce the suspend-path
bug.  xe_uc_suspend() has stopped GuC without resetting TLB invalidations
since dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs").

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_c=
t.c
> index 121955ac4abf9..120f333d62e03 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c

[ ... ]

> @@ -839,6 +842,7 @@ void xe_guc_ct_stop(struct xe_guc_ct *ct)
> =20
>  	guc_ct_change_state(ct, XE_GUC_CT_STATE_STOPPED);
>  	stop_g2h_handler(ct);
> +	xe_tlb_inval_reset(&ct_to_gt(ct)->tlb_inval);
>  }

[Severity: High]
Can calling xe_tlb_inval_reset() in xe_guc_ct_stop() signal pending TLB
invalidation fences while the GPU or submission is still active?

xe_guc_ct_stop() only marks CT stopped and cancels ct->g2h_worker; it does
not stop submission or reset GuC or GT hardware.  In xe_uc_suspend() ->
xe_uc_stop(), pending fences now signal before xe_guc_submit_stop() and
xe_guc_softreset() (which can also fail and abort suspend).

Waiters such as xe_svm_invalidate() can then return physical pages to Linux
MM while the GPU still holds stale TLB entries, causing GPU DMA
use-after-free.

In vf_post_migration_shutdown(), moving the reset into
xe_guc_ct_flush_and_stop() puts it ahead of xe_guc_submit_pause_vf(),
reverting 24687730cdc7 ("drm/xe/vf: Reset TLB invalidations during VF post
migration recovery").

Likewise in gt_reset_worker(), xe_gt_flr_prepare(), and gt_wedge_worker(),
signaling fences before submission is stopped or wedged lets dependent jobs
enter guc_exec_queue_run_job() and advance ring tails before queues stop.

Resetting TLB invalidations only after submission is stopped and GuC/GT is
reset (or after xe_guc_suspend() succeeds) would avoid completing them earl=
y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230232123.7841=
25-1-zongyao.bai@intel.com?part=3D1
