Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BA9606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 02:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MekjzkBb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B47A710E2A1;
	Thu, 17 Dec 2026 02:45:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BAFE10E2A1
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 02:45:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41B1F6186E;
 Thu, 17 Dec 2026 02:45:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBBB61F01565;
 Thu, 17 Dec 2026 02:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797475542;
 bh=wgeE6BTRGtYjDC+KV8sbP0UKFzRXFh/JTvvRjKBz0v4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MekjzkBbhDXzJpSRhVejuhL8LHdyz96vLqWeofAWPLbe4rBvJtNSWJtbplrPLXyfV
 1G3qrPIB6L5FIa7U+n9YWlCA5w24Rb1EMmIiRAUdCdDylqzNHtSgfn186unmqmEAaa
 LETNRWgColFJd11QUlwlbzB+3DelRwKpNp38O2B+lzxV4qTWtXrZodH7IF7pMd1yvu
 YPjnZJ+CoPPh+MyHfSPap6mPEq6gfSRoXqVhPJP0mG8mAJ7Ku9clMxriQ615iCizf9
 wDLJJSkUwjeG1YsEQ7nnSMuVVCGqDbzAGQF7OAuQwFwZWhTZV+WNk1nXD4JZJ4Yn5e
 jwTUn4FYrh5zQ==
Message-ID: <sashiko-outbox-274376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217023948.1647421-1-krishnaiah.bommu@intel.com>
References: <20261217023948.1647421-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 02:45:40 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: guc_exec_queue_init() wedges queues without ref or
  mode/FLR check
- [High] drm/xe: non-sleeping busy-loop in
  guc_exec_queue_wait_suspend_done() on VF
--

commit 6c9ccaae40404b657da63f8b4114f14e49ab441d
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit removes xe_guc_read_stopped() from the suspend wait
condition, cancels pending SUSPEND and RESUME messages when stopping an
exec queue, and marks queues wedged when initialized while the device is
wedged or woken during a no-reset wedge.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..57ac9b52fbab6 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -2221,6 +2225,9 @@ static int guc_exec_queue_init(struct xe_exec_queue=
 *q)
>  	mutex_lock(&guc->submission_state.lock);
>  	if (xe_guc_read_stopped(guc) || vf_recovery(guc))
>  		xe_sched_stop(sched);
> +	/* Wedging has already walked the queues, so it would never wedge this =
one */
> +	if (xe_wedged(guc_to_xe(guc)))
> +		set_exec_queue_wedged(q);
>  	publish_guc_id(guc, q);
>  	mutex_unlock(&guc->submission_state.lock);

[Severity: High]
Can setting EXEC_QUEUE_STATE_WEDGED here cause a refcount underflow and
use-after-free in guc_submit_fini()?

xe_guc_submit_wedge() pairs EXEC_QUEUE_STATE_WEDGED with one
xe_exec_queue_get_unless_zero() per xarray slot, and guc_submit_fini()
drops a reference for every wedged slot:

drivers/gpu/drm/xe/xe_guc_submit.c:guc_submit_fini() {
    ...
	xa_for_each(&guc->submission_state.exec_queue_lookup, index, q) {
		if (exec_queue_wedged(q)) {
			mutex_unlock(&guc->submission_state.lock);
			xe_exec_queue_put(q);
			mutex_lock(&guc->submission_state.lock);
		}
	}
    ...
}

An in-flight DRM_IOCTL_XE_EXEC_QUEUE_CREATE can pass xe_drm_ioctl()'s
unlocked xe_wedged() check and publish wedged slots here without a wedge
reference.  On unbind, guc_submit_fini() then drops references it never
took, causing a use-after-free in xe_file_close().

Checking xe_wedged() also misses three other cases.  xe_pci_reset_prepare()
holds xe_wedge_get() during a recoverable PCIe FLR, permanently wedging
queues created in that window.  Default wedge mode kills queues instead of
setting EXEC_QUEUE_STATE_WEDGED.

Finally, xe_wedge_declare() sets xe->wedged.ref before gt->wedge.worker
runs xe_guc_submit_wedge(), so xe_wedged() can be true before the xarray
is walked.  Tracking no-reset wedging with a flag under
guc->submission_state.lock and taking per-slot references would avoid this.

[ ... ]

> @@ -2590,11 +2598,12 @@ static int guc_exec_queue_wait_suspend_done(struc=
t xe_exec_queue *q, bool blocki
>  	/*
>  	 * A kill does not clear suspend_pending, the queue may still be running
>  	 * on the hardware, so exec_queue_killed() is what ends the wait in that
> -	 * case and the queue is torn down asynchronously.
> +	 * case and the queue is torn down asynchronously. Likewise for a queue
> +	 * wedged without a reset, as no stop follows to complete its suspend.
>  	 */
>  #define WAIT_COND \
> -	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
> -	 xe_guc_read_stopped(guc))
> +	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
> +	 exec_queue_wedged(q))
> =20
>  retry:
>  	if (blocking) {

[Severity: High]
Can removing xe_guc_read_stopped(guc) from WAIT_COND cause a non-sleeping
busy-loop on SR-IOV VFs?

On a VF, no-reset wedge mode is unsupported so exec_queue_wedged(q) is
never set, and gt->wedge.worker shares gt->ordered_wq with migration
recovery.

If one GT calls xe_wedge_declare() while another is in
vf_post_migration_recovery(), gt->wedge.worker is blocked behind it, so
vf_recovery(guc) and xe_wedged(xe) are both true while WAIT_COND stays
false.  A non-blocking VF caller then loops without sleeping:

drivers/gpu/drm/xe/xe_guc_submit.c:guc_exec_queue_wait_suspend_done() {
    ...
	} else if (IS_SRIOV_VF(xe)) {
		ret =3D wait_event_interruptible_timeout(guc->ct.wq, WAIT_COND ||
						       vf_recovery(guc), timeout);
	}
    ...
	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
		return -EAGAIN;

	if (!ret)
		return -ETIME;
	else if (!blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
		/* Corner case on RESFIX DONE where vf_recovery() changes */
		goto retry;
    ...
}

wait_event_interruptible_timeout() returns timeout (> 0) immediately due
to vf_recovery(guc), the -EAGAIN check is skipped because xe_wedged(xe) is
true, and !WAIT_COND jumps back to retry.  This spins at 100% CPU without
sleeping or handling signals, starving gt->ordered_wq into a soft lockup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217023948.1647=
421-1-krishnaiah.bommu@intel.com?part=3D1
