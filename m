Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFDE606A333
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuPyOmxz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 029A910E4F9;
	Wed, 23 Dec 2026 11:40:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8930E10E4F9
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:40:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C60260239;
 Wed, 23 Dec 2026 11:40:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25161F000D9;
 Wed, 23 Dec 2026 11:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026016;
 bh=u6jm32kZLd9TRMzFPTzBX1oqUQcDy66YHlsAh5ydkWg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IuPyOmxzw3SUf/pD6Cynyqa8OJFVCiWA1oKrqzVXW5Olh1+yOqaZEEcngCjJGsbgW
 9NslnWt2QohdWy+tRsiinXVWvqdI/5RB5vJq1UeRWiQ/yFwhNdypF6qWgbsHrz1FQV
 uLFVRf+6XtRu38r+nzjZ36Rk7EBw5Xc3DTPH/jL/bgKkuFO6tP5ImpQ8xt2VW1ZfSF
 AG9gNN/IpznOhpVt4xti1YVZWI56KU/ucbp/XJkaw5gFvG4Z1y6yIysXEW2nLxPDWh
 iVrxEvS7JOUbyyUxvS312RySA/oCN3RnFwRdAkDZIlSTL43Q66Eg7+VkiLEN5PmL6U
 cz2P0SbuQaWsw==
Message-ID: <sashiko-outbox-286007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/19] [DO_NOT_MERGE] drm/xe/vf: Add relay service
 and handle PF2VF_OFFLINE_PAGE
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-31-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-31-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:40:16 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: unflushed relay worker races with VF suspend, FLR, and
  migration
- [Medium] drm/xe: unlocked data race on pf_version in VF bad-page relay
  handler
--

commit 267639a6653f1d945c189c32fcc7c0264fb89064
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE

This commit adds a VF relay service to handle incoming PF relay requests
and implements support for PF2VF_OFFLINE_PAGE to reserve or restore bad
VRAM pages.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index 048ad71ed010c..d7bd2b2a41450 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c

[ ... ]

> @@ -149,3 +169,80 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(stru=
ct xe_gt *gt)

[ ... ]

> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32=
 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	u32 status;
> +	u32 flags;
> +	u32 pfn;
> +	int err;
> +	int idx;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;

[Severity: Medium]
Can this xe_sriov_vf_is_negotiated() call race with updates to
xe->sriov.vf.pf_version?

xe_gt_sriov_vf_bad_pages_process_request() runs asynchronously on
xe->sriov.wq from relays_worker_fn(), while vf_connect_pf() and
vf_disconnect_pf() write pf_version.major and pf_version.minor with plain
stores.

Both vf_guc_min_load_for_hwconfig() and vf_uc_load_hw() enable GuC CT
before calling xe_gt_sriov_vf_connect(), so a PF2VF_OFFLINE_PAGE request
can arrive during probe or GT reset while pf_version is being updated:

CPU0 (probe / GT reset)           CPU1 (relays_worker_fn)
vf_connect_pf()
  pf_version.major =3D 1
                                  xe_gt_sriov_vf_bad_pages_process_request()
                                    xe_sriov_vf_is_negotiated(xe, 1, 1)
                                      major =3D=3D 1 && minor =3D=3D 0  <--=
 -EACCES
  pf_version.minor =3D 1

This causes a KCSAN data race and can reject valid PF2VF_OFFLINE_PAGE
requests with -EACCES on a torn read or when vf_disconnect_pf() on
another GT temporarily zeroes pf_version.  Synchronizing pf_version
accesses (or packing major and minor into a single atomic/ONCE access)
would avoid the race.

[ ... ]

> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	if (flags =3D=3D PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
> +		err =3D vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
> +	} else {
> +		err =3D vf_restore_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
> +	}
> +
> +	drm_dev_exit(idx);

[Severity: High]
Is drm_dev_enter() enough to keep vf_reserve_bad_page() from racing with
VF suspend, PCI FLR, post-migration recovery, and shutdown?

xe->sriov.wq is not freezable, and relay->worker is only stopped in
__fini_relay_worker() on driver unbind.  None of xe_device_suspend(),
xe_guc_stop(), vf_post_migration_shutdown(), or xe_device_shutdown()
flushes relay->worker or unplugs the drm_device.

During VF suspend, xe_device_suspend() runs xe_bo_evict_all() while
relay->worker is still active.  xe_bo_evict_pinned() reads bo->backup_obj
before locking the BO, while a concurrent PF2VF_OFFLINE_PAGE reserve
request can unpin and purge that pinned BO:

CPU0 (xe_device_suspend)          CPU1 (relays_worker_fn)
xe_bo_evict_pinned(bo)
  backup =3D bo->backup_obj
                                  vf_reserve_bad_page()
                                    ... -> xe_ttm_vram_purge_page()
                                      xe_bo_unpin(bo)
                                        xe_bo_put(bo->backup_obj)
                                        bo->backup_obj =3D NULL
  drm_exec_lock_obj(bo)
  xe_bo_evict_pinned_copy(...)    <-- use-after-free

If pin_count drops to zero or the resource is purged, xe_bo_evict_pinned()
hits WARN_ON and aborts suspend with -EINVAL; if pin_count stays above
zero, xe_bo_evict_pinned_copy() dereferences the freed backup_obj.

An unflushed relay->worker can also kill VMs/exec queues, zap VRAM BAR
PTEs, write VF_CAP_REG, and issue GuC TLB invalidations while the VF is
suspended, in FLR, shutting down, or in post-migration recovery.
Flushing relay->worker after stopping CT on those paths would prevent it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D10
