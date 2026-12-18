Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1069606A32E
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTvWin0V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAFAE113A4A;
	Fri, 18 Dec 2026 19:43:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B05E113A4A
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:42:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4B35842AFC;
 Fri, 18 Dec 2026 19:42:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B85D1F000DE;
 Fri, 18 Dec 2026 19:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622979;
 bh=O3bTDw2Ge6XQOjTa1Cmel2zWbL4RTr4TPXHPvJKaZsI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jTvWin0V2hg3/iDMVTC0cR8PC+V0gqYZzylZTSuQb0J8TPhzv6KmfnB+mXa7imtBG
 jmPcRMlO3XbCcPZTC2WJfPQkDUgAP8gsxY+Gy9my3i7zmxYekpil1zkungbymYsfzY
 97Z+SFzPxo+Vi31dsiRDBRHRWE5MMF9OhG60oirj4iRDBQCi4vBXoP0XFlE57HhXF0
 jgNIRYoC9+svLggnjGbJw2f0gwyr7Y8+hvUuASflaMqQHJ4KjB3yTGW3su1Ko2dld2
 MxUOtxPwqnOPTsl2w63sGOswitZ4i/ued8LOLHOIZdVS3ITLTfU5WZFCLG59pLulC+
 NYVOEhxzkMjyg==
Message-ID: <sashiko-outbox-278561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] drm/xe/eu_stall: After disable, poll write ptrs
 until they stop changing
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <79986f7ef794c3f5ba2a6f0c1d33e88ce1d74bec.1797621892.git.harish.chegondi@intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <79986f7ef794c3f5ba2a6f0c1d33e88ce1d74bec.1797621892.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:42:58 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe/eu_stall: unbounded msleep() loop under stream_lock on
  disable
- [Medium] drm/xe/eu_stall: missing reset check in
  xe_eu_stall_disable_locked()
- [Medium] drm/xe/eu_stall: missing pollin update and poll_wq wakeup on
  disable
- [Low] drm/xe/eu_stall: msleep(5) oversleeps in
  xe_eu_stall_disable_locked()
--

commit 2387889cb1720aa279167dc9275f2d575955071c
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: After disable, poll write ptrs until they stop changing

This commit extracts update_eu_stall_buf_write_pointers() from
eu_stall_data_buf_poll() and polls the EU stall write pointers in
xe_eu_stall_disable_locked() after disabling sampling until two consecutive
scans report the same data size.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index b6ef43b756239..b213b1d89fe4c 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c

[ ... ]

> @@ -885,6 +894,17 @@ static int xe_eu_stall_disable_locked(struct xe_eu_s=
tall_data_stream *stream)
>  	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENAB=
LE_SAMPLING, 0);
> =20
>  	cancel_delayed_work_sync(&stream->buf_poll_work);
> +	/*
> +	 * EU stall buffer write pointers can move even after EU stall
> +	 * is disabled if there are any writes in progress at the time
> +	 * of disable. Poll write pointers until they stop moving.
> +	 */
> +	data_size =3D update_eu_stall_buf_write_pointers(stream);

[Severity: Medium]
Should xe_eu_stall_disable_locked() check whether XEHPC_EUSTALL_BASE was
zeroed by a GT or engine reset, as eu_stall_data_buf_poll() does?

If a reset occurs before or during disable, the EU stall registers are zero=
ed
after buf_poll_work is cancelled.  xecore_buf->write is then updated to 0
while xecore_buf->read stays non-zero and stream->reset_detected stays fals=
e,
so a subsequent read() returns stale buffer data instead of -ENODEV.

> +	do {
> +		msleep(POLL_PERIOD_MS);

[Severity: Low]
Can this use xe_sleep_relaxed_ms(POLL_PERIOD_MS) instead of msleep()?

POLL_PERIOD_MS is 5 ms, where jiffies-based msleep() can oversleep to
10-20 ms on HZ=3D100/250 kernels on every disable and close while holding
gt->eu_stall->stream_lock.  xe_sleep_relaxed_ms() in xe_sleep.h already
switches to usleep_range() for delays of 20 ms or less.

> +		old_data_size =3D data_size;
> +		data_size =3D update_eu_stall_buf_write_pointers(stream);
> +	} while (old_data_size !=3D data_size);

[Severity: Medium]
Can this loop hang indefinitely if hardware write pointers do not stop
advancing after sampling is disabled?

Because msleep() is uninterruptible and there is no timeout or retry bound,=
 a
GPU hang or wedged GT can leave disable or close() stuck in D-state holding
gt->eu_stall->stream_lock, blocking other EU stall operations on the GT and
preventing xe_eu_stall_stream_cleanup() from releasing resources on close.

> =20
>  	return ret;
>  }

[Severity: Medium]
Does returning here without updating stream->pollin and waking
stream->poll_wq leave waiters stuck when post-disable writes arrive?

Since buf_poll_work has been cancelled, if stream->pollin was false before
disable and update_eu_stall_buf_write_pointers() captures new data, any
thread already sleeping in poll() or blocking read() stays blocked
indefinitely, and later poll() calls will not report EPOLLIN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797621892.gi=
t.harish.chegondi@intel.com?part=3D4
