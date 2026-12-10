Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72945606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLT6DjpW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3997B112A39;
	Thu, 10 Dec 2026 12:03:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CF14112A39
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:03:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 801E8618F2;
 Thu, 10 Dec 2026 12:03:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251E61F0092B;
 Thu, 10 Dec 2026 12:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796904216;
 bh=RoXYIuNw8jvWtt8ErEfy1QVW1MtR6sdxv+Kl/4cQRuM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MLT6DjpW06miKYksK34ZAsmhE8TkA8OJSDmNV5ZQ6hdphDRCOuhPGENw2IQPmp23v
 itiIXu2sY8VVpivkzcDRxY71dnOITIvmkqEa9fA3LZI+BApvB2DMiC3eV90LQAdxsS
 RRrmVmzLjUZF6eNAkpE/XsF4JBR1Kzv0wC4qnvRhIvU9NAxvK1DmrkpnA0GSnMgZhF
 9Dpn1q4tL26dV3KlMkrBDf5Jj/zG/EWdkuzT3SYBVxfc+9rf4G+twafJUJS7ERfE+A
 BdhObv4FV34qreIamgKcpfiJNljUVV7vjTWBmjH9fr9BP6yqSD5/qK8eqCgZJaAUIr
 LSdrXdBcSPpwg==
Message-ID: <sashiko-outbox-260976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/vm: destroy BO VMAs synchronously on unbind
To: "Matthew Auld" <matthew.auld@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210-xe-sync-bo-vma-destroy-v1-1-d87d6b4f8afd@intel.com>
References: <20261210-xe-sync-bo-vma-destroy-v1-1-d87d6b4f8afd@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:03:35 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/vm: vm->lock contention and TTM workqueue saturation
  on BO unbind
- [Low] drm/xe/vm: missing Fixes trailer for BO VMA destruction race fix
--

commit 18037155ea589a8d5c3103601b4c2a1d0c9ee033
Author: Matthew Auld <matthew.auld@intel.com>

> drm/xe/vm: destroy BO VMAs synchronously on unbind
>
> In vm_bind_ioctl_ops_fini(), unbinding a BO VMA attaches two callbacks to
> the unbind dma-fence that execute on separate workqueues: vma_destroy_cb()
> queues xe_vma_destroy_late() onto xe_destroy_wq, while user_fence_cb()
> queues user_fence_worker() onto xe->ordered_wq (and syncobj out-syncs
> signal directly from the fence callback). When userspace unmaps a BO,
> waits on the out-sync, closes the GEM handle, and queries VRAM usage, the
> two paths race:
>
>   CPU0 (user / ordered_wq)             CPU1 (xe_destroy_wq)
>   ------------------------             --------------------
>   /* unbind fence signals */
>   user_fence_worker()
>     /* signal */
>   DRM_IOCTL_XE_WAIT_USER_FENCE returns
>   DRM_IOCTL_GEM_CLOSE
>     xe_bo_put(bo) /* kref 2 -> 1 */
>   DRM_XE_DEVICE_QUERY_MEM_REGIONS
>     /* BO still counted in used */
>                                        vma_destroy_work_func()
>                                          xe_vma_destroy_late()
>                                            xe_bo_put(bo) /* kref 1 -> 0 */
>
> As a result, DRM_XE_DEVICE_QUERY_MEM_REGIONS intermittently reports
> freed BOs as still occupying VRAM after GEM_CLOSE has returned.
>
> It doesn't look like we need the extra indirection and can destroy
> BO VMAs synchronously, deferring only non-BO VMAs onto the unbind
> fence. BO VMAs already have the fences attached to their dma_resv
> by xe_pt_update_ops_run(), so TTM already keeps the backing store
> alive until the GPU is done, while dropping the VMA's BO reference
> upfront allows GEM_CLOSE to release the VRAM when the unbind fence has
> signalled, giving more reliable VRAM usage reporting, especially for
> single-process workloads.
>
> Alternative idea is some kind of extra flush when querying
> DRM_XE_DEVICE_QUERY_MEM_REGIONS.
>
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> Cc: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Arvind Yadav <arvind.yadav@intel.com>

[Severity: Low]
This looks like a fix for a BO VMA destruction race present since the
initial driver import.  Should this include:

  Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")

> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca5567..29b50eb30eb79 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1368,7 +1368,14 @@ static void xe_vma_destroy(struct xe_vma *vma, str=
uct dma_fence *fence)
>  	}
> =20
>  	xe_vm_assert_held(vm);
> -	if (fence) {
> +	/*
> +	 * BO VMAs already have the unbind / TLB-invalidation fence(s) attached
> +	 * to the BO's dma_resv, so TTM will keep the backing store alive until
> +	 * the GPU is done. Destroy BO VMAs synchronously so the VMA's BO
> +	 * reference does not race with userspace waiting on the unbind fence
> +	 * and calling GEM_CLOSE.
> +	 */
> +	if (fence && !bo) {
>  		int ret =3D dma_fence_add_callback(fence, &vma->destroy_cb,
>  						 vma_destroy_cb);

[Severity: Medium]
Can destroying BO VMAs synchronously here regress vm->lock contention
and saturate the device-wide TTM workqueue?

When userspace closes a GEM handle before unbinding, the VMA holds the
last BO reference.  Calling xe_vma_destroy_late() -> xe_bo_put() here
drops VM-private BOs to kref 0 under vm->lock in write mode, and
external BOs hit 0 in drm_exec_fini() under the same write lock.

In a VM_BIND batch unmapping many such BOs, ttm_bo_release() runs per
BO under vm->lock in write mode, running ttm_bo_individualize_resv()
and taking bdev->lru_lock and drm_vma_offset_remove().  That stalls
concurrent xe_exec_ioctl() submissions and pagefaults on the VM.

Because xe_bo_put() now runs before the in-flight unbind fence signals,
dma_resv_test_signaled() in ttm_bo_release() returns false and queues
ttm_bo_delayed_delete() onto bdev->wq, where each worker blocks in
dma_resv_wait_timeout().

Since ttm_device_init() creates bdev->wq with max_active =3D 16 for the
entire device, unmapping 16 or more closed-handle BOs behind active GPU
work saturates bdev->wq and starves BO cleanup across all VMs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-xe-sync-bo=
-vma-destroy-v1-1-d87d6b4f8afd@intel.com?part=3D1
