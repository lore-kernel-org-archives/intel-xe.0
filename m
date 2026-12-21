Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F3E606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3oqEjny
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FDCA10E881;
	Mon, 21 Dec 2026 08:35:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB3F110E881
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:35:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B90361B62;
 Mon, 21 Dec 2026 08:35:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C219E1F000D9;
 Mon, 21 Dec 2026 08:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797842130;
 bh=WNE7Sz52Z8MmyZW7KTSBE6ZOyiZIMXOxhZNjKO+UUBw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=C3oqEjnye13E03Q8GSwxRB2SE8VdoYWHrmOCXPrmdtX6feONDd8WAmRfaCUD71h9K
 kmxKrrwCDPnP2ohytvbBi5ryyPUKUT32fuMCMOvGxYk1sJBUBP33PNht5bdvptvlKN
 SsHHub1DdxCTjh2+baJs/8hl1C/BTfFfjTiNhLiH0UxoRvDXNBSnQ6W39z6KUK70bP
 ncAZ+GQ0SfLQua5YiiEjgtL3dHU8mO24LQes27cSfPJd0F7ZfZ6clNmroDqJKViQjn
 8uEEiyQyiB/rgPfIJGqaj6HVfs+UC2mgk1rAYVWXqQitUSww3+c7Ci9RR7PMXhfUo/
 3Y5rzsALutVKQ==
Message-ID: <sashiko-outbox-281224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] drm/xe/eu_stall: Apply and revert WA 14027054324
 in open and close
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <ee3f376ca651e2ef46d27e43a9cd9f9b8a874ac6.1797839857.git.harish.chegondi@intel.com>
References: <cover.1797839857.git.harish.chegondi@intel.com>
 <ee3f376ca651e2ef46d27e43a9cd9f9b8a874ac6.1797839857.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:35:30 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/eu_stall: missing write drain before WA revert and BO
  free in close()
- [Medium] drm/xe/eu_stall: xe_eu_stall_stream_enable() skips WAs after
  reset/resume
--

commit b0d10856d10e6023916946cff9ace3699673ba65
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Apply and revert WA 14027054324 in open and close

This commit moves the application and reversion of WA 14027054324 from
xe_eu_stall_stream_enable() and xe_eu_stall_disable_locked() into
xe_eu_stall_stream_init() and xe_eu_stall_stream_cleanup() alongside WA
22016596838.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index 59040a3655686..dcc85b99930a1 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -694,16 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_st=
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
> -			return ret;
> -		}
> -	}
>  	for_each_dss_steering(xecore, gt, group, instance) {
>  		write_ptr_reg =3D xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, gro=
up, instance);
>  		/* Clear any drop bits set and not cleared in the previous session. */

[Severity: Medium]
Can EU stall sampling run without WA 14027054324 or WA 22016596838 after
a GT reset or system suspend/resume while the stream fd stays open?

A GT reset or xe_gt_resume() runs do_gt_restart(), which wipes
ROW_CHICKEN2 and reloads uC firmware without restoring active EU stall
workarounds.

Reset recovery via disable and enable ioctls on the same fd re-enters
xe_eu_stall_stream_enable(), which clears stream->reset_detected without
re-applying the workarounds.  Sampling then runs without them, and
close() later sends an unpaired REQ_EUSTALL_DISABLE to the reset firmware.

[ ... ]

> @@ -896,9 +916,7 @@ static void xe_eu_stall_stream_cleanup(struct xe_eu_s=
tall_data_stream *stream)
> =20
>  	xe_eu_stall_disable_locked(stream);
>  	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
> -	if (XE_GT_WA(gt, 22016596838))
> -		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> -					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
> +	xe_eu_stall_revert_was(gt);
> =20
>  	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>  	xe_pm_runtime_put(gt_to_xe(gt));

[Severity: Medium]
Can xe_eu_stall_stream_cleanup() revert WA 14027054324, zero
XEHPC_EUSTALL_BASE, and unpin stream->bo while EU stall writes are still
in flight?

xe_eu_stall_disable_locked() clears XEHPC_EUSTALL_BASE_ENABLE_SAMPLING
and cancels buf_poll_work, but does not wait for pending hardware DMA
writes to drain.

If userspace closes an enabled fd directly or right after disabling it,
close() tears down the register, workaround, forcewake, and buffer
immediately, risking memory write errors or DMA writes to stream->bo
after it is unpinned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797839857.gi=
t.harish.chegondi@intel.com?part=3D4
