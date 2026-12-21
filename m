Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF8D606A33F
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inuExadD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A32A710EDE1;
	Mon, 21 Dec 2026 08:35:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A63E610ED79
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:35:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6A10340A26;
 Mon, 21 Dec 2026 08:35:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C58B1F000D9;
 Mon, 21 Dec 2026 08:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797842125;
 bh=IJ/4ucSuKYnIaXpbfh5+upc+4jvTZGwYYJzLn+NvvzM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=inuExadDl9lGnedJDnJ+BS4BB35udvq0mzAB+MP183SUUu4IfkN0kZpxHOfkjGuW0
 IAst4VKPBs4iJ0kGA1aVCNOiTr+0qk58L0RCr+qmiuRKQu2g3ueBEzRb8r9ogZtNnV
 CyhQYhGSPnKQNsYa+DCU+i+F995zLMvVUs6EfHU5Wa7SaSv7ttQ+Y0+7HmpnUeRFkl
 zgkAqDvLEtTV/kE/xaO+9zHeaNVGWZEcKznSkzfYagCdEjpnQs6+f//c0MCA4esAOU
 QayJdU2OSWx5ZF4iZxL71fvkMVpUkMe2X8dfJ5YGtTmnu743/qzK91tXSYkTMmunZe
 VQ0fzjjvUWL9g==
Message-ID: <sashiko-outbox-281223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <9f14ede855f5b8c4266df777d8b3b7a4490473d6.1797839857.git.harish.chegondi@intel.com>
References: <cover.1797839857.git.harish.chegondi@intel.com>
 <9f14ede855f5b8c4266df777d8b3b7a4490473d6.1797839857.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:35:24 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: xe_eu_stall_stream_cleanup() clears BASE and frees BO
  without drain
--

commit 26ddf6312007eae6a2ccf85d02a034806b48ab55
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Don't clear the buffer address when disabling EU stall

This commit stops clearing the EU stall buffer base address in
xe_eu_stall_disable_locked() and moves the register clear, along with
runtime PM and forcewake management, to stream open and close.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index c918fe3851c47..b687d0168e968 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c

[ ... ]

> @@ -871,7 +875,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_st=
all_data_stream *stream)
> =20
>  	stream->enabled =3D false;
> =20
> -	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
> +	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENAB=
LE_SAMPLING, 0);
> =20
>  	cancel_delayed_work_sync(&stream->buf_poll_work);
> =20
> @@ -887,10 +891,21 @@ static int xe_eu_stall_disable_locked(struct xe_eu_=
stall_data_stream *stream)
>  			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware=
\n");
>  	}
> =20
> +	return ret;
> +}
> +
> +static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *s=
tream)
> +{
> +	struct xe_gt *gt =3D stream->gt;
> +
> +	xe_eu_stall_disable_locked(stream);
> +	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
> +
>  	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>  	xe_pm_runtime_put(gt_to_xe(gt));
> =20
> -	return ret;
> +	xe_eu_stall_data_buf_destroy(stream);
> +	xe_eu_stall_stream_free(stream);
>  }

[Severity: Medium]
Can in-flight EU stall writes still hit a zeroed XEHPC_EUSTALL_BASE or a
freed stream->bo during close()?

When userspace closes the stream fd while sampling is enabled,
xe_eu_stall_disable_locked() clears XEHPC_EUSTALL_BASE_ENABLE_SAMPLING
and cancels buf_poll_work without waiting for hardware writes to drain.

xe_eu_stall_stream_cleanup() then immediately zeroes XEHPC_EUSTALL_BASE
and calls xe_eu_stall_data_buf_destroy() to unpin and free stream->bo.
In-flight writes can still hit hardware write errors or DMA
write-after-free unless the driver drains them first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797839857.gi=
t.harish.chegondi@intel.com?part=3D2
