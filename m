Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA7E606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NC3AIPu9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D77C610E850;
	Mon,  7 Dec 2026 11:13:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6237F10E850
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:13:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4AE2241995;
 Mon,  7 Dec 2026 11:13:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C2EF1F00A07;
 Mon,  7 Dec 2026 11:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642033;
 bh=a+KcCH4owk+/q9QMAgZGJJar1v3+ArxVm9yrs8m5mT0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NC3AIPu9xFq/6FMnxwAJr8lLuattmINwBKPFVIWeU2bLalquQLEJTPX1YGeX30cLJ
 mR8i6x9E6LZj2mWKqkfbtnxFkXr7Yocv87phn3KoH+0WlLUnrd0U17Oj3xVH58bknX
 aVFwKFCJJZJQN4Cp6f2A9kGqR546/sfq8e3IDd39V/oBKhUte0C+cYmcwmb4B7kGbF
 4cCbExhqbq/eOFN6CKvZGRwcEPtEXVnDEDgc52YgGse12Iq9Z9F3iKCRVxuEvzIhNC
 1lKimsVENBJ9GaOs+IArWITToZsUphQDKxeWmIVuEhaPwFdBuK4wePxYEZxQJbZ/8V
 Z9UUd6I7bE83w==
Message-ID: <sashiko-outbox-253873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/guc: Handle context fatal error G2H notification
To: tilak.tirumalesh.tangudu@intel.com, intel-xe@lists.freedesktop.org
In-Reply-To: <20261207103925.2762232-1-tilak.tirumalesh.tangudu@intel.com>
References: <20261207103925.2762232-1-tilak.tirumalesh.tangudu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:13:51 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe/guc: fatal error marks MultiQ reset before disabling
  context on HW
--

commit bb3eb02e624d107d395ab0bdb78a5014999e4b8d
Author: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

drm/xe/guc: Handle context fatal error G2H notification

This commit opts into the GuC context fatal error notification KLV on
MultiQ-capable GTs and handles XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR
for MultiQ watchdog timeouts by triggering reset cleanup on the reported
exec queue.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..546c2224ae2d0 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3753,6 +3753,50 @@ int xe_guc_exec_queue_cgp_context_error_handler(st=
ruct xe_guc *guc, u32 *msg,
>  	return 0;
>  }
> =20
[ ... ]
> +int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u3=
2 *msg,
> +						  u32 len)
> +{
> +	struct xe_gt *gt =3D guc_to_gt(guc);
> +	struct xe_exec_queue *q;
> +	u32 type, guc_id;
> +
> +	if (unlikely(len < XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR_DATA_LEN))
> +		return -EPROTO;
> +
> +	type =3D msg[0];
> +	guc_id =3D msg[1];
> +
> +	/* Other types are reserved for future use and must be ignored */
> +	if (type !=3D XE_GUC_CTX_FATAL_ERR_TYPE_MULTIQ_WATCHDOG_TIMEOUT)
> +		return 0;
> +
> +	q =3D g2h_exec_queue_lookup(guc, guc_id);
> +	if (unlikely(!q))
> +		return -EPROTO;
> +
> +	xe_gt_dbg(gt,
> +		  "Context fatal error: MultiQ watchdog timeout, class=3D%s, logical_m=
ask=3D0x%x, guc_id=3D%d",
> +		  xe_hw_engine_class_to_str(q->class), q->logical_mask, guc_id);
> +
> +	trace_xe_exec_queue_context_fatal_error(q);
> +
> +	/* Treat the same as engine reset */
> +	xe_guc_exec_queue_reset_trigger_cleanup(q);

[Severity: High]
Can calling xe_guc_exec_queue_reset_trigger_cleanup() here signal
long-running preempt fences while the MultiQ context is still running on
hardware?

With GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION enabled,
GuC leaves the context active on hardware instead of resetting the
engine first.  xe_guc_exec_queue_reset_trigger_cleanup() immediately
sets EXEC_QUEUE_STATE_RESET while deferring disable_scheduling() to TDR.

CPU0                                CPU1
xe_guc_exec_queue_context_fatal_error_handler()
  xe_guc_exec_queue_reset_trigger_cleanup(q)
    set_exec_queue_reset(...)
    xe_guc_exec_queue_trigger_cleanup(...)
                                    preempt_fence_work_func()
                                      q->ops->reset_status(q) !=3D 0
                                      dma_fence_signal(&pfence->base)
                                    xe_bo_move()
                                      evicts pages  <-- use-after-free

In preempt_fence_work_func(), a non-zero q->ops->reset_status(q) skips
q->ops->suspend_wait(q), sets -ENOENT, and signals the preempt fence.

Waiters such as wait_for_existing_preempt_fences() and xe_bo_move()
treat -ENOENT as preempted, allowing backing pages to be unmapped or
freed while the MultiQ context is still active on hardware.  This
causes a GPU DMA use-after-free and memory corruption.

Previously GuC reset the engine before sending a reset notification, so
this is a regression for MultiQ groups on long-running preempt-fence
VMs.  EXEC_QUEUE_STATE_RESET should not be set until disable_scheduling()
has taken the context off hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207103925.2762=
232-1-tilak.tirumalesh.tangudu@intel.com?part=3D1
