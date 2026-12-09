Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9FC606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MohCNc+/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8B0A10E18B;
	Wed,  9 Dec 2026 07:25:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD9B110FFC6
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:24:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B57FD618B6;
 Wed,  9 Dec 2026 07:24:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFD71F0092B;
 Wed,  9 Dec 2026 07:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796801093;
 bh=wPiYQLP/bhAuH1On6QaH7QXjkio0N8K8YM7Z4ZwsNQ0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MohCNc+/n31fIOQIhKNcl2YRU0qeL5hoc1UDCdlTfuNuiIuq2gOt1JPVVxtvEI1sx
 TT+e0sAHge/battzj4YveBw7jyHR677dnwnwG0YjXN3CknB16MkggWsSXEXpxOxNnN
 eXLdGc8OGgHUkOMIR4Xht4BHNtlubI3TLXmH1n0jU1Mz79lZ/7YkeF4PK1fOJ8M4sP
 uCyY7zYt3ACzRUY3mY9ffpqy0Ic9jQiIR6I4DkC/LC8Gt2CwpkGOagOjjqgA//Qvc4
 vkFe+ZTdSkMimuXIZLYWnBKgFor6tw7yswhSCgbrJKpSirgVayQDtLmjJOqSLMtGyt
 4WSFIJyXrYhXg==
Message-ID: <sashiko-outbox-258238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] drm/xe/mcr: Add a function for multicast
 Read-Modify-Write
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
References: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:24:53 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/mcr: xe_gt_mcr_multicast_rmw() returns void unlike
  xe_mmio_rmw32()
--

commit 021cf0db95aca6e45c5c4177eaacb172765b7104
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/mcr: Add a function for multicast Read-Modify-Write

This commit adds xe_gt_mcr_multicast_rmw() to read a non-terminated MCR
register instance, update its bits, and write the result back to all
instances while holding the MCR lock.

> diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mc=
r.c
> index 1949bf7d370ac..ff25869226563 100644
> --- a/drivers/gpu/drm/xe/xe_gt_mcr.c
> +++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
> @@ -894,6 +894,43 @@ void xe_gt_mcr_multicast_write(struct xe_gt *gt, str=
uct xe_reg_mcr reg_mcr,
>  	mcr_unlock(gt);
>  }
> =20
[ ... ]
> +void xe_gt_mcr_multicast_rmw(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
> +			     u32 clr, u32 set)
> +{
> +	const struct xe_reg reg =3D to_xe_reg(reg_mcr);
> +	u8 group, instance;
> +	bool steer;
> +	u32 val;
> +
> +	xe_gt_assert(gt, !IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	steer =3D xe_gt_mcr_get_nonterminated_steering(gt, reg_mcr,
> +						     &group, &instance);
> +	mcr_lock(gt);
> +	if (steer)
> +		val =3D rw_with_mcr_steering(gt, reg_mcr, MCR_OP_READ,
> +					   group, instance, 0);
> +	else
> +		val =3D xe_mmio_read32(&gt->mmio, reg);
> +	val =3D (val & ~clr) | set;
> +	xe_mmio_write32(&gt->mmio, reg, val);
> +	mcr_unlock(gt);
> +}

[Severity: Low]
Should xe_gt_mcr_multicast_rmw() return the previous u32 register value
instead of void?

xe_mmio_rmw32() and i915's intel_gt_mcr_multicast_rmw() both return the
unmodified value read before the write.  Preserving and returning the old
value here has no extra hardware cost and avoids forcing future callers that
need the prior value under mcr_lock() to change the signature or do a
separate unlocked read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4e8b63b35b64c226ca7=
057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com?part=3D1
