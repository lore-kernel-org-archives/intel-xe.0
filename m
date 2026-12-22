Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34138606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLJTsubN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC56D10E9F2;
	Tue, 22 Dec 2026 17:18:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B8F110E9F2
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:18:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 43F86440A1;
 Tue, 22 Dec 2026 17:18:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1527A1F000D9;
 Tue, 22 Dec 2026 17:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959882;
 bh=qGZGXDrutNVYcF8jzDLQwkKsDwHdmEsrJcXqzhTJGXw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dLJTsubNaAm0cMjhkrOhLSCwGnPge4gN2w9+m7eviNkWAEZDtlgbb1u3zwelrlgYf
 ihB46Tsw/GzAiYoKBWOJX/AS8zYxbD+G+ajXUte54q2Zz6aI5IZq/OCg0uuiLZKPoT
 R84MrIuX/DkWbFF8sJtfG7OLjflejhvaec0Q7FPspWKt6RwrqP57KJinHyKHYp5OSk
 0kXNqt3LxTK+I7dCIq1QgfO6r6ZISRYzSjwGU8KmarnM7FRgK6UpvM80qoq4/TJTgI
 v11x4zohJFL44gmgoA1NX2TtnEb9wFWUCzZSuAoyVZNPFdhN3Ubqr0cgWnNPHyOtiK
 LJJuUXo3GRPfQ==
Message-ID: <sashiko-outbox-284704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/8] drm/xe: Kick timed out jobs off the engine with
 the minimum preempt timeout
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222165518.2200388-18-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-18-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:18:01 +0000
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
- [Medium] drm/xe: skip_timeout_check sticks min preempt timeout on
  reusable primary
--

commit c3710fc71174dccc03173585314b7c4fc52f6423
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Kick timed out jobs off the engine with the minimum preempt timeout

This commit changes guc_exec_queue_timedout_job() to request immediate
schedule disable whenever the timed out queue is the primary queue, while
retaining skip_timeout_check in the condition.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 7e63d6c649c51..85c541dd82c30 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1746,7 +1746,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *d=
rm_job)
>  			if (!ret || xe_guc_read_stopped(guc))
>  				goto trigger_reset;
> =20
> -			disable_scheduling(primary, skip_timeout_check);
> +			/* The minimum preempt timeout sticks, keep it off a reusable primary=
 */
> +			disable_scheduling(primary, skip_timeout_check || q =3D=3D primary);

[Severity: Medium]
Can keeping skip_timeout_check here still stick the minimum preemption
timeout on a reusable multi-queue primary?

When q =3D=3D primary, skip_timeout_check is redundant, so it only affects a
multi-queue secondary (q !=3D primary).  There, skip_timeout_check reflects
q's own state or group->banned rather than whether primary is retiring.

Destroying an active secondary via xe_exec_queue_destroy_ioctl() while
primary is idle calls guc_exec_queue_kill(q), running secondary TDR with
skip_timeout_check set.  disable_scheduling(primary, true) then applies
set_min_preemption_timeout() to an unbanned, registered primary.

Because primary is idle, xe_guc_exec_queue_group_trigger_cleanup() does not
run TDR on it, so later submissions skip register_exec_queue() and reuse
primary with the 1 us timeout stuck, causing premature GuC engine resets.
Passing q =3D=3D primary (or checking primary's own state) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222165518.2200=
388-10-himal.prasad.ghimiray@intel.com?part=3D8
