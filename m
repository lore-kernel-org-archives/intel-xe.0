Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BA0606A31C
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 21:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxZld1x6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 066F710F62F;
	Mon,  7 Dec 2026 21:11:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7BAE10E4DB;
 Mon,  7 Dec 2026 21:10:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 90FDE44639;
 Mon,  7 Dec 2026 21:10:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FF21F00936;
 Mon,  7 Dec 2026 21:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796677856;
 bh=ica0Jo/c3/qYzcVLUG/W1COSJWnmm25SwwHjpuTkG9M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IxZld1x6u/u4UYYmSiEbRG0tMWvn5Mnmx1GiSQeXQOM8UwlohoJJEJ2Rf6Gl0lsdt
 vgcYgaSPfOEmbazNGdRnpPCHS8knqjwr/kEqiZ3leO7TzoBaVkF4CUxXxmDaVR0MPI
 AYwbYzheua4Xf/sN5fbf/QeGOzPCSsj+poBuofJC1mX6OgpRjI97IXOV4LOH4NtSMS
 iBPGzScDgn+WGRWIBBYc7n4EsPo5rnFiah1e6/4slk4nhACWfj9Tx2Y1PeA8NVnRal
 Y/y7y/ZBg0eXNRpc6b8+WoblTCGfbCc43xm2RPLtK5vCSfZU8PNp6IKMujx83UXED3
 +xCHgtWAFjanQ==
Message-ID: <sashiko-outbox-255119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/13] drm/xe/display: Distinguish failed system
 suspend recovery
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-5-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-5-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:10:56 +0000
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
- [Medium] drm/xe/display: unaddressed v1 maintainer request against
  suspend_failed
--

commit 65d0d89daf8cc429ecb2cc4199c8d59a1762ff91
Author: Imre Deak <imre.deak@intel.com>

drm/xe/display: Distinguish failed system suspend recovery

This commit adds a suspend_failed parameter to xe_display_pm_resume() so
the failed-suspend recovery path in xe_device_suspend() is distinguished
from normal system resume.

> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe=
/display/xe_display.c
> index 6a179d0683e50..0f35105b7d29c 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -283,7 +283,12 @@ void xe_display_pm_resume_early(struct xe_device *xe)
>  	intel_display_driver_pm_resume_early(display);
>  }
> =20
> -void xe_display_pm_resume(struct xe_device *xe)
> +/*
> + * FIXME: Disable display-only interrupts at the end of xe_display_pm_su=
spend()
> + * and reinitialize them here, including failed-suspend recovery. That w=
ould
> + * remove the need to distinguish recovery without an interrupt reset.
> + */
> +void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
>  {
>  	struct intel_display *display =3D xe->display;

[Severity: Medium]
As reported by Jani Nikula on v1 [1], display suspend/resume interrupt
handling should stay uniform between i915 and xe rather than introducing
an xe-specific suspend_failed flag.

Deferring display-only interrupt teardown forces commit
"drm/i915/ddi_mgr: Handle DDI pool system suspend and resume" to carry
the xe-only suspend_failed parameter into shared intel_ddi_mgr_resume(),
where i915 always passes false.

Can xe_display_pm_suspend() disable display-only interrupts and
xe_display_pm_resume() reinitialize them so both drivers share the same
resume interface?

[1] https://lore.kernel.org/r/6c6693b410e6ea3ff65cc30fb4f373c9301bcc1e@inte=
l.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D4
