Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB40606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7c7mQzx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41B9D113A4E;
	Fri, 18 Dec 2026 19:43:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52763113A4E
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:43:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3B7E243B71;
 Fri, 18 Dec 2026 19:43:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9F51F000D9;
 Fri, 18 Dec 2026 19:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797623029;
 bh=9mgb9CXO1fi+4x489WPfGoK61SC/ZX09x6iZVMD1wp8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=J7c7mQzx0MbsF2ctPLzU9NX6wfdzIOJrO2xev8C5VwJlh/6DfmDsbpAf/zR5tFioC
 rGj7sgTLl0MXlxXLiTZGCIFJyvIQ3ZGtc5Vj2X3BkHpK0KblDekfH5JMYmJQwHTvL2
 XWdxPYyDvMr1dKHGZMMIj1ipiWsq7wz/8MHSE7vQQrkPhNpIbQjWdl3FpXR5x7xMnK
 vTNyoIaeg5TZ3nLoZ0AJyjWFJTHOwI/BbLHY6Mu9TfwQuPc/J//WKRN6fIsxgOhqOR
 lsMUINFQ6qZ2pDyIPw3wZaV7EcX81s+BSap+3cIZpc+y5xQ8ARyHSHVzDhyo54PU4I
 KwY8erZi27Dnw==
Message-ID: <sashiko-outbox-278565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/xe/eu_stall: Apply and revert EU stall
 workarounds in open and close
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <ca300994ff0dda6555247a261b5ab3d8824f39d2.1797621892.git.harish.chegondi@intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <ca300994ff0dda6555247a261b5ab3d8824f39d2.1797621892.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:43:48 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/eu_stall: xe_eu_stall_stream_enable() skips WAs after
  reset/resume
- [Low] drm/xe/eu_stall: xe_eu_stall_stream_close() returns error
  ignored by VFS
- [Low] drm/xe/eu_stall: missing Fixes tag for commit a1e4e62ebc79
--

commit c2be81a7d015f5b71d1e0c6ef485458e36e4351c
Author: Harish Chegondi <harish.chegondi@intel.com>

> drm/xe/eu_stall: Apply and revert EU stall workarounds in open and close
>
> Apply the workarounds in open() instead of enable(). Revert the
> workarounds in close() instead of disable(). WA 14027054324 should
> be reverted only after all the EU stall data has been written to the
> memory buffer. Since EU stall data can be written to the memory buffer
> even after EU stall has been disabled, revert WA 14027054324 in close()
> Similarly, move WA 22016596838 to keep the workarounds together.
>
> Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>

[Severity: Low]
This fixes premature reversion of WA 14027054324 in disable().  Should
this include:

  Fixes: a1e4e62ebc79 ("drm/xe/eustall: Add WA 14027054324 support for grap=
hics IP 35.11")

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index 7cb5ed51c95f6..b6ef43b756239 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -694,22 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_st=
all_data_stream *stream)
>  	u16 group, instance;
>  	int xecore, ret =3D 0;
> =20
> -	if (XE_GT_WA(gt, 14027054324)) {
> -		/* Request the firmware to apply the workaround and wait for an ACK */
> -		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
> -		ret =3D xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
> -				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
> -		if (ret) {
> -			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\=
n");
> -			xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> -			xe_pm_runtime_put(gt_to_xe(gt));
> -			return ret;
> -		}
> -	}
> -	if (XE_GT_WA(gt, 22016596838))
> -		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> -					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
> -
>  	for_each_dss_steering(xecore, gt, group, instance) {

[Severity: Medium]
Will removing WA 14027054324 and WA 22016596838 from
xe_eu_stall_stream_enable() leave them unapplied after a GT reset or
system suspend/resume while the stream fd stays open?

When eu_stall_data_buf_poll() detects a reset and read() returns
-ENODEV, userspace can recover on the existing fd with
DRM_XE_OBSERVATION_IOCTL_DISABLE followed by
DRM_XE_OBSERVATION_IOCTL_ENABLE.  A full GT reset wipes GT MCR
registers such as ROW_CHICKEN2, and do_gt_restart() does not restore
DISABLE_DOP_GATING or WA 14027054324.  Because xe_eu_stall_apply_was()
now runs only in xe_eu_stall_stream_init(), EU stall sampling on the
re-enabled stream will run without the required workarounds.

[ ... ]

> @@ -898,6 +914,7 @@ static int xe_eu_stall_stream_cleanup(struct xe_eu_st=
all_data_stream *stream)
> =20
>  	xe_eu_stall_disable_locked(stream);
>  	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
> +	ret =3D xe_eu_stall_revert_was(gt);
> =20
>  	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>  	xe_pm_runtime_put(gt_to_xe(gt));

[Severity: Low]
Is there any point in propagating ret from xe_eu_stall_revert_was()
through xe_eu_stall_stream_cleanup() and xe_eu_stall_stream_close()?

xe_eu_stall_stream_close() is registered as fops_eu_stall.release, and
VFS __fput() ignores the return value of file->f_op->release(), so
-ETIMEDOUT from a firmware disable-ACK timeout is silently discarded
rather than reported to userspace as DRM_XE_OBSERVATION_IOCTL_DISABLE
previously did.  Also, xe_eu_stall_stream_enable() and
xe_eu_stall_disable_locked() now have dead int ret =3D 0 return paths
that can never be non-zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797621892.gi=
t.harish.chegondi@intel.com?part=3D3
