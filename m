Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEEC606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 22:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnH5gkRI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 714C910E425;
	Wed, 16 Dec 2026 22:02:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D45B10EF45
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 22:02:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 01431402F7;
 Wed, 16 Dec 2026 22:02:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58BC1F01562;
 Wed, 16 Dec 2026 22:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797458553;
 bh=7sVEq5Fy3mKzToGsdebV+NQaieldyZKk/RV2CCPyPI0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hnH5gkRIf4he2asODtV54hyAN52V6/mgOfU18j13oDHEhHghHXetQ/TOK7MKbK8h/
 q6Sq6Xt4SKIINFVzeqo/z9ykK9PtNN1ohumeIpWmbGpWElclVmHoxt+Ja8uCAWkRzu
 GIE7pbNpBp5ltDb4SpsZ0zVA21M2eW7JJ/0bu/7pswq6EXCLPU82gNWCqpgQ7OLZgc
 b2lorQk0+cT++SrfY8Pn1NA5yopQn7lMeZV14T9BVnw2k1JSgmN9XnE0iQQIMYz0A6
 TCqXAEhyx4ErCt13Zz6epsFr6sEIASq+2j+fCCnyAi8hjk3CKL5+EDZM988T79JIIl
 RAjZpMrYgbAVw==
Message-ID: <sashiko-outbox-274079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: "Matthew Auld" <matthew.auld@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216-drm-tip-v1-3-0c580467a11d@intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-3-0c580467a11d@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:02:33 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: shared bo->sticky_tt clobbered by xe_dma_buf_detach()
  after TT prefetch
- [Medium] drm/xe/vm: bo->sticky_tt not rolled back on VM_BIND error
  unwind
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [Critical] drm/xe: out-of-bounds array access in op_lock_and_prep()
  [1]
--

commit bfbdfc6a3d764444fc1d4ec2f91fda988539da95
Author: Matthew Auld <matthew.auld@intel.com>

drm/xe/vm: make PREFETCH to TT sticky

This commit updates op_lock_and_prep() to call xe_bo_migrate_tt_sticky()
when handling DRM_GPUVA_OP_PREFETCH targeting XE_PL_TT, so prefetched
buffers remain in system memory across subsequent validations.

> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca5567..01f61bd863369 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3517,7 +3517,10 @@ static int op_lock_and_prep(struct drm_exec *exec,=
 struct xe_vm *vm,
>  				mem_type =3D region_to_mem_type[region];
>  			}

[Severity: Critical]
This problem wasn't introduced by this patch, but can
region_to_mem_type[region] read out of bounds [1]?

Earlier in op_lock_and_prep(), the assertion checks
region <=3D ARRAY_SIZE(region_to_mem_type) instead of using strict less-tha=
n.
If userspace passes a region equal to ARRAY_SIZE(region_to_mem_type), the
check passes and region_to_mem_type[region] reads one element past the end
of the array, passing a garbage mem_type to xe_bo_migrate().

> =20
> -			err =3D xe_bo_migrate(bo, mem_type, NULL, exec);
> +			if (mem_type =3D=3D XE_PL_TT)
> +				err =3D xe_bo_migrate_tt_sticky(bo, NULL, exec);
> +			else
> +				err =3D xe_bo_migrate(bo, mem_type, NULL, exec);

[Severity: Medium]
Can xe_dma_buf_detach() clobber bo->sticky_tt after a PREFETCH to XE_PL_TT?

bo->sticky_tt is a single boolean now shared between non-p2p dma-buf
attachments and DRM_XE_VM_BIND_OP_PREFETCH.  If an exported VRAM+TT BO is
prefetched to XE_PL_TT and a non-p2p dma-buf importer later detaches,
xe_dma_buf_detach() sees no remaining non-p2p attachments and calls
xe_bo_reset_sticky_placement(bo), clearing bo->sticky_tt.

This can also race when the detach happens concurrently, because
dma_buf_detach() drops dmabuf->resv before calling xe_dma_buf_detach():

CPU0                              CPU1
dma_buf_detach()
  dma_resv_lock(dmabuf->resv)
  list_del(&attach->node)
  dma_resv_unlock(dmabuf->resv)
                                  op_lock_and_prep()
                                    ...
                                    xe_bo_migrate_tt_sticky(bo, ...)
                                      bo->sticky_tt =3D true
  xe_dma_buf_detach()
    dma_resv_lock(dmabuf->resv)
    xe_bo_reset_sticky_placement(bo)  <-- clears bo->sticky_tt

On the next xe_bo_validate(), TTM falls back to bo->placement and migrates
the BO back to VRAM, undoing the prefetch.  Tracking dma-buf and prefetch
sticky ownership with separate flags, so xe_dma_buf_detach() clears only
its own bit, would avoid this.

[Severity: Medium]
Is bo->sticky_tt left set if the VM_BIND ioctl fails and unwinds?

op_lock_and_prep() sets bo->sticky_tt before later ops in vops->list and
ops_execute() have succeeded.  If a subsequent op in an array of binds fails
or ops_execute() returns an error, xe_vma_op_unwind() does nothing for
DRM_GPUVA_OP_PREFETCH and never restores bo->sticky_tt.

A failed DRM_IOCTL_XE_VM_BIND then leaves bo->sticky_tt set on earlier BOs,
keeping them in system memory across future exec validations instead of
returning to VRAM.  Setting bo->sticky_tt at commit time (e.g. in
vm_bind_ioctl_ops_fini()) or rolling it back on unwind would avoid this.

[1] https://sashiko.dev/#/bug/linux-154f4d89-4be6-49da-8a41-d8c96b12998b

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-tip-v1=
-0-0c580467a11d@intel.com?part=3D3
