Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3DE606A322
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOh76BqT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B243A10E28A;
	Wed, 16 Dec 2026 13:55:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6111410E28A
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:55:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9BE062565;
 Wed, 16 Dec 2026 13:55:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA691F01562;
 Wed, 16 Dec 2026 13:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429333;
 bh=KsbpFKAXCu4KUqkJoG8E/ENq4wvmGwaIkvUT6UKIpzc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fOh76BqTgZMk1C5/i/oy84XWCNF4K9uDEbWvR7GNEexZeX80iAga+ICURijMvmnHf
 /LhwMHnXwuWK/LBuGE95YJcyfb7kavCmM8058V8o4qixu8kZha3Zkpg+scQ167I+9Q
 1betWjbWHi+IJgzUQY+hKXmL+wA8YYLrVcvD1/wu5ZrpCcTorMa6gfMBR38X/vn/3n
 B1imWwvlWVGqAVjjL9mgxrB93S1aYcE3S8L39jI7AZYYxi9AWCQmgydNtwSzR5M6oF
 Q4r+wtsAvz74W2jvBzt6YHvRx6tTuTJO+FwybVxiQ2ArVyXIby5xNi9MaaRwglpvs8
 jYL6gL3iJKv6g==
Message-ID: <sashiko-outbox-273116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 07/15] drm/xe/vf: Query and register VF GuC log buffer
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-24-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-24-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:55:32 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/xe/vf: devm LIFO unwind unpins guc->log.bo before
  vf_guc_fini_hw()
- [Medium] drm/xe/vf: missing GuC log size check and re-registration
  after migration
- [Medium] drm/xe/vf: unaligned GuC log size triggers BUG_ON in
  xe_guc_log_init()
- [Medium] drm/xe/vf: xe_guc_log_snapshot_capture() reads inaccessible
  or stale timestamp
- [Medium] drm/xe/vf: fatal xe_guc_log_init_vf() error in
  vf_uc_load_hw() wedges VF
- [Medium] drm/xe/vf: unlocked MMIO send in xe_guc_log_init_vf() races
  reset/migration
- [Low] drm/xe/vf: probe unwind frees guc->log.bo before
  guc_action_disable_ct()
- [Low] drm/xe/vf: xe_guc_log.c reaches into private
  gt->sriov.vf.debug_log state
- [Low] drm/xe/vf: contradictory and spurious xe_gt_warn() in
  guc_log_size()
- [Low] drm/xe/vf: unbounded GuC log size overflows offset in snapshot
  capture
--

commit 1aa91978b83c152400f8d739b36c7d9ff2d110be
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/vf: Query and register VF GuC log buffer

This patch queries the VF GuC log buffer size from GuC during VF
initialization, allocates the log BO when a non-zero size is returned,
and registers its GGTT address with GuC in vf_uc_load_hw().

> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 43076e9c5f89c..ab5cbc8f82984 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -839,6 +839,10 @@ int xe_guc_init(struct xe_guc *guc)
>  		if (!xe_gt_sriov_vf_debug_log_supported(gt))
>  			xe_gt_warn(gt, "VF debug logging is only supported >=3D 1.48.0 compat=
ibility version\n");
> =20
> +		ret =3D xe_guc_log_init(&guc->log);
> +		if (ret)
> +			goto out;
> +
>  		return 0;
>  	}

[Severity: High]
Does calling xe_guc_log_init() after registering vf_guc_fini_hw() unpin
and free guc->log.bo before GuC is reset on VF teardown?

In xe_guc_init(), devm_add_action_or_reset(..., vf_guc_fini_hw, guc) is
registered before xe_guc_log_init() allocates log->bo via
xe_managed_bo_create_pin_map().  Unlike native xe_guc_init_post_hwconfig(),
vf_guc_init_post_hwconfig() never moves vf_guc_fini_hw() after the GuC BO
allocations.

During VF unbind or module removal, devres LIFO unwind runs
__xe_bo_unpin_map_no_vm(log->bo) and invalidates its GGTT PTEs before
vf_guc_fini_hw() sends GUC_ACTION_VF2GUC_VF_RESET, leaving GuC able to
DMA-write into unmapped GGTT entries or freed pages.  Re-registering
vf_guc_fini_hw() after all VF GuC BO allocations (matching the native
path) avoids this.

[Severity: Low]
Can a probe failure between xe_uc_init() and xe_uc_init_post_hwconfig()
cause a use-after-free on guc->log.bo under CONFIG_DRM_XE_DEBUG?

Because xe_guc_log_init() runs after xe_guc_ct_init(), devres LIFO unwind
frees log->bo without clearing the pointer while CT is still enabled and
IRQs are installed:

