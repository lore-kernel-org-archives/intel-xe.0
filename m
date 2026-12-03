Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BEA606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJ2sVmiL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3F891128C9;
	Thu,  3 Dec 2026 13:51:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A17B1128C9
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 13:51:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45C7E4182E;
 Thu,  3 Dec 2026 13:51:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A391F00896;
 Thu,  3 Dec 2026 13:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796305892;
 bh=5qPm1T6biK+bNuZ7yX1mbO7XtuXsvIdq/gao2GbVDMA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eJ2sVmiL7VsEKvG+lorW20zLM0eo8Xk9CC3WmEzg5Kb+IikUPNYjfj6l865Kuvzlo
 oLZPGhwSS9Hxn7lfXzg+u8PMUsYDD3nYl/YXHPlvJyxfFNLL6FTz3NBT4bePVTEcNc
 L+EfvuRODaP3LbsOxle0zxDxJ/JtnhrU/2cSX4+1RGrewgBawqcvvuxlEBEDLAuw0/
 NLDx0Ba9WqJdenKD15t3SOVEorEYxiy74Jc7I0SA/nV5pyXdylXry06jLNlpJ4KKng
 sxW0Uz34Yd9sE4ExJyfQ7AMsY7I4ryX2L48SJg6rglYgh+D50BOXHEgxnae6rfJiVM
 I2/8eXuopAmkg==
Message-ID: <sashiko-outbox-247893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] drm/xe/Makefile: remove unused variable
To: =?utf-8?b?TWljaGHFgiBHcnplbGFr?= <michal.grzelak@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261203133819.1425896-2-michal.grzelak@linux.intel.com>
References: <20261203133819.1425896-1-michal.grzelak@linux.intel.com>
 <20261203133819.1425896-2-michal.grzelak@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:51:31 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: removing hostprogs breaks xe_gen_wa_oob build and clean
--

commit 20689790aba8751d4b9f180036b57b8f71aa6c14
Author: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>

drm/xe/Makefile: remove unused variable

This commit removes the hostprogs :=3D xe_gen_wa_oob assignment from
drivers/gpu/drm/xe/Makefile.

> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 31955c9277b2b..61fdae5fe064a 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -13,7 +13,6 @@ subdir-ccflags-y +=3D -I$(obj) -I$(src)
> =20
>  # generated sources
> =20
> -hostprogs :=3D xe_gen_wa_oob
>  generated_oob :=3D $(obj)/generated/xe_wa_oob.c $(obj)/generated/xe_wa_o=
ob.h
>  quiet_cmd_wa_oob =3D GEN     $(notdir $(generated_oob))
>        cmd_wa_oob =3D mkdir -p $(@D); $(obj)/xe_gen_wa_oob $(src)/xe_wa_o=
ob.rules $(generated_oob)

[Severity: High]
Does removing hostprogs break building $(obj)/xe_gen_wa_oob?

hostprogs is used by scripts/Makefile.build to include
scripts/Makefile.host, which defines the rule to compile xe_gen_wa_oob
from xe_gen_wa_oob.c.  Without it, clean builds of the xe driver fail
because the generated_oob rules require $(obj)/xe_gen_wa_oob.

scripts/Makefile.clean also uses hostprogs, so make clean stops removing
xe_gen_wa_oob as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203133819.1425=
896-1-michal.grzelak@linux.intel.com?part=3D1
