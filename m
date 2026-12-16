Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925D1606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qd5uLV7w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54906112949;
	Wed, 16 Dec 2026 13:59:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 621651128F1
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:59:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42EEA4234B;
 Wed, 16 Dec 2026 13:59:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087871F01562;
 Wed, 16 Dec 2026 13:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429583;
 bh=a/HXMPYJjxSSZY8KFptxVgYYFIO/9nO9SGOZPhn/ar8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Qd5uLV7wrXoY2+9z3XtRK9idjoWyPwCvnS0YPKNwAEvI3n4slq+FrGA26ejorV2iC
 sr3UpiI2Li5sO/KW9J3LYo8uXjqW49TiC/nh53lp0dwB0NRWCgrrSg5ryHhEvLEh8n
 3FyWV+Vuc+Z/+CzZj42bPzjFV7DV5yTPf9vicq6Zbsr0zA4Fjs2t/hENj2r+NBY5s1
 E17WnhotJrobL87xnsfZTr3qgBbzvyUktn5sjBZfKIhbyz0mJp68iSzn8JTQo9YuLW
 KaAIeFANvjUrjo1kLAzu2By657cFe20fl/HfUHZgZ2r5Ri86R7z5MS+WwR+jfAsyof
 shyM+Pu61iLfw==
Message-ID: <sashiko-outbox-273135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 12/15] drm/xe/vf: Query and register debug state capture
 buffer
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-29-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-29-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:59:42 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/xe: lockless capture init races with G2H in
  xe_guc_capture_vf_init()
- [High] drm/xe: devm LIFO unmaps VF capture BO before GuC reset and CT
  stop
- [High] drm/xe: self-deadlock on gt->ordered_wq during VF GT reset
- [High] drm/xe/vf: repeated capture allocations and leaks in
  vf_uc_load_hw()
- [High] drm/xe/vf: AB-BA deadlock in gt_reset_worker() via
  xe_guc_capture_vf_init()
- [Medium] drm/xe: missing error-path rollback in
  xe_guc_capture_vf_init()
- [Medium] drm/xe: unzeroed kernel capture BO registered in
  xe_guc_capture_vf_init()
- [Medium] drm/xe: unvalidated capture buffer size in
  xe_guc_capture_vf_init()
- [Medium] drm/xe/vf: unvalidated GuC log KLV size can trigger GEM
  alignment BUG_ON
- [Medium] drm/xe/vf: capture init error wedges VF and leaves partial
  guc->capture state
- [Medium] drm/xe/vf: unlocked MMIO and GGTT reads in
  xe_guc_capture_vf_init() race
- [Low] drm/xe: redundant check and wrong notice in
  xe_guc_capture_vf_init()
--

commit 8f35d0318731c1b00d7d1704a76f7c82382256b6
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/vf: Query and register debug state capture buffer

This commit adds VF helpers to query the GuC debug state capture buffer
size and register the buffer address, allocates and registers the capture
BO in xe_guc_capture_vf_init(), and invokes it from vf_uc_load_hw().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_=
gt_sriov_vf.h
> index f055f6d3d9539..e77dc0fbad657 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -48,4 +48,7 @@ bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *g=
t);
>  int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
>  int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);

[Severity: Medium]
Can an unaligned or oversized GuC log buffer size returned by
xe_gt_sriov_vf_guc_log_buff_size() panic the VF kernel during probe?

In commit "drm/xe/vf: Query and register VF GuC log buffer", guc_log_size()
passes the raw u32 byte count from GuC straight to
xe_managed_bo_create_pin_map() with XE_BO_FLAG_SYSTEM.  For kernel BOs in
system memory, xe_bo_init_locked() neither aligns nor rejects a misaligned
size before calling drm_gem_private_object_init(), which hits
BUG_ON((size & (PAGE_SIZE - 1)) !=3D 0).  Without an upper-bound check, an
oversized KLV value can also request an unbounded pinned system and GGTT BO.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_=
guc_capture.c
> index 49a15f86eca8e..57ebd11298188 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c

[ ... ]

> @@ -2174,3 +2176,67 @@ int xe_guc_capture_init(struct xe_guc *guc)

[ ... ]