probe thread                      kworker / <hardirq>
xe_uc_init()
  vf_guc_min_load_for_hwconfig()
... (probe fails before
     xe_uc_init_post_hwconfig)
__xe_bo_unpin_map_no_vm(log->bo)
                                  process_ct_dead()
                                    xe_guc_log_snapshot_capture()
                                      &log->bo->vmap  <-- use-after-free
guc_action_disable_ct()

Moving xe_guc_log_init() before xe_guc_ct_init() (as in the native path)
closes this window.

> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_=
log.c
> index 80d80393b05db..44898ad139a4a 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
[ ... ]
> @@ -812,14 +813,61 @@ void xe_guc_log_print_lfd(struct xe_guc_log *log, s=
truct drm_printer *p)
>  	xe_guc_log_snapshot_free(snapshot);
>  }
> =20
> +/**
> + * xe_guc_log_vf_supported() - Check if VF GuC log is supported
> + * @log: &log
> + *
> + * Returns: true if VF GuC log is enabled, false otherwise.
> + */
> +bool xe_guc_log_vf_supported(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt =3D log_to_gt(log);
> +
> +	if (!IS_SRIOV_VF(gt_to_xe(gt)))
> +		return false;
> +
> +	return gt->sriov.vf.debug_log.guc_log_enabled;
> +}

[Severity: Low]
Should xe_guc_log.c reach directly into gt->sriov.vf.debug_log?

Everywhere else in the driver, gt->sriov.vf is private to
xe_gt_sriov_vf.c, yet xe_gt_sriov_vf.c never accesses debug_log.  This
also duplicates state already represented by IS_SRIOV_VF(xe) && log->bo
(and guc_log_size() sets guc_log_enabled to true before log->bo is even
allocated).

[ ... ]

> +	if (!size) {
> +		xe_gt_warn(gt, "VF GuC log not enabled by PF\n");
> +		goto out;
> +	}

[Severity: Low]
Does this xe_gt_warn() fire both on older GuC versions and on every
default VF boot?

When xe_gt_sriov_vf_debug_log_supported() is false, xe_guc_init() already
warns about the GuC version and then calls xe_guc_log_init() anyway;
xe_gt_sriov_vf_guc_log_buff_size() sets size to 0 and returns 0, causing
a second, contradictory warning blaming the PF.  Even on GuC >=3D 1.48.0,
VF GuC logging is disabled by default on the PF, so logging at warning
level produces a spurious dmesg warning on every normal VF probe.

[ ... ]

