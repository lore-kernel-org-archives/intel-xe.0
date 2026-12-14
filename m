Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C0E606A693
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLqAYToE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0041710F530;
	Mon, 14 Dec 2026 11:35:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4F6910F52E
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:35:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ABF5143A2A;
 Mon, 14 Dec 2026 11:35:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF5A1F01564;
 Mon, 14 Dec 2026 11:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797248131;
 bh=/2a3KwcFi2u6Jg6+Girr5F6jFc3Cy+P8VG7dYwdaP+M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BLqAYToEc0vz1Nwnay8q0QJnDV/cjGFOdAiPXRcfqEXSIJNnRAQ17YncGS0WSmmHH
 Kw1clMxQbVuxL17+PVcfPZMM3UMYBwH/ALyZNMPjbokUpjdyxz4XzdCVx+rBtEZ7gZ
 X1UkE83B1XuGHs8xgdwmNA9g3dTdH03MpFucSNJ43u4oCElceJyxTtmoHkjzkrEBq2
 fnTBqmpJjrLm/I58dkmufvHMovSsMDtD/3c/lDyBd1EaIUQ6HXLQljhLsOZ7NmfyU5
 o7avnCOQgCl/TqVGqDrowaXRjcemRMENtAglplANbjW/O+E1vbK0m5xlkDstDpybjo
 kfP4n10NaPgKw==
Message-ID: <sashiko-outbox-268447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214112718.4100250-11-himal.prasad.ghimiray@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-11-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:35:31 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/oa: failed sched_props restore leaves exec_q stuck at
  0 across streams
--

commit 82b83897081f78f5cdea36a01333cc03b036268f
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice

This commit saves an exec queue's timeslice and preempt timeout in
struct xe_oa_stream during stream initialization and restores those
saved values on disable instead of reverting to the engine class
defaults.

> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
> index 2b88f3fa210d9..081ff077ab455 100644
> --- a/drivers/gpu/drm/xe/xe_oa.c
> +++ b/drivers/gpu/drm/xe/xe_oa.c

[ ... ]

> @@ -1956,6 +1956,12 @@ static int xe_oa_stream_init(struct xe_oa_stream *=
stream,
>  	stream->periodic =3D param->period_exponent >=3D 0;
>  	stream->period_exponent =3D param->period_exponent;
>  	stream->no_preempt =3D param->no_preempt;
> +	if (stream->no_preempt) {
> +		/* Restored on disable, the queue's values may differ from the engine =
class */
> +		stream->saved_timeslice_us =3D stream->exec_q->sched_props.timeslice_u=
s;
> +		stream->saved_preempt_timeout_us =3D
> +			stream->exec_q->sched_props.preempt_timeout_us;
> +	}
>  	stream->wait_num_reports =3D param->wait_num_reports;
> =20
>  	stream->xef =3D xe_file_get(param->xef);

[Severity: Medium]
Can a failed restore still leave exec_q stuck with a 0 timeslice or
preempt timeout across streams?

guc_exec_queue_set_timeslice() and guc_exec_queue_set_preempt_timeout()
can fail with -ENOMEM without updating q->sched_props.  When that
happens in xe_oa_disable_locked(), it still clears stream->enabled, so
retrying disable or closing the stream skips restoration.

Because saved_timeslice_us and saved_preempt_timeout_us only live on
struct xe_oa_stream, freeing the stream permanently loses the queue's
original values.  Any later no-preempt stream on the same exec_q then
snapshots 0, letting it hold off other queues until their TDR fires.

Storing the original scheduling properties on struct xe_exec_queue
rather than struct xe_oa_stream would allow a later stream or retry to
recover them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112718.4100=
250-9-himal.prasad.ghimiray@intel.com?part=3D2
