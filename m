Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546AC606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HytAzP6N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 186A310FB7D;
	Tue, 22 Dec 2026 17:01:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBA6B10FB7D
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:01:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A67BB40242;
 Tue, 22 Dec 2026 17:01:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774951F000D9;
 Tue, 22 Dec 2026 17:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797958892;
 bh=YK2gDV/TP3emRzkSA2fx+O2cDGKpn72ZGyMn1MQMOI4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HytAzP6NoCh9zTMnEQcDkLqY0buf9/0nU9mdqAVBe2hgJkFyuRZLozj9b5u5N+9qe
 mWGJAVyshySSvGSPJ9cFg3a80+3/8TfWrJALdtqPNXa3vSgP2ECn1qS1hWWzwIP80p
 PqOVTMVdCR62ANlgNB8rVw7cFdkgA3G9s1YZJMh8oLFKHZLvkt2d79Sz76md6xiEsa
 tTKQZgv29sjkPHDe5TIG/4+8eQ9lOQDoYxVFNPdQTjo49E9IUxSmSOy5oClYnVcZth
 tD7CXOlcrhczABLtfjxYIxZw2PQ09Q8wIwWvdRCqdDBR3h3Wl6EcHaMggI4mp1OJ5h
 hdOAvvw/CWlTw==
Message-ID: <sashiko-outbox-284659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/8] drm/xe/oa: Wait out the preemption hold-off when
 draining the stream
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222165518.2200388-14-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-14-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:01:32 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe/oa: u64 truncation in xe_oa_stream_drain()
  usecs_to_jiffies() call
- [Low] drm/xe/oa: signed long overflow computing timeout in
  xe_oa_stream_drain()
--

commit 3c37c9be33b7d5ffffc136a85a4bb761db748892
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe/oa: Wait out the preemption hold-off when draining the stream

This commit extends the timeout in xe_oa_stream_drain() by the exec
queue's preemption hold-off bound so that stream teardown waits for an
unstarted OA batch held off by preemption before TDR resolves it.

> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
> index 081ff077ab455..8045dd33f330e 100644
> --- a/drivers/gpu/drm/xe/xe_oa.c
> +++ b/drivers/gpu/drm/xe/xe_oa.c
> @@ -898,6 +898,8 @@ static void xe_oa_stream_drain(struct xe_oa_stream *s=
tream)
>  	 * queue to prevent that, the TDR of a killed kernel exec queue resets =
the GT.
>  	 */
>  	timeout =3D msecs_to_jiffies(q->sched_props.job_timeout_ms) + HZ;
> +	/* An unstarted batch may be held off by preemption before its TDR reso=
lves it */
> +	timeout +=3D usecs_to_jiffies(xe_exec_queue_preempt_hold_off_us(q));

[Severity: Low]
Can passing the u64 result of xe_exec_queue_preempt_hold_off_us() to
usecs_to_jiffies() truncate the hold-off?

xe_exec_queue_preempt_hold_off_us() widens preempt_us to u64 before
adding the 1s margin, while usecs_to_jiffies() takes an unsigned int.
With a raised CONFIG_DRM_XE_PREEMPT_TIMEOUT_MAX and preempt_timeout_us
near U32_MAX, the sum wraps to under 1s and teardown can run early.

Converting via msecs_to_jiffies(DIV_ROUND_UP_ULL(..., USEC_PER_MSEC))
or nsecs_to_jiffies() would preserve the upper bits.

>  	if (!dma_fence_wait_timeout(stream->last_fence, false, timeout))
>  		drm_err(&stream->oa->xe->drm, "Timed out waiting for OA batch\n");

[Severity: Low]
Can adding the hold-off to timeout overflow signed long?

Both msecs_to_jiffies() and usecs_to_jiffies() cap at MAX_JIFFY_OFFSET.
If both Kconfig timeout maximums are raised and sysfs configures large
job_timeout_ms and preempt_timeout_us values, MAX_JIFFY_OFFSET + HZ +
MAX_JIFFY_OFFSET wraps negative.

dma_fence_wait_timeout() then triggers WARN_ON(timeout < 0) and returns
-EINVAL immediately without waiting, which !dma_fence_wait_timeout(...)
treats as success without logging an error.  Clamping the sum to
MAX_JIFFY_OFFSET would prevent the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222165518.2200=
388-10-himal.prasad.ghimiray@intel.com?part=3D4