>  int xe_guc_log_init(struct xe_guc_log *log)
>  {
>  	struct xe_device *xe =3D log_to_xe(log);
>  	struct xe_gt *gt =3D log_to_gt(log);
>  	struct xe_tile *tile =3D gt_to_tile(gt);
> +	size_t size =3D guc_log_size(gt);
>  	struct xe_bo *bo;
> =20
> -	bo =3D xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
> +	if (!size)
> +		return 0;
> +
> +	bo =3D xe_managed_bo_create_pin_map(xe, tile, size,
>  					  XE_BO_FLAG_SYSTEM |
>  					  XE_BO_FLAG_GGTT |
>  					  XE_BO_FLAG_GGTT_INVALIDATE |

[Severity: Medium]
Can passing an unaligned GuC-supplied size to
xe_managed_bo_create_pin_map() trigger BUG_ON() in
drm_gem_private_object_init()?

For ttm_bo_type_kernel system BOs, xe_bo_init_locked() neither rounds up
size nor rejects unaligned sizes before calling
drm_gem_private_object_init(), which executes
BUG_ON((size & (PAGE_SIZE - 1)) !=3D 0).  This panics during VF probe on
16 KiB or 64 KiB PAGE_SIZE kernels even for a valid 4 KiB-aligned log
size, or on 4 KiB kernels if GuC returns a non-page-aligned value.
Validating PAGE_SIZE alignment or applying PAGE_ALIGN() in size_t before
allocating avoids the panic.

[Severity: Low]
Should guc_log_size() enforce an upper bound on the u32 size returned by
GuC?

In xe_guc_log_snapshot_capture(), loop index i is int and
GUC_LOG_CHUNK_SIZE (SZ_2M) is int, so a buffer larger than 2 GiB
overflows i * GUC_LOG_CHUNK_SIZE to a negative value that sign-extends in
xe_map_memcpy_from() and reads out of bounds.  An unbounded size also
drives unbounded pinned memory and GFP_ATOMIC kmalloc() chunk allocations
in xe_guc_log_snapshot_alloc().

[Severity: Medium]
Now that log->bo is non-NULL on VFs, does xe_guc_log_snapshot_capture()
read inaccessible or stale GUC_PMTIMESTAMP registers?

Previously log->bo was NULL on VFs so xe_guc_log_snapshot_capture()
returned early.  Now it reaches xe_mmio_read64_2x32(&gt->mmio,
GUC_PMTIMESTAMP_LO), which diverts to xe_gt_sriov_vf_read32() because
those registers lack XE_REG_OPTION_VF.

GUC_PMTIMESTAMP_LO/HI are only in ver_35_runtime_regs[], so on
GRAPHICS_VER < 35 VFs (and during early CT_DEAD before
xe_gt_sriov_vf_query_runtime()) every snapshot triggers three
xe_gt_WARN() splats for inaccessible registers and records 0.  On
GRAPHICS_VER >=3D 35, pf_prepare_runtime_info() snapshots them once at PF
init as two unsynchronized 32-bit reads, so VF snapshots record a frozen
(and potentially torn) boot-time timestamp instead of a live one.

[ ... ]

> +int xe_guc_log_init_vf(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt =3D log_to_gt(log);
> +	struct xe_bo *bo =3D log->bo;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	if (!xe_guc_log_vf_supported(log))
> +		return 0;
> +
> +	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
> +}

[Severity: Medium]
What happens to the VF GuC log buffer after VF live migration?

vf_post_migration_fixups() shifts all VF GGTT nodes, including
guc->log.bo, via xe_gt_sriov_vf_query_config() -> vf_get_ggtt_info() ->
xe_ggtt_shift_nodes(), and vf_post_migration_rearm() never calls
xe_guc_log_init_vf().  Unlike GGTT, LMEM, contexts, and doorbells,
xe_gt_sriov_vf_query_config() also never re-checks
GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY against xe_bo_size(log->bo).

Migrating to a destination host with a larger PF GUC_LOG_SIZE leaves
log->bo undersized for GuC writes, and unless GuC firmware automatically
rebases GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY during VF restore, GuC
retains a stale pre-migration GGTT address.

> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index ff13f6e6ccb66..78500aa7a5f89 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c
[ ... ]
> @@ -298,6 +299,10 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>  	if (err)
>  		return err;
> =20
> +	err =3D xe_guc_log_init_vf(&uc->guc.log);
> +	if (err)
> +		return err;
> +
>  	return 0;
>  }

[Severity: Medium]
Can a failure in optional VF GuC log registration wedge the VF GPU on GT
reset or fail resume without unwinding CT and submission?

If the PF dynamically disables VF debug logging via sysfs (or after
migration to a PF with it disabled), a subsequent GT reset
(gt_reset_worker() -> do_gt_restart() -> vf_uc_load_hw()) still sees the
stale boot-time guc_log_enabled flag and sends the self-cfg KLV.  When
GuC rejects it, returning the error from vf_uc_load_hw() leaves CT and
submission enabled and causes gt_reset_worker() to call
xe_wedge_declare(), permanently wedging the VF.

Registering at the very end of vf_uc_load_hw() also means failures during
connect, opt-in features, submission enable, or default LRC recording
happen before GuC has the log buffer address.  Registering alongside the
other self-cfg KLVs and degrading gracefully on error avoids both issues.

[Severity: Medium]
Can the unlocked MMIO send in xe_guc_log_init_vf() race with GT reset or
VF migration recovery?

Unlike earlier self-cfg calls in vf_uc_load_hw(), xe_guc_log_init_vf()
runs after CT, IRQs, submission, and default LRC jobs are active.  On
probe (xe_gt_init()) and resume (xe_gt_resume()), vf_uc_load_hw() runs
outside gt->ordered_wq, while gt_reset_worker() and
migration_worker_func() execute on gt->ordered_wq and share the unlocked
VF_SW_FLAG / MED_VF_SW_FLAG mailbox in xe_guc_mmio_send_recv():

probe / resume thread             gt->ordered_wq
vf_uc_load_hw()
  xe_guc_enable_communication()
  xe_guc_submit_enable()
  xe_gt_record_default_lrcs()
                                  migration_worker_func()
                                    xe_gt_sriov_vf_query_config()
  xe_guc_log_init_vf()
    xe_bo_ggtt_addr(bo)
                                      xe_ggtt_shift_nodes()
    xe_guc_mmio_send()  <-- clobbers VF_SW_FLAG / stale GGTT addr
                                      xe_guc_mmio_send_recv()

Concurrent MMIO writes corrupt in-flight HXG requests and replies (which
can wedge the VF), and a race with xe_ggtt_shift_nodes() can register a
stale pre-migration GGTT address.  The same mailbox race also occurs if a
G2H error triggers gt_reset_worker() -> xe_gt_sriov_vf_reset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D7
