Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FE3606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 14:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GC0BQ1IU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F8661130A7;
	Thu, 17 Dec 2026 14:00:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41C151130A7
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 14:00:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B2CF62625;
 Thu, 17 Dec 2026 14:00:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DAAC1F01566;
 Thu, 17 Dec 2026 14:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797516037;
 bh=jQXCuLkNx9fFattA7nxKd9swBObZYe5p/RIzJbcSo54=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GC0BQ1IUANjacHYr8Q7faRLcx1CAP8akAhNGV5VDgBmdKdvlSo6RILMz9BNErQAVJ
 BlYmqS5rUDT0Rw+ASogqwfb6K1Lpg1In4b/feZqqlop2k6C7ilr4sSLwCSyGZd0LXV
 nSr2xg2z/xu0yHpR3C5U4Ld136u7kBJPXBojbIDfKL+bsg44cFxdF9ooa+x8GvUdXh
 fh69fHlG4LEd96ogVcISJ1I3252le5IEc8QCVWRM0E9ZCFy/gV1kH8vaSiYnE8WZRm
 aaIJhwyKJ3mKUP8SVVlLadIgcz2xCcZ4C6hIdUtmQyh7ByPXXxLPhZRDns6eMRohnl
 BqnPh/AjgE3Nw==
Message-ID: <sashiko-outbox-275430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
To: "Matthew Auld" <matthew.auld@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217-drm-tip-v2-2-4a3602c36d82@intel.com>
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
 <20261217-drm-tip-v2-2-4a3602c36d82@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:00:36 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: BO stranded in TT after sticky reset while pinned
- [Medium] drm/xe: xe_bo_reset_sticky_placement() fails to trigger
  LR/fault rebind
--

commit 864d42a034140563fa9cd489ab855944cca19b80
Author: Matthew Auld <matthew.auld@intel.com>

drm/xe/dma-buf: keep non-p2p imported buffers in system memory

This commit adds a sticky XE_PL_TT placement bitmask to xe_bo so that
buffers migrated to system memory for non-p2p dma-buf attachments stay in
TT across subsequent validations until the last non-p2p attachment detaches.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 82a32259a7316..e9d1368ea118d 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -4150,7 +4187,70 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, =
struct ttm_operation_ctx *tctx

[ ... ]

> +void xe_bo_reset_sticky_placement(struct xe_bo *bo, u8 mask)
> +{
> +	xe_bo_assert_held(bo);
> +
> +	if (!bo->sticky_tt)
> +		return;
> +
> +	bo->sticky_tt &=3D ~mask;
> +	if (!bo->sticky_tt && !xe_bo_is_pinned(bo) && bo->ttm.resource &&
> +	    xe_bo_is_mem_type(bo, XE_PL_TT)) {

[Severity: Medium]
Can gating drm_gpuvm_bo_evict() on !xe_bo_is_pinned(bo) leave a
VRAM-preferred BO stranded in XE_PL_TT after a pin is released?

If a non-p2p importer maps the buffer and sets XE_BO_STICKY_TT_DMABUF,
exporter submissions validate it in XE_PL_TT and clear vm_bo->evicted.
If a P2P importer then pins the same dma-buf while the non-p2p attachment
is still present, xe_dma_buf_pin() pins it in XE_PL_TT.  When the non-p2p
importer later detaches, xe_bo_reset_sticky_placement() clears bo->sticky_tt
to 0 but skips drm_gpuvm_bo_evict() because xe_bo_is_pinned(bo) is true.

When the P2P importer later unpins via xe_dma_buf_unpin() ->
xe_bo_unpin_external(), pin_count drops to 0 without marking any
drm_gpuvm_bo evicted, so the BO remains in system memory instead of
migrating back to VRAM until an unrelated eviction occurs.  Marking
non-fault-mode bindings evicted in xe_bo_unpin_external() when the last
pin is dropped on a non-sticky VRAM-capable BO in XE_PL_TT would avoid
this.

> +		struct drm_gpuvm_bo *vm_bo;
> +
> +		drm_gem_for_each_gpuvm_bo(vm_bo, &bo->ttm.base) {
> +			if (!xe_vm_in_fault_mode(gpuvm_to_vm(vm_bo->vm)))
> +				drm_gpuvm_bo_evict(vm_bo, true);
> +		}
> +	}
> +}

[Severity: Medium]
Does this loop fail to migrate the BO back to VRAM for long-running
preempt-fence and fault-mode VMs?

For LR preempt-fence VMs, xe_exec_ioctl() skips drm_gpuvm validation and
xe_preempt_work_begin() returns early unless preempt fences are waiting.
Because xe_bo_reset_sticky_placement() does not enable signaling on
DMA_RESV_USAGE_BOOKKEEP fences like xe_bo_trigger_rebind() does, marking
vm_bo->evicted alone does not wake preempt_rebind_work_func() to revalidate
the BO back to VRAM.

Fault-mode VMs are also skipped here without invalidating their VMAs, so
valid GPU PTEs pointing to XE_PL_TT installed while sticky_tt was set will
not fault again and the BO stays in system memory indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-tip-v2=
-0-4a3602c36d82@intel.com?part=3D2
