Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DCC606A32F
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtSOAXBu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C906113A4B;
	Fri, 18 Dec 2026 19:43:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF8A2113A4B
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:43:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0CA2E609EB;
 Fri, 18 Dec 2026 19:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F891F000DD;
 Fri, 18 Dec 2026 19:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622979;
 bh=k2diRKGUFpy0a8CnyCsaIBB3hkxfzBqQL1dUKX3Cg4Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PtSOAXBule7DpblDgFuZqUSO4QbbKdoSRV7ZH8ePh/DhyvtHyhNG+oIz8zOmWdVn8
 btkU3AK34ojkskmh8DDGAI9btwI/bxJ54nGq8wKtOsNZd9QnLlfuWG7G4mhKRbOgP6
 QWiN7/0XDZX1x8QpPlEPhUs7IFX5IZ/3V4G3R3L+F7gifCxkgnPkwzWxKSe8Vuc1dq
 PFIsn0Ud9PYFXbeznBM4hgT3J6CXrN044JcgkTUcXQ/N56+0UjmSAWnn9gb4Ro79hE
 wHgdNI+t0aH+/Z3JR3HQUUg0JQnD6nyFF1ZRWRliy54nxeGt3JZ0BszbdXHR+kHY+/
 pUNG/e+hVbZEQ==
Message-ID: <sashiko-outbox-278562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <72181cfa0f459a0f85086fb7ede1e93b1e1b84fe.1797621892.git.harish.chegondi@intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <72181cfa0f459a0f85086fb7ede1e93b1e1b84fe.1797621892.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:42:59 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: double-put forcewake and PM in
  xe_eu_stall_stream_enable()
- [Low] drm/xe: missing Fixes trailer for EU stall base-clear bug fix
--

commit c7471e6e5b4f7a8d9b009e432c56c1aca055763c
Author: Harish Chegondi <harish.chegondi@intel.com>

> drm/xe/eu_stall: Don't clear the buffer address when disabling EU stall
>
> Do not clear the EU stall data buffer base address when disabling
> EU stall sampling. There can be memory writes to the EU stall buffer
> in progress when EU stall is disabled. Clearing the buffer address in
> the register can cause any in progress memory writes to error.
>
> Instead clear the buffer address and size during close(). This would
> require forcewake and PM runtime to be released after the base address
> is cleared in close(). Similarly, acquire the forcewake and PM runtime
> in open() instead of when enabling EU stall sampling.
>
> Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>

[Severity: Low]
This fixes a bug where xe_eu_stall_disable_locked() cleared
XEHPC_EUSTALL_BASE while writes could still be in progress.  Should this
include:

  Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and dis=
able EU stall sampling")

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index c918fe3851c47..7cb5ed51c95f6 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -694,15 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_st=
all_data_stream *stream)
>  	u16 group, instance;
>  	int xecore, ret =3D 0;
> =20
> -	/* Take runtime pm ref and forcewake to disable RC6 */
> -	xe_pm_runtime_get(gt_to_xe(gt));
> -	stream->fw_ref =3D xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
> -	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
> -		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
> -		xe_pm_runtime_put(gt_to_xe(gt));
> -		return -ETIMEDOUT;
> -	}
> -
>  	if (XE_GT_WA(gt, 14027054324)) {
>  		/* Request the firmware to apply the workaround and wait for an ACK */
>  		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);

[Severity: Medium]
Does the WA 14027054324 timeout path in xe_eu_stall_stream_enable() still
release stream->fw_ref and runtime PM even though this function no longer
acquires them?

drivers/gpu/drm/xe/xe_eu_stall.c:xe_eu_stall_stream_enable() {
	...
		if (ret) {
			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
			xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
			xe_pm_runtime_put(gt_to_xe(gt));
			return ret;
		}
	...
}

If DRM_XE_OBSERVATION_IOCTL_ENABLE times out waiting for
ACK_EUSTALL_ENABLE, closing the fd later runs xe_eu_stall_stream_cleanup(),
writing XEHPC_EUSTALL_BASE without forcewake or runtime PM and
double-putting both references, underflowing domain->ref.

This regression is fixed later in the series by commit "drm/xe/eu_stall:
Apply and revert EU stall workarounds in open and close", so removing the
two put calls here keeps this commit bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797621892.gi=
t.harish.chegondi@intel.com?part=3D2
