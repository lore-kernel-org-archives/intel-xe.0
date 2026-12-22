Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61061606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmxNEr2q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2619210E5ED;
	Tue, 22 Dec 2026 15:52:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A11AB10E5ED
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:52:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B7224608F7;
 Tue, 22 Dec 2026 15:52:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4861F000D9;
 Tue, 22 Dec 2026 15:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797954742;
 bh=gRkTG6KzSgjyoexjauZYG3FAZSLy6OWx8zEcpZip6m8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MmxNEr2qo2MInsad43P72NiB7taCrLb3N8YJcEO3GRK6kL13vLMad0rKXuA+eyfeQ
 LZPhmCkwEBHUYgwxX+KzZOQIRlpxpbzPboSTRxbUL0FwcxKWfEnnqRAL5GlRMYmpPI
 sAlqHnyc5NQkgXtHO8Le6GKR0Q3rp0hEDY9k/DWN9+lGV+0F3k4G6jyMkHQ0ofklny
 rOcJEWTTNwxJagPDSaTr7tMU1YM3EmYq8/gDnJYeL6brV1RMzaIEsNncv7NRPYSI3N
 9bDdMfDjJh2C5sMVGiOPdpitiZvsnzINx/tfXBA242z6NKBZM3wv2GUku2PCes2fU9
 aHOKmy+YUsr3Q==
Message-ID: <sashiko-outbox-284558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/7] drm/xe: Kick timed out jobs off the engine with
 the minimum preempt timeout
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222153843.2172841-16-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-16-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 15:52:21 +0000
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
- [Medium] drm/xe: disable_scheduling() lowers preempt timeout on
  unbanned primary
--

commit eabfa84a2e92f15dd129765b3cdfa39ef3189a86
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Kick timed out jobs off the engine with the minimum preempt timeout

This patch changes guc_exec_queue_timedout_job() to always pass
immediate=3Dtrue to disable_scheduling() so timed out jobs are kicked off
the engine using the minimum preemption timeout.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index a63c7bbbfbc83..2e1b0a8676213 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1760,7 +1760,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *d=
rm_job)
>  			if (!ret || xe_guc_read_stopped(guc))
>  				goto trigger_reset;
> =20
> -			disable_scheduling(primary, skip_timeout_check);
> +			/* The queue is banned, don't wait out its preempt timeout */
> +			disable_scheduling(primary, true);

[Severity: Medium]
Can this permanently lower primary's GuC preemption timeout to 1 us while
primary is still unbanned and reusable?

When q is a multi-queue secondary hitting a normal timeout, only q is
banned via set_exec_queue_banned(q).  disable_scheduling(primary, true)
then calls set_min_preemption_timeout(guc, primary), overwriting primary's
GuC policy while leaving primary registered.

xe_guc_exec_queue_group_trigger_cleanup() uses drm_sched_tdr_queue_imm(),
which skips idle queues, so an idle primary stays unbanned.  Later jobs in
guc_exec_queue_run_job() skip register_exec_queue() and re-enable primary
on GuC with the 1 us timeout, causing spurious engine resets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153843.2172=
841-9-himal.prasad.ghimiray@intel.com?part=3D7
