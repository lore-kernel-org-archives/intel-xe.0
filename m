Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50857606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ongNIC9J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C2A2113A5F;
	Fri, 18 Dec 2026 19:43:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EF48113A51
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:43:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7733840303;
 Fri, 18 Dec 2026 19:43:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468241F000D9;
 Fri, 18 Dec 2026 19:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797623000;
 bh=L8cxyxgMpL4qPNwoDTqhQhUTijQUDUxc0mUiPC2ndvA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ongNIC9JdX/t48b4KkIvModpJ7JLhEsiqF3oOjWk3AMIPC58lqwsZn+XmMrYMMDNG
 JxuLX6h0esZzp3G6fiGFj+A3UpmHbwyuiFrHOZG+4IIuwQN4WpT+c5+8ES2ICacFeT
 rdm2IJPjThNun4wAq7qcSqZ7IPTacVqhZKETdZStShVKk9yROwf4eDtKBHquF6ZhW5
 HccYh8OI7ZNCc91ux640tmPgEiK3odzpx+uyGCNbEVywphqqi5wzFi8edqYGW2sSR8
 WIuUshZdNQrjRei6tubnxaXwYUbg1lAxIV/gQf09Dmw1JZjehWxLIjJ3DhdppAgYLy
 630JCHZUb3Psw==
Message-ID: <sashiko-outbox-278563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] drm/xe/eu_stall: Enable EU stall data read even if
 EU stall is disabled.
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <5edca9da4a6ba7047aa6fe585ead695082516a68.1797621892.git.harish.chegondi@intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <5edca9da4a6ba7047aa6fe585ead695082516a68.1797621892.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:43:19 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe/eu_stall: undetected reset on disable leaks
  uninitialized BO memory
- [Medium] drm/xe/eu_stall: non-blocking read on disabled stream skips
  HW ptr refresh
--

commit 153cd7580dcb409bccbd8ae03f702025b7d21a9e
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Enable EU stall data read even if EU stall is disabled.

This commit moves the stream->enabled check in xe_eu_stall_stream_read()
into the blocking branch so non-blocking reads are permitted after the EU
stall stream is disabled, and updates the comments and UAPI documentation.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index b213b1d89fe4c..5fbf16f827134 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c

[ ... ]

> @@ -621,12 +621,11 @@ static ssize_t xe_eu_stall_stream_read(struct file =
*file, char __user *buf,
>  	if (aligned_count =3D=3D 0)
>  		return -EINVAL;
> =20
> -	if (!stream->enabled) {
> -		xe_gt_dbg(gt, "EU stall data stream not enabled to read\n");
> -		return -EINVAL;
> -	}
> -
>  	if (!(file->f_flags & O_NONBLOCK)) {
> +		if (!stream->enabled) {
> +			xe_gt_dbg(gt, "EU stall data stream not enabled to read\n");
> +			return -EINVAL;
> +		}
>  		do {
>  			ret =3D wait_event_interruptible(stream->poll_wq, stream->pollin);
>  			if (ret)

[Severity: High]
Can a GT reset around disable cause a non-blocking read() on a disabled
stream to leak uninitialized system memory to userspace?

Reset detection only happens in eu_stall_data_buf_poll(), which checks
XEHPC_EUSTALL_BASE and sets stream->reset_detected.  Once
xe_eu_stall_disable_locked() cancels stream->buf_poll_work, a reset
before or during its msleep(POLL_PERIOD_MS) loop goes undetected.

update_eu_stall_buf_write_pointers() then reads 0 from the reset
XEHPC_EUSTALL_REPORT while xecore_buf->read stays non-zero, so
buf_data_size() wraps to almost the full buffer (nearly 512 KiB per
XeCore).

With non-blocking read() now permitted while !stream->enabled,
xe_eu_stall_stream_read_locked() skips the -ENODEV check and copies
unwritten stream->bo pages to userspace.  Because ttm_bo_type_kernel is
not zero-allocated, this discloses uninitialized system RAM.

Checking XEHPC_EUSTALL_BASE for reset in xe_eu_stall_disable_locked()
before updating write pointers would prevent this.

[Severity: Medium]
Does the non-blocking read path miss EU stall writes that complete after
xe_eu_stall_disable_locked() returns?

xe_eu_stall_disable_locked() cancels stream->buf_poll_work and stops
polling XEHPC_EUSTALL_REPORT as soon as two consecutive 5 ms samples
return the same data_size.

On the O_NONBLOCK path, xe_eu_stall_stream_read_locked() only reads up
to the cached xecore_buf->write and never calls
update_eu_stall_buf_write_pointers() (unlike xe_oa_read()).

Any hardware EU stall writes or overflow-drop bits latched after that
5 ms loop never update xecore_buf->write or stream->data_drop.mask, so
subsequent non-blocking reads permanently return -EAGAIN and lose that
data.

Refreshing hardware write pointers on disabled non-blocking reads would
capture late writes, provided it avoids polling before the stream has
ever been enabled and checks for GT resets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797621892.gi=
t.harish.chegondi@intel.com?part=3D5
