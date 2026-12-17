Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1743606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGlAZmUm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 966D011312B;
	Thu, 17 Dec 2026 16:10:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 094BC11312A
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:10:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A34A640B4F;
 Thu, 17 Dec 2026 16:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742461F1F3F3;
 Thu, 17 Dec 2026 16:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797523800;
 bh=p+ckKq7NqmAjbcmRrjvCIBohmk7CS2l7wMVh3uU18+s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lGlAZmUmr5I+72tBQOlKyuuD2YCdBcwhJ+7VpBSK8zqP5JwyBJjFKPJHjyaWTOGgH
 BdkVMQEi67MbhlGU+NFVe4n9+tXHL3aCyiFdfsyRPQD5YO4M2NSk5M0MAAIMmKalPL
 lxF7ToR23NDuyxp9WvZ3kquzYlCaeTsq7EjhlF2EmwuDFpFV+X0LOwEInRe/sn0ZUR
 SKDN6eQwJlROVcMYxVeYikdkNFuYR+OqVecvhwUwWFbSQQMqjNhhbDGI+75dzBJJSW
 A00eN7kLXU4GjInRHkYEc1hPTk6zAUkE9kR73C4sFNYoJFNhKcGraaOZE//PmuewLf
 Oxr2d4lMG/kPA==
Message-ID: <sashiko-outbox-275625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: "Matthew Auld" <matthew.auld@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217-drm-tip-v3-3-dba2e94b3d37@intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
 <20261217-drm-tip-v3-3-dba2e94b3d37@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:09:59 +0000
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
- [Low] drm/xe: prefetch unwind on retry spuriously marks already-TT BOs
  evicted
- [Low] drm/xe: per-op had_sticky check in op_lock_and_prep()
  mis-unwinds sticky TT
--

commit cca47b6b3c790905a49bc7e46e40cb279205f76b
Author: Matthew Auld <matthew.auld@intel.com>

drm/xe/vm: make PREFETCH to TT sticky

This commit switches DRM_XE_VM_BIND_OP_PREFETCH to XE_PL_TT to use
xe_bo_migrate_tt_sticky() with a dedicated XE_BO_STICKY_TT_PREFETCH flag
so subsequent validations keep the BO in system memory, and unwinds that
flag on VM_BIND failure or retry.

> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca5567..c2df8ad29f63f 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3517,7 +3517,19 @@ static int op_lock_and_prep(struct drm_exec *exec,=
 struct xe_vm *vm,
>  				mem_type =3D region_to_mem_type[region];
>  			}
> =20
> -			err =3D xe_bo_migrate(bo, mem_type, NULL, exec);
> +			if (mem_type =3D=3D XE_PL_TT) {
> +				bool had_sticky =3D bo->sticky_tt &
> +						  XE_BO_STICKY_TT_PREFETCH;
> +
> +				err =3D xe_bo_migrate_tt_sticky(bo,
> +							      XE_BO_STICKY_TT_PREFETCH,
> +							      NULL, exec);
> +				if (!err && !had_sticky &&
> +				    (bo->sticky_tt & XE_BO_STICKY_TT_PREFETCH))
> +					op->flags |=3D XE_VMA_OP_PREFETCH_STICKY_TT;
> +			} else {
> +				err =3D xe_bo_migrate(bo, mem_type, NULL, exec);
> +			}
>  		}
>  		break;
>  	}

[Severity: Low]
Can a multi-op VM_BIND strip a pre-existing XE_BO_STICKY_TT_PREFETCH bit
from a BO when the transaction fails?

If a VM_BIND array prefetches an already TT-sticky BO to VRAM and then
prefetches the same BO back to XE_PL_TT, xe_bo_migrate() clears bo->sticky_=
tt
on the first op.  The second op then sees !had_sticky and sets
XE_VMA_OP_PREFETCH_STICKY_TT.

When a later op or ops_execute() fails, vm_bind_ioctl_ops_unwind_prefetch()
clears XE_BO_STICKY_TT_PREFETCH and marks non-fault-mode bindings evicted,
so the next exec migrates the BO back to VRAM.  Even without a second TT
prefetch, the non-TT branch clears bo->sticky_tt without restoring it.

> @@ -3548,6 +3560,21 @@ static int vm_bind_ioctl_ops_prefetch_ranges(struc=
t xe_vm *vm,
>  	return 0;
>  }
> =20
> +static void vm_bind_ioctl_ops_unwind_prefetch(struct xe_vma_ops *vops)
> +{
> +	struct xe_vma_op *op;
> +
> +	list_for_each_entry(op, &vops->list, link) {
> +		if (op->flags & XE_VMA_OP_PREFETCH_STICKY_TT) {
> +			struct xe_vma *vma =3D gpuva_to_vma(op->base.prefetch.va);
> +
> +			xe_bo_reset_sticky_placement(xe_vma_bo(vma),
> +						     XE_BO_STICKY_TT_PREFETCH);
> +			op->flags &=3D ~XE_VMA_OP_PREFETCH_STICKY_TT;
> +		}
> +	}
> +}
> +
>  static int vm_bind_ioctl_ops_lock_and_prep(struct drm_exec *exec,
>  					   struct xe_vm *vm,
>  					   struct xe_vma_ops *vops)
> @@ -3562,16 +3589,22 @@ static int vm_bind_ioctl_ops_lock_and_prep(struct=
 drm_exec *exec,
>  	list_for_each_entry(op, &vops->list, link) {
>  		err =3D op_lock_and_prep(exec, vm, vops, op);
>  		if (err)
> -			return err;
> +			goto err_unwind;
>  	}
> =20
>  #ifdef TEST_VM_OPS_ERROR
>  	if (vops->inject_error &&
> -	    vm->xe->vm_inject_error_position =3D=3D FORCE_OP_ERROR_LOCK)
> -		return -ENOSPC;
> +	    vm->xe->vm_inject_error_position =3D=3D FORCE_OP_ERROR_LOCK) {
> +		err =3D -ENOSPC;
> +		goto err_unwind;
> +	}
>  #endif
> =20
>  	return 0;
> +
> +err_unwind:
> +	vm_bind_ioctl_ops_unwind_prefetch(vops);
> +	return err;
>  }

[Severity: Low]
Does calling xe_bo_reset_sticky_placement() here spuriously mark already-TT
BOs as evicted on lock contention or OOM retries?

When a VRAM+TT BO is already in XE_PL_TT without sticky_tt or eviction set,
xe_bo_migrate_tt_sticky() sets XE_BO_STICKY_TT_PREFETCH without moving it.
If a later op returns -EDEADLK or -ENOMEM, this unwind calls
xe_bo_reset_sticky_placement() -> xe_bo_mark_vram_restore().

On the immediate retry in vm_bind_ioctl_ops_execute(), neither ops_execute()
nor vm_bind_ioctl_ops_fini() clears vm_bo->evicted.  Every non-fault-mode VM
mapping the BO stays marked evicted, forcing the next xe_exec() into the
split-pass validation path with unnecessary rebinds and TLB invalidations.

Clearing bo->sticky_tt directly on unwind would avoid this, since a real
VRAM-to-TT migration already marks non-fault-mode VMs evicted via
xe_bo_move_notify() -> xe_bo_trigger_rebind().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-tip-v3=
-0-dba2e94b3d37@intel.com?part=3D3
