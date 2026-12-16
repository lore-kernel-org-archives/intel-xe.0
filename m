Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F45606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHpPzhBZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7139810E9CE;
	Wed, 16 Dec 2026 15:44:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D639510EE16
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:43:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC949440FE;
 Wed, 16 Dec 2026 15:43:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81CD11F01568;
 Wed, 16 Dec 2026 15:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797435834;
 bh=ymiWy5WjltLvRy2fTpJfH0vfdpF9bm5DUGgQGbdRYvI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jHpPzhBZmYIfHjSPdmDogl+/QoTL1r/6zSqLLV380NZVaWwWpSv7WE0UBxfYSN/hm
 jAuBKIB2+GimrgaJ9ZJt3u6/8oYu2RmKekOmtushUVdtZt1PV4cb8q+Usn8sj2gi//
 KQ1ewxzB+RxUfc7hiVicF/5+sa/+h1wEbcFfA37EZHpdGO4+zHbrnTxHjDoKQFqwSf
 2k8lwqpTraJvtFpygIVQGPSflQZbGqIZ9QsDOzqARq+NhRUnQhEIsF+YkSc7OHOYkl
 FpXDibmXekaugjwlaZwldNohXCa3dJRw+TEfsfRkiXocK03D+DypuQSylOmRMJhaTB
 F52QqLhhk2M7A==
Message-ID: <sashiko-outbox-273354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] drm/xe: After VF migration, repeat BO mapping in
 progress
To: "Tomasz Lis" <tomasz.lis@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216152343.3332262-1-tomasz.lis@intel.com>
References: <20261216152343.3332262-1-tomasz.lis@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:43:54 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/xe: removing __xe_exec_queue_init() retry leaves LRC GGTT
  regs stale
- [High] drm/xe: primary_gt-only GGTT wait breaks media GT VF migration
  sync
- [High] drm/xe: infinite uninterruptible retry loop in
  __xe_ggtt_insert_bo_at()
- [High] drm/xe: stale GGTT writes in __xe_ggtt_insert_bo_at() corrupt
  other BOs
- [High] drm/xe: UAF of memirq->bo and GGTT hang on unplug in
  __xe_ggtt_insert_bo_at()
- [Medium] drm/xe: vf_post_migration_abort() wakes waiters before
  xe_wedge_declare()
- [Medium] drm/xe: __xe_ggtt_insert_bo_at() maps BO with stale GGTT on
  wait timeout
- [Medium] drm/xe: GGTT TLB invalidation dropped after post-migration BO
  remap
- [Low] drm/xe: duplicate PTE encoding and leftover renames in
  __xe_ggtt_insert_bo_at()
--

commit 0f1001a3b2d9e4ee52d1d470e74ca7fd17e34fe9
Author: Tomasz Lis <tomasz.lis@intel.com>

drm/xe: After VF migration, repeat BO mapping in progress

This commit removes the VF migration retry loop from __xe_exec_queue_init()
and moves GGTT remapping on VF migration into __xe_ggtt_insert_bo_at().  It
also makes xe_gt_sriov_vf_wait_valid_ggtt() uninterruptible and guards
xe_memirq_guc_sw_int_0_irq_pending() against an uninitialized memirq->sourc=
e.

> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_e=
xec_queue.c
> index b1a8ef66ea474..df37ed4a3928f 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -432,34 +432,21 @@ static int __xe_exec_queue_init(struct xe_exec_queu=
e *q, u32 exec_queue_flags)
>  	 * post-migration recovery, as the fixups for the LRC GGTT addresses
>  	 * depend on the queue being present in the backend tracking structure.
>  	 *
> -	 * In addition to above, we must wait on inflight GGTT changes to avoid
> -	 * writing out stale values here. Such wait provides a solid solution
> -	 * (without a race) only if the function can detect migration instantly
> -	 * from the moment vCPU resumes execution.
> +	 * In addition to above, we must make sure inflight GGTT changes are
> +	 * properly handled (with wait and/or repeat) to avoid writing out stale
> +	 * values here; but that is handled deeper, within BO pinning code.
>  	 */
>  	for (i =3D 0; i < q->width; ++i) {
> -		struct xe_lrc *__lrc =3D NULL;
> -		int marker;
> -
> -		do {
> -			struct xe_lrc *lrc;
> -
> -			marker =3D xe_gt_sriov_vf_wait_valid_ggtt(q->gt);
> -
> -			lrc =3D xe_lrc_create(q->hwe, q->vm, q->replay_state, xe_lrc_ring_siz=
e(),
> -					    q->msix_vec, xe_lrc_init_flags(q, exec_queue_flags));
> -			if (IS_ERR(lrc)) {
> -				err =3D PTR_ERR(lrc);
> -				goto err_lrc;
> -			}
> -
> -			xe_exec_queue_set_lrc(q, lrc, i);
> +		struct xe_lrc *lrc;
> =20
> -			if (__lrc)
> -				xe_lrc_put(__lrc);
> -			__lrc =3D lrc;
> +		lrc =3D xe_lrc_create(q->hwe, q->vm, q->replay_state, xe_lrc_ring_size=
(),
> +				    q->msix_vec, xe_lrc_init_flags(q, exec_queue_flags));
> +		if (IS_ERR(lrc)) {
> +			err =3D PTR_ERR(lrc);
> +			goto err_lrc;
> +		}
> =20
> -		} while (marker !=3D xe_vf_migration_fixups_complete_count(q->gt));
> +		xe_exec_queue_set_lrc(q, lrc, i);
>  	}

