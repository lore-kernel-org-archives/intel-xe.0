Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B9C606A325
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+HNWKVA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC14410E5E1;
	Thu, 10 Dec 2026 10:54:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A6D810E5E1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:54:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B498762084;
 Thu, 10 Dec 2026 10:54:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597161F0092B;
 Thu, 10 Dec 2026 10:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796900080;
 bh=hD6jX9cdzvNTXL79aTCVpaU6VSDVxW1f12kikfJSqg0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=i+HNWKVAPJix8RD05hO36701v5Zca+H5hEzUiw5Fm8+purHqpU62ejRUPithIDOhr
 c4q9ECyI4MIYyJ003t8iLOVXwQwhNFJiLLAwjvfDKXOttOcqRwrqYmW0Uaz7P1/yb7
 QNRLOui06fMXeq3c1pkTgyu/6WHQLn5HtQr1I3O5toH766BAQOz6OEtFKhFosXAEq0
 8Ct397ygEJMmV1bSMO5KSYlHRiGcnD0Q+fnYZydADDkwD/xq07mDO9xv8ysYr7hjpO
 uq4cqLYdHYaTAlNx4MkzzB1OiR9x5tTh5TP+NaHjPVeA7RvCazApcupZx9fmMqmWnk
 zVl9DhGqSS3Tg==
Message-ID: <sashiko-outbox-260849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] drm/xe/guc_ct: Use atomic logging under
 ct->fast_lock
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210100520.2552419-12-mallesh.koujalagi@intel.com>
References: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
 <20261210100520.2552419-12-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:54:39 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/guc_ct: GFP_KERNEL CPER allocation under reclaim-primed
  ct->lock
- [Medium] drm/xe/guc_ct: GFP_KERNEL allocation in receive_g2h() on
  WQ_MEM_RECLAIM wq
- [Medium] drm/xe/guc_ct: series commit order creates sleep-in-atomic
  bisect window
--

commit f92b7edbaee5be95f81a47a9fbdf0426b4ddb71a
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/guc_ct: Use atomic logging under ct->fast_lock

This commit replaces xe_log_err() with xe_log_err_atomic() in four GuC CT
error paths so CPER records are allocated with GFP_ATOMIC instead of
GFP_KERNEL.

> Replace xe_log_err() with xe_log_err_atomic() in these paths so CPER
> records are allocated with GFP_ATOMIC instead of GFP_KERNEL.

[Severity: Medium]
Does the patch ordering in this series leave a sleeping-in-atomic bisect
window?

Commit "drm/xe/cper: Add gfp argument to xe_cper_emit()" switches
xe_log_err() to allocate with GFP_KERNEL before this commit and commit
"drm/xe/pagefault: Use xe_log_err_atomic() for queue full errors" convert
the spinlock-held callers.  On intermediate commits, hitting any of these
ct->fast_lock error paths with has_driver_cper and CONFIG_UEFI_CPER enabled
sleeps in atomic context.

Moving the caller conversions ahead of commit "drm/xe/cper: Add gfp argument
to xe_cper_emit()" (right after commit "drm/xe/log: Add xe_log_* logging
helpers for atomic context") keeps every commit in the series bisectable.

> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_c=
t.c
> index 121955ac4abf9..9c96e94b99d03 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c
> @@ -889,9 +889,9 @@ static bool h2g_has_room(struct xe_guc_ct *ct, u32 cm=
d_len)
> =20
>  			desc_write(xe, h2g, status, desc_status | GUC_CTB_STATUS_OVERFLOW);
> =20
> -			xe_log_err(ct_to_gt(ct), GUC, -EPIPE,
> -				   "CT: invalid head offset %u >=3D %u)\n",
> -				   h2g->info.head, h2g->info.size);
> +			xe_log_err_atomic(ct_to_gt(ct), GUC, -EPIPE,
> +					  "CT: invalid head offset %u >=3D %u)\n",
> +					  h2g->info.head, h2g->info.size);
>  			CT_DEAD(ct, h2g, H2G_HAS_ROOM);
>  			return false;
>  		}

[Severity: High]
Should the remaining xe_log_err() call sites under ct->lock also switch to
xe_log_err_atomic()?

primelockdep() primes lockdep with fs_reclaim -> ct->lock because memory
reclaim and dma-fence signaling paths depend on ct->lock.  With
xe_log_err() now passing GFP_KERNEL to xe_cper_emit(), calling it under
ct->lock performs GFP_KERNEL allocations in cper_emit_sw_err() and
cper_record_emit(), inverting the lock order:

CPU0                              CPU1
----                              ----
lock(&ct->lock)
                                  lock(fs_reclaim)
lock(fs_reclaim)
                                  lock(&ct->lock)

 *** DEADLOCK ***

CPU0: guc_ct_send_locked() -> xe_log_err() -> xe_cper_emit(..., GFP_KERNEL)
CPU1: direct reclaim -> dma-fence / TLB invalidation -> ct->lock

This triggers a lockdep circular locking dependency splat and risks a real
reclaim deadlock when has_driver_cper and CONFIG_UEFI_CPER are enabled.

The unconverted ct->lock-held call sites are guc_ct_send_locked(),
guc_handle_crash_dump_msg(), guc_handle_exception_msg(), both branches in
parse_g2h_response(), both branches in parse_g2h_msg(), and
process_g2h_msg() in xe_guc_ct.c, plus
xe_guc_exec_queue_reset_failure_handler() in xe_guc_submit.c (called from
process_g2h_msg()).

[ ... ]

> @@ -2102,7 +2102,7 @@ static void g2h_fast_path(struct xe_guc_ct *ct, u32=
 *msg, u32 len)
>  	}
> =20
>  	if (ret) {
> -		xe_log_err(gt, GUC, ret, "CT: G2H action 0x%04x failed\n", action);
> +		xe_log_err_atomic(gt, GUC, ret, "CT: G2H action 0x%04x failed\n", acti=
on);
>  		CT_DEAD(ct, NULL, FAST_G2H);
>  	}
>  }

[Severity: Medium]
Can receive_g2h() deadlock on memory reclaim by calling xe_log_err() on
ct->g2h_wq?

ct->g2h_wq is an ordered WQ_MEM_RECLAIM workqueue created in
xe_guc_ct_init_noalloc().  In receive_g2h(), after dropping ct->lock, the
fatal dequeue error path calls xe_log_err() right before kick_reset(ct).

Under memory pressure, the GFP_KERNEL CPER allocation can enter direct
reclaim and wait on GPU eviction, TLB invalidation, or dma-fence completion
that depends on ct->g2h_wq draining G2H messages or kicking the reset.
Converting receive_g2h() to xe_log_err_atomic() avoids direct reclaim on
this worker.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100520.2552=
419-7-mallesh.koujalagi@intel.com?part=3D5
