Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA14606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 15:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXm8BMB9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12EBC11208C;
	Tue, 15 Dec 2026 15:50:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 242DF10ED2A;
 Tue, 15 Dec 2026 15:49:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 57ADD61179;
 Tue, 15 Dec 2026 15:49:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C2A1F00936;
 Tue, 15 Dec 2026 15:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797349749;
 bh=k2K4f/3m7+IV07Daloje9A9QdEFMpNHHnHEmLnqDaDI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EXm8BMB9SDxcj5CX45jdcu4+s+3x73j4bWN1HTR6F1xRV83VH44J4nOuqjKqP2Jze
 J3yFi2FcfjAtt7pEH21TcDlGQUv58VyqnXNF9sEvPtRgHEzSx71yxjFZ5jjy87QH+f
 OzYb/UxwMnoTl4RsR50wEp9aRO9KHPmN4sy3elrI8ty3NWiHuqblBkm/iO6Zm457//
 j9kErCRWxBU2zOoYU0chceuKFrBhnvEbpi8+dEWxk0g7ytudmzEDkZ/d3lpcx0ugDV
 YfBdwNdKxvA1KWn/nruksYxT6UHvcqFdGqYrtssRz9d+ILyt/YrCF/ZcAZo3hyzGzf
 qBYekr3P+XQ6A==
Message-ID: <sashiko-outbox-271007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] drm/i915: Call
 intel_display_driver_mmio_suspend_late() during system suspend
To: "Ville Syrjala" <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:49:08 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915: intel_display_driver_mmio_suspend_late() runs on
  suspend failure
--

commit 5f7e7b2fb964ed53c7fa880f79ea6a16325b5232
Author: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

drm/i915: Call intel_display_driver_mmio_suspend_late() during system suspe=
nd

This commit adds a call to intel_display_driver_mmio_suspend_late() in
i915_drm_suspend_late() to align system suspend with runtime suspend.

> diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i9=
15_driver.c
> index 017871b9aaa2d..0fbde92b5eaf2 100644
> --- a/drivers/gpu/drm/i915/i915_driver.c
> +++ b/drivers/gpu/drm/i915/i915_driver.c
> @@ -1137,6 +1137,8 @@ static int i915_drm_suspend_late(struct drm_device =
*dev, bool hibernation)
>  	if (!dev_priv->uncore.user_forcewake_count)
>  		intel_runtime_pm_driver_release(rpm);
> =20
> +	intel_display_driver_mmio_suspend_late(display);
> +
>  	return ret;
>  }

[Severity: Low]
Should intel_display_driver_mmio_suspend_late() be skipped when
vlv_suspend_complete() fails?

When vlv_suspend_complete() returns an error, i915_drm_suspend_late()
rolls back display suspend via intel_display_driver_pm_resume_early()
but still falls through here.  Because suspend is aborted, the paired
intel_display_driver_mmio_resume_early() does not run.

If an unclaimed access is latched, intel_de_arm_unclaimed_mmio_detection()
logs a misleading suspend error, enables oneshot reporting, and clears
display->mmio.unclaimed_mmio_check despite the rollback.  By contrast,
i915_pm_runtime_suspend() returns early on failure and skips this call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215153745.1350=
1-1-ville.syrjala@linux.intel.com?part=3D1