[Severity: High]
Does removing the retry loop here leave LRC context registers with stale
pre-migration GGTT addresses?

Inside xe_lrc_init(), lrc->bo and lrc->seqno_bo finish GGTT pinning before
xe_lrc_ctx_init() runs.  xe_lrc_ctx_init() then copies
gt->default_lrc[hwe->class] and writes GGTT-derived addresses (memirq
pointers, ring/indirect ring state, WA BB, and indirect ctx) into the LRC
before __xe_exec_queue_init() publishes the LRC in q->lrc[i].

CPU0                              CPU1 (migration worker)
__xe_exec_queue_init()
  q->ops->init(q)
  xe_lrc_create()
    xe_bo_create_pin_map_novm()
    xe_lrc_ctx_init()
                                  vf_post_migration_fixups()
                                    xe_ggtt_shift_nodes()
                                    xe_gt_sriov_vf_default_lrcs_hwsp_rebase=
()
                                    xe_guc_contexts_hwsp_rebase()
                                      xe_exec_queue_get_lrc() =3D=3D NULL
  xe_exec_queue_set_lrc()         <-- stale GGTT addrs installed

Because xe_exec_queue_contexts_hwsp_rebase() skips NULL q->lrc[i] slots,
an LRC created during this window is never rebased, regressing
c692ae39e9fd ("drm/xe/vf: Redo LRC creation while in VF fixups") and
causing GPU hangs or GGTT corruption on submission.

> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> index 065247ed358b6..199b7a846ea30 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.c
> +++ b/drivers/gpu/drm/xe/xe_ggtt.c

[ ... ]

> @@ -1436,6 +1440,8 @@ static int __xe_ggtt_insert_bo_at(struct xe_ggtt *g=
gtt, struct xe_bo *bo,
>  		goto out;
>  	}
> =20
> +	marker =3D xe_gt_sriov_vf_wait_valid_ggtt(ggtt->tile->primary_gt);
> +

[Severity: High]
Is waiting only on ggtt->tile->primary_gt sufficient for media GTs?

primary_gt and media_gt run independent vf_post_migration_recovery()
workers with separate ggtt_need_fixes flags, fixups_complete_count
counters, and default_lrc[] buffers.  When xe->info.needs_shared_vf_gt_wq
is set, vf_post_migration_shutdown() explicitly defers media_gt recovery
until primary_gt finishes, so primary_gt can report a valid GGTT before
media_gt fixups have run.

Media exec queue creation then proceeds through __xe_ggtt_insert_bo_at()
without waiting for media_gt, copying unrebased media_gt->default_lrc[]
and issuing xe_ggtt_invalidate() while media_gt's GuC CT is still stopped,
causing media engine hangs or faults after VF migration.

[ ... ]

