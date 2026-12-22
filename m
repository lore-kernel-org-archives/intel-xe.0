Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF07D606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbQbpffh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F4E710E576;
	Tue, 22 Dec 2026 15:44:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7AE510E9AA
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:44:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4FE7740669;
 Tue, 22 Dec 2026 15:44:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2212C1F000DA;
 Tue, 22 Dec 2026 15:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797954273;
 bh=rMXBBsY5sWP/Msuidk3iEywKgh39f19ddr0Ua/RCCYc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LbQbpffhfXbxXFK8pG5jo/iuOeBBEZfCm06a1H2eskoP6ILAyR1lu31xxq3AStMhq
 Y17qQmVbkIg7bMmre160WHZqSMe3IAwyw+5CF54by2sCHTbc+WD87m03GM3GgkPN/q
 YLD1d7b9WLNvHFwO0TU4i8ue8RhuUmhPPZrVWkpzbDEW2DfcDNlEEtZwKhH8kn8ISk
 qnQT+E4+QKCGfjoV0kBVyCneFhTgGtO2X/E07CBdTKu0v7KqrUbCHcHjRhEY2FqKoP
 5pfW3K9bEDjtCZgAldwa8B1InmjIgWpoWljlmZrPU0v+0TvTCtMVu7UNI5sNGHt8Pu
 lUKDxZvxnwCuQ==
Message-ID: <sashiko-outbox-284543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222153843.2172841-11-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-11-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 15:44:32 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/oa: failed sched_props restore leaves exec_q stuck at
  0
--

commit 46fdc56a7f4e7cc0cc325bccd831b7c7a1ddd881
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice

This commit saves the exec queue's timeslice and preempt timeout in
xe_oa_stream_init() when no_preempt is set and restores those saved values
in xe_oa_enable_preempt_timeslice() instead of the engine class defaults.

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
Can saving these values on struct xe_oa_stream permanently lose exec_q's
original scheduling properties if restoring them fails?

guc_exec_queue_set_timeslice() and guc_exec_queue_set_preempt_timeout()
can fail with -ENOMEM, leaving exec_q->sched_props at 0.  Because
xe_oa_disable_locked() clears stream->enabled even on error, neither a
retry nor xe_oa_destroy_locked() re-attempts the restore before teardown.

Once that stream is closed, exec_q stays unpreemptible or non-timesliced
for the rest of its lifetime, and any later no_preempt OA stream on the
same exec_q snapshots 0 here instead of recovering non-zero defaults.

Storing the saved values on struct xe_exec_queue instead of
struct xe_oa_stream would preserve them across stream lifetimes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153843.2172=
841-9-himal.prasad.ghimiray@intel.com?part=3D2
