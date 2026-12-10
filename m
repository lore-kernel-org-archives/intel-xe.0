Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C88606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxMz4Vlk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27B5C112A94;
	Thu, 10 Dec 2026 12:24:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DE3110E411
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:24:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ED6FA40307;
 Thu, 10 Dec 2026 12:24:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC191F0092B;
 Thu, 10 Dec 2026 12:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796905489;
 bh=S8NzFtSshxMyL8jkW2ty8U/HmIQPB/C8RN08FifOd9Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DxMz4Vlk54cfRIUEhOGJs4iWtWO5ea83kkPzq95zX7y4gI4j9mK7ZUUICA4v7jQ/r
 IZyjbHYezXmjet0IHth8QGt+qtu75xrNnDu5T9XCb0McnmjBgluQl0PHvUDE5pZ4PU
 nRktxYHPGp4TrTPK5/7QvvWdMgiLf4DLK4SLQwKyO90vcSQJIqFAbO1F+JkexoBV5h
 kNJanR9HunIcVBmPAcPqzopbTjMC44verdqdtqYXZ4eTKn/Zfs5K7d5vN5xmOizowg
 C6I4q8yApF1nf9A0jShByrQ8cWlMYF3+uoV2NZuUcJ2I3oAlXUlssfjXGrhPtyALfA
 N9f5DUmuyzfYg==
Message-ID: <sashiko-outbox-261030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210120331.3741808-10-himal.prasad.ghimiray@intel.com>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-10-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:24:49 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/oa: xe_oa_disable_preempt_timeslice() clobbers saved
  values with 0
- [Low] drm/xe/oa: missing Fixes trailer referencing commit 406d058dc323
--

commit a08267973facf151a3229a9ddc598d45bd66a915
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

> drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
>
> When an OA stream with DRM_XE_OA_PROPERTY_NO_PREEMPT is disabled, the
> exec queue's timeslice and preempt timeout are restored from the engine
> class. A non-LR exec queue has its preempt timeout clamped below its job
> timeout at creation, so this overwrites the clamped value and lets the
> context hold off other queues' jobs until their TDR fires.
>
> Save the exec queue's own values before disabling preemption and
> timeslicing, and restore those instead.
>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

[Severity: Low]
This fixes a bug introduced by commit 406d058dc323 ("drm/xe/oa/uapi: Allow
preemption to be disabled on the stream exec queue").  Should this include:

  Fixes: 406d058dc323 ("drm/xe/oa/uapi: Allow preemption to be disabled on =
the stream exec queue")

> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
> index 2b88f3fa210d9..5eaf6fb0ad725 100644
> --- a/drivers/gpu/drm/xe/xe_oa.c
> +++ b/drivers/gpu/drm/xe/xe_oa.c

[ ... ]

> @@ -1614,6 +1614,10 @@ static int xe_oa_disable_preempt_timeslice(struct =
xe_oa_stream *stream)
>  	struct xe_exec_queue *q =3D stream->exec_q;
>  	int ret;
> =20
> +	/* Restore the queue's own values, which may differ from the engine cla=
ss */
> +	stream->saved_timeslice_us =3D q->sched_props.timeslice_us;
> +	stream->saved_preempt_timeout_us =3D q->sched_props.preempt_timeout_us;
> +
>  	/* Setting values to 0 will disable timeslice and preempt_timeout */
>  	ret =3D q->ops->set_timeslice(q, 0);
>  	if (ret)

[Severity: Medium]
Can this overwrite saved_timeslice_us and saved_preempt_timeout_us with 0
after a failed restore?

If xe_oa_enable_preempt_timeslice() fails with -ENOMEM in GuC submission,
q->sched_props stays 0, yet xe_oa_disable_locked() still clears
stream->enabled.  The next enable ioctl then re-enters
xe_oa_disable_preempt_timeslice() and saves 0 over the original values.

Once clobbered, every later disable and stream close restores 0, leaving
timeslicing or preemption permanently disabled on stream->exec_q.  Saving
the queue's original values once in xe_oa_stream_init() would avoid
overwriting them across retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210120331.3741=
808-8-himal.prasad.ghimiray@intel.com?part=3D2