> @@ -1490,6 +1496,44 @@ static int __xe_ggtt_insert_bo_at(struct xe_ggtt *=
ggtt, struct xe_bo *bo,
>  	}
>  	mutex_unlock(&ggtt->lock);
> =20
> +	if (!err) {
> +		/*
> +		 * If VF migration happens during BO mapping, some PTE value writes may
> +		 * be ignored by HW. This can happen in case GGTT range changed; alrea=
dy
> +		 * set PTEs are moved by the VF restore, but xe_ggtt_map_bo() within VM
> +		 * may still loop at old position. To be sure, redo all PTE writes.
> +		 * Make this a loop as another VF migration could start immediately.
> +		 */
> +		while (marker !=3D xe_vf_migration_fixups_complete_count(ggtt->tile->p=
rimary_gt)) {

[Severity: High]
Can stale PTE writes during xe_ggtt_map_bo() overwrite another live BO's
GGTT entries when the old and new VF GGTT ranges overlap?

On the destination host, xe_ggtt_node_load() restores the VF's saved PTEs
into [new_start, new_start + full_size) tagged with the same VFID before
the vCPU resumes.  If VF migration happens while xe_ggtt_map_bo() holds
ggtt->lock with ggtt->start still at old_start, any writeq() that lands
inside the overlap targets a GSM slot owned by the same VFID, so hardware
accepts the write instead of ignoring it.

Because xe_ggtt_shift_nodes() only updates software ggtt->start and never
restores existing BOs' GSM PTEs, redoing xe_ggtt_map_bo() for the current
BO leaves the clobbered victim BO's GGTT mapping permanently corrupted.

> +			u16 cache_mode =3D bo->flags & XE_BO_FLAG_NEEDS_UC ?
> +					 XE_CACHE_NONE : XE_CACHE_WB;
> +			u16 pat_index =3D xe_cache_pat_idx(tile_to_xe(ggtt->tile), cache_mode=
);
> +			u64 pte =3D ggtt->pt_ops->pte_encode_flags(bo, pat_index);

[Severity: Low]
This duplicates the cache_mode/pat_index/pte calculation just above in
__xe_ggtt_insert_bo_at() (and in xe_ggtt_map_bo_unlocked()), even though
bo->flags and placement do not change across loop iterations.  Similarly,
the rel_start/rel_end rename earlier in __xe_ggtt_insert_bo_at() is unused
now that node reservation is no longer retried.

> +
> +			marker =3D xe_gt_sriov_vf_wait_valid_ggtt(ggtt->tile->primary_gt);
> +			/*
> +			 * Only abort fixing the PTEs if we're wedged; if the wait timeouts,
> +			 * the cause may be that VF migration recovery was just repeated or
> +			 * prolonged, so do not treat that as bailout condition.
> +			 *
> +			 * If the VF migration was detected, we can be sure that recovery
> +			 * will start or already has started. The recovery worker assures
> +			 * on finish that this loop will exit - either by marker or by wedge.
> +			 * These conditions ensure this will not be an infinite loop.
> +			 *
> +			 * If the driver got wedged around the VF migration recovery, we have
> +			 * no reason to care for a slight chance of not fully correct GGTT
> +			 * mapping, so return with success.
> +			 */
> +			if (xe_wedged(tile_to_xe(ggtt->tile)))
> +				break;

[Severity: High]
Can this loop spin forever in uninterruptible sleep during driver unload
or when wedged mode is disabled?

During PCI removal or unbind, vf_migration_fini() sets
recovery_teardown =3D true and cancels migration.worker without clearing
ggtt_need_fixes, waking migration.wq, or calling xe_wedge_declare().
Separately, when xe->wedged.mode =3D=3D XE_WEDGED_MODE_NEVER,
xe_wedge_declare() returns without setting xe->wedged.ref.

In either case, xe_vf_migration_fixups_complete_count() returns -1 forever
while wait_event_timeout() in xe_gt_sriov_vf_wait_valid_ggtt() sleeps
uninterruptibly for 5 seconds, fires xe_gt_WARN_ON(), and returns a
non-negative count, trapping the caller in D-state while holding BO
dma_resv and a runtime PM reference.

[Severity: Medium]
Can a waiter woken on migration recovery failure bypass this xe_wedged()
check and remap the BO with a stale ggtt->start?

On the fail path of vf_post_migration_recovery(),
vf_post_migration_abort() clears ggtt_need_fixes and wakes migration.wq
before xe_wedge_declare() sets xe->wedged.ref:

CPU0 (__xe_ggtt_insert_bo_at)     CPU1 (vf_post_migration_recovery)
xe_gt_sriov_vf_wait_valid_ggtt()
                                  fail:
                                    vf_post_migration_abort(gt)
                                      wake_up_all(&migration.wq)
if (xe_wedged(...))  <-- false
xe_ggtt_map_bo(...)  <-- stale GGTT
                                    xe_wedge_declare(xe, ...)

CPU0 then writes PTEs using the unrecovered ggtt->start and exits the loop
with err =3D=3D 0.  Calling xe_wedge_declare() before waking waiters (or
tracking recovery failure directly) would close this race.

> +
> +			mutex_lock(&ggtt->lock);
> +			xe_ggtt_map_bo(ggtt, bo->ggtt_node[tile_id], bo, pte);
> +			mutex_unlock(&ggtt->lock);
> +		}
> +	}