> +int xe_guc_capture_vf_init(struct xe_guc *guc)
> +{
> +	struct xe_device *xe =3D guc_to_xe(guc);
> +	struct xe_gt *gt =3D guc_to_gt(guc);
> +	struct xe_tile *tile =3D gt_to_tile(gt);
> +	struct xe_bo *bo;
> +	u32 size;
> +	int err;
> +
> +	if (!xe_gt_sriov_vf_debug_log_supported(gt))
> +		goto out_unsupported;

[Severity: Low]
Is this version check redundant with the one inside
xe_gt_sriov_vf_guc_debug_state_capture_buff_size(), which already sets
*size =3D 0 and returns 0 when VF debug logging is unsupported?  Jumping to
out_unsupported here also prints "Error state captured not enabled by admin"
when the GuC firmware ABI version (< 1.48.0) does not support the feature at
all.

> +
> +	err =3D xe_gt_sriov_vf_guc_debug_state_capture_buff_size(gt, &size);
> +	if (err)
> +		goto out_err;
> +
> +	if (!size)
> +		goto out_unsupported;

[Severity: Medium]
Can an unaligned or oversized capture buffer size from GuC panic the VF in
drm_gem_private_object_init()?

xe_guc_capture_vf_init() checks only !size before passing the raw u32 byte
count to xe_managed_bo_create_pin_map() with XE_BO_FLAG_SYSTEM.  For kernel
BOs in system memory, xe_bo_init_locked() skips the aligned_size !=3D size
check and passes the raw size to drm_gem_private_object_init(), hitting
BUG_ON((size & (PAGE_SIZE - 1)) !=3D 0).  With no upper-bound check, a large
KLV value can also attempt to pin up to nearly 4 GiB (or wrap PAGE_ALIGN()
to 0 on 32-bit size_t builds).

> +
> +	err =3D xe_guc_capture_init(guc);
> +	if (err)
> +		goto out_err;
> +
> +	xe_gt_sriov_info(gt, "Allocating GuC debug capture buffer of size %u\n"=
, size);
> +	bo =3D xe_managed_bo_create_pin_map(xe, tile, size,
> +					  XE_BO_FLAG_SYSTEM |
> +					  XE_BO_FLAG_GGTT |
> +					  XE_BO_FLAG_GGTT_INVALIDATE |
> +					  XE_BO_FLAG_PINNED_NORESTORE |
> +					  xe_guc_bo_wa_flags(gt));

[Severity: High]
Does allocating the capture BO with xe_managed_bo_create_pin_map() inside
vf_uc_load_hw() invert devres teardown order and cause a use-after-free on
VF unbind or removal?

vf_guc_fini_hw(), guc_action_disable_ct(), and guc_submit_fini() are
registered before xe_uc_load_hw() runs (and after a GT reset or resume,
gt_worker_disable() is already registered too).  Because devres runs
actions in LIFO order, __xe_bo_unpin_map_no_vm() unpins, removes GGTT PTEs
for, and frees capture.bo while GuC still holds its registered GGTT address
and CT/G2H processing is still active, risking both DMA and CPU
use-after-free.

[Severity: High]
Can XE_BO_FLAG_GGTT_INVALIDATE here self-deadlock gt->ordered_wq during a VF
GT reset?

During GT reset recovery, gt_reset_worker() runs on the single-threaded
gt->ordered_wq and calls vf_gt_restart() -> vf_uc_load_hw() ->
xe_guc_capture_vf_init() after CT and submission have been enabled.
__xe_ggtt_insert_bo_at() then calls xe_ggtt_invalidate() ->
xe_tlb_inval_issue_op_wait(), which queues tlb_inval->fence_tdr on the same
gt->ordered_wq and waits indefinitely in dma_fence_wait().  If GuC fails to
reply to the TLB invalidation, fence_tdr can never run because
gt_reset_worker() occupies gt->ordered_wq, wedging the workqueue forever.

[Severity: High]
Can performing GFP_KERNEL allocations and TTM BO validation here during a
VF GT reset cause an AB-BA deadlock with gt_reset_worker()?

CPU0                              CPU1
----                              ----
lock(dma_fence on hung GT)
                                  lock(&xe->val.lock) [exclusive]
lock(&xe->val.lock)
                                  wait(dma_fence on hung GT)

 *** DEADLOCK ***

CPU0: gt_reset_worker() -> vf_gt_restart() -> vf_uc_load_hw() ->
      xe_guc_capture_vf_init() -> xe_managed_bo_create_pin_map() ->
      xe_bo_create_pin_map_at_novm()
CPU1: xe_pm_notifier_callback() -> xe_bo_evict_all_user()

In-flight GPU dma_fences on the hung GT cannot signal until
gt_reset_worker() completes, while xe_managed_bo_create_pin_map() blocks on
xe->val.lock (and GFP_KERNEL direct reclaim inside WQ_MEM_RECLAIM
gt_reset_worker() can similarly block on shrinkers waiting on those same
fences).

[Severity: Medium]
Should the newly allocated capture BO be zeroed before registering it with
GuC?

xe_managed_bo_create_pin_map() creates a ttm_bo_type_kernel BO, for which
ttm_tt_create() omits TTM_TT_FLAG_ZERO_ALLOC and returns unzeroed pages.
Unlike xe_guc_log_init(), which clears bo->vmap with xe_map_memset(),
xe_guc_capture_vf_init() hands the unzeroed buffer directly to GuC, exposing
stale guest memory over DMA and leaving the buffer header and unwritten
regions with stale contents.

> +	if (IS_ERR(bo)) {
> +		err =3D PTR_ERR(bo);
> +		goto out_err;
> +	}
> +
> +	err =3D xe_gt_sriov_vf_register_debug_state_capt_buff(gt, xe_bo_ggtt_ad=
dr(bo));
> +	if (err)
> +		goto out_err;
> +
> +	gt->sriov.vf.debug_log.capture.bo =3D bo;
> +	gt->sriov.vf.debug_log.capture.enabled =3D true;
> +
> +	guc_capture_create_prealloc_nodes(guc);
> +	return 0;

[Severity: High]
Can lockless initialization and buffer registration here race with live G2H
capture processing on g2h_worker?

CPU0                              CPU1
vf_uc_load_hw()
  xe_guc_enable_communication()
  xe_guc_submit_enable()
  xe_guc_capture_vf_init()
    xe_guc_capture_init()
      guc->capture =3D drmm_kzalloc()
                                  g2h_worker -> xe_guc_capture_process()
                                    reads guc->capture before list init
    register_debug_state_capt_buff()
                                  g2h_worker -> xe_guc_capture_process()
                                    sees NULL capture.bo / empty cachelist
    capture.bo =3D bo
    guc_capture_create_prealloc_nodes()
      list_add(..., &cachelist)   g2h_worker -> list_del()  <-- list corrupt

Because vf_uc_load_hw() enables CT and submission before calling
xe_guc_capture_vf_init() and struct xe_guc_state_capture has no locking,
g2h_worker can dereference uninitialized list heads or a NULL capture.bo,
or corrupt cachelist while preallocated nodes are being added.  On GT reset
or resume, xe_guc_capture_init() also locklessly overwrites the existing
guc->capture pointer while g2h_worker is already running.

[Severity: Medium]
Can the unlocked GuC MMIO requests and GGTT address read here race with
vf_post_migration_recovery()?

CPU0                              CPU1
vf_uc_load_hw()
  xe_guc_enable_communication()
                                  memirq -> vf_start_migration_recovery()
                                  vf_post_migration_recovery() [ordered_wq]
  xe_guc_capture_vf_init()
    query_single_klv32()            vf_post_migration_resfix_start()
      xe_guc_mmio_send_recv()         xe_guc_mmio_send_recv()  <-- HxG clash
    xe_bo_ggtt_addr(bo)             xe_ggtt_shift_nodes()  <-- stale GGTT
    register_debug_state_capt_buff()

During xe_gt_init() and xe_gt_resume(), vf_uc_load_hw() runs outside
gt->ordered_wq after memirq is enabled.  Concurrent unlocked
xe_guc_mmio_send_recv() calls on VF_SW_FLAG / MED_VF_SW_FLAG corrupt
in-flight HxG requests, and reading xe_bo_ggtt_addr(bo) without migration
synchronization can register a stale pre-migration GGTT offset with GuC.

> +
> +out_unsupported:
> +	xe_gt_notice(gt, "Error state captured not enabled by admin\n");
> +	return 0;
> +
> +out_err:
> +	xe_gt_err(gt, "Failed to initialize guc capture for VF\n");
> +	return err;
> +}

