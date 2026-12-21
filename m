Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D0F606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0PNdciq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66B0710EEA7;
	Mon, 21 Dec 2026 20:29:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98C2110EEA9
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:29:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1CC3F60E1D;
 Mon, 21 Dec 2026 20:29:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49B31F000D9;
 Mon, 21 Dec 2026 20:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797884965;
 bh=wRY57/lTf/+uOLX/+EOOSSoq67zkYqBwhLJ9nbKR+Nc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=I0PNdciqR8eeu9fTX0JJHGZcjq+NDcNVwW8WGKWQeBwq6ov6gR4yAP0+CdTaLNlmc
 jcOXRqE8LatxbhwYeqlLgoT3Nd5uR+DJiGtGXQea6+FTB442mcnH3sh0bVHrLYPdfY
 UA9sXEmFjyKrnjXgdhz1o5EqL1uKoNRlV5g5AfegepsfsmHANjApJBLxrqr1dEzFWh
 yHtaC3dIzz0iJciqc4bVy45SFG48Xt9U8nEyUYjyA7JHFR7YVtwdtv6+gzx2oPVI0d
 3M44g9G3Qzw5I589tiN0KbtB94Ps6lpd5FceFMo7eJZOLQaTlAAenQA/C2fkWZjVaN
 T6Z2gN/GJdRtw==
Message-ID: <sashiko-outbox-283252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
To: "Umesh Nerlige Ramappa" <umesh.nerlige.ramappa@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261221191431.2636020-6-umesh.nerlige.ramappa@intel.com>
References: <20261221191431.2636020-4-umesh.nerlige.ramappa@intel.com>
 <20261221191431.2636020-6-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:29:25 +0000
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
- [Medium] drm/xe/eu_stall: close() zeroes XEHPC_EUSTALL_BASE and unpins
  BO without drain
--

commit f8767184648211e533efef351fb1a55b8e8564f0
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Don't clear the buffer address when disabling EU stall

This commit stops clearing the EU stall buffer base address in
XEHPC_EUSTALL_BASE during disable and instead clears it during close(),
moving runtime PM and forcewake acquisition to stream init and release
to stream cleanup.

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
Can xe_eu_stall_stream_cleanup() still clear XEHPC_EUSTALL_BASE and unpin
stream->bo while EU stall memory writes are in progress?

xe_eu_stall_disable_locked() clears XEHPC_EUSTALL_BASE_ENABLE_SAMPLING
and cancels buf_poll_work without draining in-flight hardware writes.
When userspace closes an enabled fd directly, cleanup immediately zeroes
XEHPC_EUSTALL_BASE and unpins stream->bo in xe_eu_stall_data_buf_destroy().

That leaves the same window where in-progress writes can error or hit
unmapped and freed backing pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221191431.2636=
020-4-umesh.nerlige.ramappa@intel.com?part=3D2