[Severity: Medium]
Should xe_ggtt_map_bo() be skipped when xe_gt_sriov_vf_wait_valid_ggtt()
times out?

When wait_event_timeout() expires, vf_valid_ggtt() is still false and
ggtt->start has not been updated, yet xe_gt_sriov_vf_wait_valid_ggtt()
only warns and returns fixups_complete_count.  __xe_ggtt_insert_bo_at()
then acquires ggtt->lock and writes BO PTEs at the stale pre-migration
offset on every timeout pass until recovery finishes.

> =20
>  	if (!err && bo->flags & XE_BO_FLAG_GGTT_INVALIDATE)
>  		xe_ggtt_invalidate(ggtt);

[Severity: Medium]
Can this GGTT TLB invalidation be silently dropped right after a
post-migration remap?

In vf_post_migration_recovery(), vf_post_migration_mark_fixups_done()
wakes migration.wq before vf_post_migration_rearm() restarts GuC CT and
before vf_post_migration_resfix_done() clears recovery_inprogress.  When
__xe_ggtt_insert_bo_at() wakes and reaches xe_ggtt_invalidate() in that
window, send_tlb_inval_ggtt() (or __guc_ct_send_locked() via
xe_gt_recovery_pending()) returns -ECANCELED, which xe_tlb_inval_issue()
silently squashes to 0, leaving stale GGTT TLB entries for the remapped
BO.

> diff --git a/drivers/gpu/drm/xe/xe_memirq.c b/drivers/gpu/drm/xe/xe_memir=
q.c
> index 3433518cc0952..e46f38f13d19d 100644
> --- a/drivers/gpu/drm/xe/xe_memirq.c
> +++ b/drivers/gpu/drm/xe/xe_memirq.c
> @@ -524,8 +524,14 @@ bool xe_memirq_guc_sw_int_0_irq_pending(struct xe_me=
mirq *memirq, struct xe_guc
>  {
>  	struct xe_gt *gt =3D guc_to_gt(guc);
>  	u32 offset =3D xe_gt_is_media_type(gt) ? ilog2(INTR_MGUC) : ilog2(INTR_=
GUC);
> -	struct iosys_map map =3D IOSYS_MAP_INIT_OFFSET(&memirq->bo->vmap,
> -						     XE_MEMIRQ_VECTOR_OFFSET(0, offset));
> +	struct iosys_map map;
> +
> +	/* protect for a call during driver probe */
> +	if (!iosys_map_is_set(&memirq->source))
> +		return false;
> +
> +	map =3D IOSYS_MAP_INIT_OFFSET(&memirq->bo->vmap,
> +				    XE_MEMIRQ_VECTOR_OFFSET(0, offset));

[Severity: High]
Can this dereference a freed memirq->bo during PCI hot-unplug or driver
unbind?

memirq_alloc_pages() allocates memirq->bo via
xe_managed_bo_create_pin_map(), and nothing clears memirq->source when
devm teardown frees memirq->bo via __xe_bo_unpin_map_no_vm().  Because
xe_exec_queue_create_ioctl() -> __xe_ggtt_insert_bo_at() does not hold
drm_dev_enter(), concurrent device removal can tear down memirq->bo and
unmap the GGTT BAR while the retry loop is still running:

CPU0 (ioctl)                      CPU1 (xe_pci_remove)
xe_exec_queue_create_ioctl()
  ...
  __xe_ggtt_insert_bo_at()
    wait_event_timeout()
                                  drm_dev_unplug()
                                  devres_release_all()
                                    vf_migration_fini()
                                    __xe_bo_unpin_map_no_vm(memirq->bo)
                                    dev_fini_ggtt()
    xe_memirq_guc_sw_int_0_irq_pending()
      &memirq->bo->vmap           <-- use-after-free
    xe_ggtt_map_bo()              <-- writes unmapped ggtt->gsm

Holding drm_dev_enter() around the wait/remap loop (or checking
XE_GGTT_FLAGS_ONLINE and clearing memirq->source before freeing
memirq->bo) would prevent both the use-after-free and unmapped BAR writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216152343.3332=
262-1-tomasz.lis@intel.com?part=3D1
