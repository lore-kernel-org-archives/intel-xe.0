Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4AD606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 11:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jx9nJcj0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B73FB10FE13;
	Tue, 15 Dec 2026 11:54:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E55710E169
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 11:54:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2498A42AAB;
 Tue, 15 Dec 2026 11:54:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E774E1F00936;
 Tue, 15 Dec 2026 11:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797335685;
 bh=R549eX6wryrojTW/hvp1NHs+Cg5LtL2CMM8PLg3+Mrg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Jx9nJcj07SNW1GC3Bw5qJYhoHPbZMiPYXQj+Qkk3PHfh9juXPtZEZ/C7lfTo0Dx6j
 dbcI+D6YcROj7ZO2uDxk3mKsfymmem1EoYgVs7kk4EytDQR7dGXQNi8iFxmxuBrebm
 unhmPJ3R6/qdfWMbw2pg+uz68G9iflVMma3e1xJhzexFLW2YlcYoDk2baiFilBPeCR
 lUlFbS1nf9R6B8M7o+Ya27oRwLXarXRq8w+LqplnPJOQscgHUD/0DgDUR5fTHoXoU9
 xqjEhNabX970B2EOHL00sw7MhDFAI7YjrfkoskdSDEL15HuV2fbbQTo4hUQQXF8QPP
 lsHuVJuwFBFbA==
Message-ID: <sashiko-outbox-270524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/guc: Skip unallocated LRCs in exec queue snapshot
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215114423.821391-2-himal.prasad.ghimiray@intel.com>
References: <20261215114423.821391-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:54:44 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: unlocked q->lrc[0] access in
  guc_exec_queue_wq_snapshot_capture()
--

commit 1e3bb559d74a7459e63e46c79928b407c61296bf
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe/guc: Skip unallocated LRCs in exec queue snapshot

This commit guards LRC snapshot capture in
xe_guc_exec_queue_snapshot_capture() with q->lrc_lookup_lock and skips
entries where q->lrc[i] is NULL.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..db8896dd7155a 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3937,9 +3937,10 @@ xe_guc_exec_queue_snapshot_capture(struct xe_exec_=
queue *q)
> =20
>  	if (snapshot->lrc) {
>  		for (i =3D 0; i < q->width; ++i) {
> -			struct xe_lrc *lrc =3D q->lrc[i];
> -
> -			snapshot->lrc[i] =3D xe_lrc_snapshot_capture(lrc);
> +			/* LRCs are created and replaced after the queue is in the lookup */
> +			guard(spinlock)(&q->lrc_lookup_lock);
> +			snapshot->lrc[i] =3D q->lrc[i] ?
> +				xe_lrc_snapshot_capture(q->lrc[i]) : NULL;
>  		}
>  	}
> =20

[Severity: Medium]
Does guc_exec_queue_wq_snapshot_capture() still access q->lrc[0] without
q->lrc_lookup_lock or a NULL check?

Right after this loop releases q->lrc_lookup_lock,
xe_guc_exec_queue_snapshot_capture() calls
guc_exec_queue_wq_snapshot_capture() whenever xe_exec_queue_is_parallel(q)
is true.  That helper passes q->lrc[0] directly to xe_lrc_parallel_map(),
which dereferences lrc->bo.

If guc_info is read for a parallel queue before xe_exec_queue_set_lrc()
sets q->lrc[0], this triggers a NULL pointer dereference.  On a VF, if
__xe_exec_queue_init() concurrently replaces and frees q->lrc[0] via
xe_lrc_put() during migration fixup retries, it can cause a use-after-free.

Acquiring q->lrc_lookup_lock in guc_exec_queue_wq_snapshot_capture() and
skipping the capture (clearing snapshot->parallel_execution) when q->lrc[0]
is NULL would cover parallel queues as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215114423.8213=
91-2-himal.prasad.ghimiray@intel.com?part=3D1
