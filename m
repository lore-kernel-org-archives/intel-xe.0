Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2638606A696
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OU7SkxCx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A86C210E33A;
	Mon,  7 Dec 2026 14:42:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC14510E33A
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:42:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B6F4454A0;
 Mon,  7 Dec 2026 14:42:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600A01F00A1B;
 Mon,  7 Dec 2026 14:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796654543;
 bh=R3mCMIWJi+7i0YTQNCTn65822JwPUHkJXVqhaTVJ95w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OU7SkxCxUDtHsR/z3RqZHnQccTU8Sj0As8F3+p7D7OiGMR4lGhv6uf8PWe0fmwMbl
 yRys85hjWv8zCaMA4gxIzF62unbsG/kZ2qwygaGF3EfX7P/dLHZ6GxV1I+/RN7Mgzs
 MO9ms3v2UEbxjicpSjwONJY67SSWPO23XLvPr97nYa4MPGv7Czhl6cdsQyy+hKuEDb
 lx27UewBw0GCGHYpiKpJuAYrqu6GrN/z5+axzywlibpo1OyJVE7RePQFrr28eyGm1I
 kD/E/Uju4wrqy+bQIZb/5GHHxTT0L33p8XpDUvhAvBSY3iTZDvoDeI//gNUuM4mNpU
 P4eNhL5lb5+Qw==
Message-ID: <sashiko-outbox-254268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/guc: Handle context fatal error G2H notification
To: tilak.tirumalesh.tangudu@intel.com, intel-xe@lists.freedesktop.org
In-Reply-To: <20261207140121.2871576-1-tilak.tirumalesh.tangudu@intel.com>
References: <20261207140121.2871576-1-tilak.tirumalesh.tangudu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:42:22 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe/guc: fatal error handler leaves idle MultiQ queues
  unbanned
- [High] drm/xe/guc: TDR bans MultiQ queue before disable_scheduling()
  completes
--

commit e136c1075f75b5bbac3ecc98218d761b4c3ea040
Author: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

drm/xe/guc: Handle context fatal error G2H notification

This commit opts into the GuC context fatal error notification KLV on
GTs with MultiQ support and adds a G2H handler that triggers MultiQ
group cleanup on a MultiQ watchdog timeout.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..5acc66f8950cb 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3753,6 +3753,50 @@ int xe_guc_exec_queue_cgp_context_error_handler(st=
ruct xe_guc *guc, u32 *msg,
>  	return 0;
>  }
> =20
[ ... ]
> +int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u3=
2 *msg,
> +						  u32 len)
> +{
[ ... ]
> +	/* Still on HW: don't mark reset, let the TDR disable the group first */
> +	xe_guc_exec_queue_group_trigger_cleanup(q);

[Severity: High]
Does xe_guc_exec_queue_group_trigger_cleanup() leave idle queues in the
MultiQ group unbanned?

xe_guc_exec_queue_group_trigger_cleanup() sets group->banned and queues
TDR via drm_sched_tdr_queue_imm(), which only schedules work_tdr when
pending_list is non-empty.  When secondary queues hit a watchdog timeout
while primary Q0 has no pending jobs, TDR never runs on Q0.

guc_exec_queue_timedout_job() on the active secondary only calls
set_exec_queue_banned() on that single queue before calling
xe_guc_exec_queue_group_start().

Because guc_exec_queue_reset_status() and guc_exec_queue_run_job()
ignore group->banned, Q0 and idle or newly attached secondaries stay
unbanned and accept new submissions that re-enable primary on the GuC.

Also, if in-flight jobs signal before work_tdr runs,
disable_scheduling(primary) is never sent and the fatally errored
context stays enabled on hardware.

[Severity: High]
Can guc_exec_queue_timedout_job() allow preempt fences to signal while
the fatally errored MultiQ context is still running on hardware?

On a long-running preempt-fence VM, guc_exec_queue_timedout_job() calls
set_exec_queue_banned(q) before calling disable_scheduling(primary) and
waiting for it to complete (and leaves the ban set if schedule disable
times out and triggers an async GT reset):

CPU0 (TDR)                        CPU1 (preempt fence)
guc_exec_queue_timedout_job()
  set_exec_queue_banned(q)
  disable_scheduling(primary)
  ... waiting for SCHED_DONE ...
                                  preempt_fence_work_func()
                                    q->ops->reset_status(q) !=3D 0
                                    /* skips suspend_wait(q) */
                                    dma_fence_signal(&pfence->base)
                                  /* unmap / free backing pages */
                                  <-- GPU DMA use-after-free

Once EXEC_QUEUE_STATE_BANNED is set, guc_exec_queue_reset_status()
returns non-zero (and guc_exec_queue_suspend() fails with -EINVAL for
primary and its secondaries), so preempt_fence_work_func() skips
suspend_wait() and signals the preempt fence immediately.

Memory eviction, userptr invalidation, or VM unbind can then unmap or
free backing pages while the MultiQ context is still executing, causing
GPU DMA use-after-free.  Banning the queues should wait until
disable_scheduling(primary) has completed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207140121.2871=
576-1-tilak.tirumalesh.tangudu@intel.com?part=3D1