[Severity: Medium]
Does out_err leave guc->capture half-initialized and leak the pinned BO on
failure?

If xe_managed_bo_create_pin_map() or
xe_gt_sriov_vf_register_debug_state_capt_buff() fails after
xe_guc_capture_init() has assigned guc->capture, out_err returns without
freeing or clearing guc->capture, leaving max_mmio_per_node at 0 and
capture.bo NULL while callers gated on if (guc->capture) such as
xe_guc_capture_process() treat capture as initialized.  If registration
fails after BO creation, the BO also stays pinned in system memory and GGTT
until driver unbind while unreachable.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index 78500aa7a5f89..7e79cea1ef4eb 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c

[ ... ]

> @@ -303,7 +304,9 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>  	if (err)
>  		return err;
> =20
> -	return 0;
> +	err =3D xe_guc_capture_vf_init(&uc->guc);
> +
> +	return err;
>  }

[Severity: High]
Does calling xe_guc_capture_vf_init() from vf_uc_load_hw() leak a pinned
GGTT BO and thousands of managed allocations on every VF GT reset and
resume?

vf_uc_load_hw() runs on probe, every GT reset (gt_reset_worker() ->
vf_gt_restart()), and every system resume (xe_gt_resume() ->
vf_gt_restart()).  Unlike the VF GuC log path, which allocates once in
xe_guc_init() and only re-registers in vf_uc_load_hw(),
xe_guc_capture_vf_init() unconditionally overwrites guc->capture, creates a
new pinned GGTT BO with a new devm action, and bypasses the
max_mmio_per_node guard to re-allocate 1,536 capture nodes (6,144
drmm_kzalloc() calls) each time.  Repeated resets can exhaust VF GGTT space
and system memory, wedging the VF.

[Severity: Medium]
Should a failure in optional VF debug capture initialization fail
vf_uc_load_hw() and wedge the VF?

Returning a non-zero error from vf_uc_load_hw() during GT reset recovery
causes gt_reset_worker() to call xe_wedge_declare(), permanently wedging
the VF over an optional diagnostic feature (unlike guc_log_size(), which
logs the error and continues with size 0).  In addition, if BO allocation
or registration fails after xe_guc_capture_init(), guc->capture remains
non-NULL while capture.bo is NULL and capture.enabled is false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D12
