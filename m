Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E858F606A323
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es2lCyVe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD5E010ECF4;
	Wed,  9 Dec 2026 23:39:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7D4C10E26A
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:39:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A087A447C6;
 Wed,  9 Dec 2026 23:39:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715A91F00936;
 Wed,  9 Dec 2026 23:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796859548;
 bh=UzOY1kD4/0cwfrol72Pyoaor431Z09MrJTqFOECwT7A=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Es2lCyVeyq6oBxIpzf7QO+eKFAkO2ds6ckeRApYriMb00ryTJot7lOkYcJucgTVCj
 iWejs0nVjs6rd4z8cMPojW/UcEGS6Apir80VfyBmF/h6uAcKglv8dyXWRzeddX1qju
 91pxKS1orTgxZ9W2CSgHy2y7wxEumf4NfwE5TI3rNl89pAX/VP29h+1/lKAyYMRBF/
 QRXSIdkRSOlK7Vx/TuzDvvn6HoFkICmAbljKnAR1mTKWUB4lTOKfiBnJ8i0C+CYXKv
 ZKz9l8g7A6m8cZ7Dvi1Q5t0r0euPTCQyjzU9Ty7b/2OO+r3bw9CGMCqjnRATVYWk5m
 pUfhH5PqogvlA==
Message-ID: <sashiko-outbox-259866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] drm/xe/eu_stall: Disable TDL clk gating during
 EU stall sampling
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <0e376431800ddf6cfe6f6072ffae2606dd82ee3d.1796858140.git.harish.chegondi@intel.com>
References: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
 <0e376431800ddf6cfe6f6072ffae2606dd82ee3d.1796858140.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 23:39:08 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/eu_stall: toggle_tdl_clk_gating() runs unguarded after
  unplug on close
- [Medium] drm/xe/eu_stall: TDL clk gating lost across reset/PM when set
  at open/close
- [Medium] drm/xe/eu_stall: toggle_tdl_clk_gating() ignores forcewake
  failure on open
--

commit a47d10ed92c785766403efdd63e2ff7dce389c5f
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Disable TDL clk gating during EU stall sampling

This patch adds a helper to toggle TDLUNIT_CLKGATE_DIS in
SUBSLICE_UNIT_LEVEL_CLKGATE2 and calls it when opening and closing an EU
stall sampling stream.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index c918fe3851c47..c728f8f4f25ed 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c

[ ... ]

> @@ -686,6 +689,21 @@ static int xe_eu_stall_data_buf_alloc(struct xe_eu_s=
tall_data_stream *stream,
>  	return 0;
>  }
> =20
> +static void toggle_tdl_clk_gating(struct xe_gt *gt, bool enable)
> +{
> +	guard(xe_pm_runtime)(gt_to_xe(gt));
> +	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_RENDER);
> +	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FW_RENDER)) {
> +		xe_gt_err(gt, "Failed to acquire render forcewake.\n");
> +		return;
> +	}
> +
> +	if (enable)
> +		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKG=
ATE_DIS, 0);
> +	else
> +		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, 0, TDLUNIT_C=
LKGATE_DIS);
> +}

[Severity: Medium]
Can TDLUNIT_CLKGATE_DIS be lost before EU stall sampling is enabled?

toggle_tdl_clk_gating() sets TDLUNIT_CLKGATE_DIS at open time and immediate=
ly
releases both runtime PM and XE_FW_RENDER forcewake.  Because
SUBSLICE_UNIT_LEVEL_CLKGATE2 is not tracked in gt->reg_sr, a GT reset, RC6,
or runtime suspend before xe_eu_stall_stream_enable() (or between disable a=
nd
re-enable on the same fd) clears the bit, so sampling runs with TDL clock
gating still enabled.

Toggling the bit at open and close also leaves TDL clock gating disabled
while the stream fd is idle.  On close, calling toggle_tdl_clk_gating() rig=
ht
after xe_eu_stall_disable_locked() drops runtime PM and synchronous
XE_FW_RENDER forcewake adds a redundant wake/sleep cycle.

Updating SUBSLICE_UNIT_LEVEL_CLKGATE2 in xe_eu_stall_stream_enable() and
xe_eu_stall_disable_locked(), where runtime PM and XE_FW_RENDER forcewake a=
re
already held alongside the other EU stall workarounds, would avoid these
issues.

[ ... ]

> @@ -928,6 +946,7 @@ static int xe_eu_stall_stream_close(struct inode *ino=
de, struct file *file)
>  	xe_eu_stall_disable_locked(stream);
>  	xe_eu_stall_data_buf_destroy(stream);
>  	xe_eu_stall_stream_free(stream);
> +	toggle_tdl_clk_gating(gt, ENABLE_TDL_CLK_GATING);
>  	mutex_unlock(&gt->eu_stall->stream_lock);

[Severity: High]
Is it safe to call toggle_tdl_clk_gating() here after PCI unbind or
hot-unplug?

An open stream fd only holds drm_dev_get(), which keeps struct xe_device
alive without blocking device removal.  On removal, xe_pci_remove() runs
drm_dev_unplug(), xe_device_force_wake_stop(), and xe_pm_fini(), and devres
unmaps xe->mmio.regs before userspace closes the fd.

Previously, a disabled or never-enabled stream returned early in
xe_eu_stall_disable_locked() without touching hardware.  Now
xe_eu_stall_stream_close() unconditionally calls toggle_tdl_clk_gating(),
invoking runtime PM, forcewake, and an MCR MMIO read-modify-write on an
unplugged device with unmapped MMIO.

Guarding the hardware access with drm_dev_enter()/drm_dev_exit() would
prevent touching the device after removal.

[ ... ]

> @@ -980,6 +999,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_=
device *dev,
>  		goto err_destroy;
>  	}
> =20
> +	toggle_tdl_clk_gating(gt, DISABLE_TDL_CLK_GATING);

[Severity: Medium]
Should a render forcewake failure fail stream open instead of being ignored?

toggle_tdl_clk_gating() returns void when acquiring XE_FW_RENDER forcewake
fails, and it is called after anon_inode_getfd() has already installed
stream_fd.  If forcewake times out, open still returns a valid fd to
userspace without disabling TDL clock gating.

Returning an error before anon_inode_getfd() (or moving the register update
into xe_eu_stall_stream_enable(), which already returns -ETIMEDOUT on
forcewake failure) would propagate the failure cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/f21b047f78b40ee8a44=
be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com?part=3D2
