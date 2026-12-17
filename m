Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CF6606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 14:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDaxaOiY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D215610E052;
	Thu, 17 Dec 2026 14:12:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E85D10E59B
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 14:12:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9663360F0F;
 Thu, 17 Dec 2026 14:12:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5C91F01565;
 Thu, 17 Dec 2026 14:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797516773;
 bh=kizMIPvsAxYmzaskyqdEjTe1Nm0htXt+C0knCL0swQY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nDaxaOiYu6i5BUy50ivCfel9A52mmys00qPeiksA13ULi5CIv5duL8ZEWfX+znw5F
 U3g0b/H8i5OdF2DDuk8ozw7+wSCR7uKlbc7E4tiSsZI2PxnalUB9tbhw6C51Sga3Js
 FvHbvhPIOD8rr3KO758uBgqRNacS6YMuDQmWKQbCrbz8q3wj7V2lxxZj5P1/5zitOz
 dAbn5PxanHMQ+pzVUzbPZT91p3A0t5yERm3Tgyo7faTQrrrOXlUOfclgqlO+s2qRtH
 GDVRwGj1LMU71ifDlbLCHFgSpJNM9y44bMl6KG6PGs596mDla1cjMQNStg3OyoE83C
 2BD2hgVlSMKZw==
Message-ID: <sashiko-outbox-275453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: "Matthew Auld" <matthew.auld@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217-drm-tip-v2-3-4a3602c36d82@intel.com>
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
 <20261217-drm-tip-v2-3-4a3602c36d82@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:12:52 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: multi-op VM_BIND unwind drops pre-existing sticky TT
  prefetch
--

commit 9358c31db9e6f372a690d7422a322e97bcd97002
Author: Matthew Auld <matthew.auld@intel.com>

drm/xe/vm: make PREFETCH to TT sticky

This commit switches XE_PL_TT prefetches in op_lock_and_prep() to use
xe_bo_migrate_tt_sticky() with a new XE_BO_STICKY_TT_PREFETCH flag so
prefetched BOs stay in system memory across validations, and unwinds
newly set prefetch stickiness if the VM_BIND fails or retries.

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
Can a failed multi-op VM_BIND drop a BO's pre-existing
XE_BO_STICKY_TT_PREFETCH bit here?

If a BO already has XE_BO_STICKY_TT_PREFETCH set, a VRAM prefetch op
calls xe_bo_migrate() and clears bo->sticky_tt before the transaction
commits.  A later TT prefetch op in the same VM_BIND then sees
had_sticky as false and sets XE_VMA_OP_PREFETCH_STICKY_TT.

When a subsequent op or ops_execute() fails,
vm_bind_ioctl_ops_unwind_prefetch() calls xe_bo_reset_sticky_placement(),
stripping the pre-existing sticky bit and marking non-fault-mode GPUVM
bindings evicted so the next submission moves the BO back to VRAM.

Even without a second TT prefetch op, the non-TT prefetch clears
bo->sticky_tt eagerly without restoring it if the VM_BIND fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-tip-v2=
-0-4a3602c36d82@intel.com?part=3D3
