Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974C4606A336
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rgy5yqaI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5691D10EF32;
	Wed, 16 Dec 2026 21:59:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E6EF10EF32
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:59:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AE470618FF;
 Wed, 16 Dec 2026 21:59:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F161F01562;
 Wed, 16 Dec 2026 21:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797458354;
 bh=dw2AbMhuuQz4sA8Fszg3m9Rerf/bwbOmnJfpreRsdgE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Rgy5yqaILfpgh8JyjCGVmnqVOmwDYKHwNkXam/651rO/1XzIFHYNsOOqKvENXqz1g
 rnJbMVRqEmz+Y1vprRNiFHu3NyD4RcFVHNHVFGyE650/UHA+Vn2eD/x5HvfRaMTDTu
 +ahhNvn0PyYXvhXhWDYXeMQHTaBpviM/3CJDN1iWR1VJja39D1eysSOSN9iO6pVMvU
 dos+46XfO8msLc/7HdZoZN7TJTLE3e7H9kEkBSFPXdzHql4kXCm1MuBjDNogVB1J2n
 paaPWtwXLpcatPMongdbyIejMNg0FZafSKVyeU/q5I9oxedK/dHt0f+4XWBBaFDYr2
 rBKLnYF1Qa8Ig==
Message-ID: <sashiko-outbox-274074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
To: "Matthew Auld" <matthew.auld@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216-drm-tip-v1-2-0c580467a11d@intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-2-0c580467a11d@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:59:13 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: xe_dma_buf_detach() leaves detached BOs stranded in
  XE_PL_TT
--

commit 8289ce2f666d027f85d05b45f32ba5c694ffa789
Author: Matthew Auld <matthew.auld@intel.com>

drm/xe/dma-buf: keep non-p2p imported buffers in system memory

This commit adds a sticky XE_PL_TT placement flag for VRAM-capable BOs
migrated to system memory for non-p2p dma-buf attachments, so subsequent
validations keep them in system memory until the non-p2p attachment
detaches or memory pressure forces a fallback.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415

> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_=
buf.c
> index 90c9b90de552c..b23fcfebae5bd 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -59,6 +59,23 @@ static void xe_dma_buf_detach(struct dma_buf *dmabuf,
>  			      struct dma_buf_attachment *attach)
>  {
>  	struct drm_gem_object *obj =3D attach->dmabuf->priv;
> +	struct xe_bo *bo =3D gem_to_xe_bo(obj);
> +
> +	if (!attach->peer2peer) {
> +		bool has_non_p2p =3D false;
> +		struct dma_buf_attachment *a;
> +
> +		dma_resv_lock(dmabuf->resv, NULL);
> +		list_for_each_entry(a, &dmabuf->attachments, node) {
> +			if (!a->peer2peer) {
> +				has_non_p2p =3D true;
> +				break;
> +			}
> +		}
> +		if (!has_non_p2p)
> +			xe_bo_reset_sticky_placement(bo);
> +		dma_resv_unlock(dmabuf->resv);
> +	}
> =20
>  	xe_pm_runtime_put(to_xe_device(obj->dev));
>  }

[Severity: Medium]
Can resetting bo->sticky_tt here leave a previously bound BO stranded in
XE_PL_TT after the non-p2p importer detaches?

While the non-p2p attachment is active, a dGPU submission validates the BO
in XE_PL_TT via xe_gpuvm_validate(), removing vm_bo from gpuvm->evict.list
with drm_gpuvm_bo_evict(vm_bo, false).  When the importer later detaches,
xe_bo_reset_sticky_placement() only clears bo->sticky_tt.

Because drm_gpuvm_validate_locked() only validates entries on
gpuvm->evict.list, later submissions will never call xe_bo_validate() on
this BO again.  The buffer stays in system memory over PCIe bandwidth
instead of migrating back to VRAM.

Marking the BO's bound drm_gpuvm_bo entries evicted with
drm_gpuvm_bo_evict(vm_bo, true) under the held dmabuf->resv lock (and
invalidating fault-mode VMAs) would let the next submission revalidate it
back to VRAM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-tip-v1=
-0-0c580467a11d@intel.com?part=3D2
