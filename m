Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D977606A33B
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMzPFYYZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 337CF112909;
	Wed, 16 Dec 2026 13:48:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B80A112909
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:48:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 707F162511;
 Wed, 16 Dec 2026 13:48:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094101F01562;
 Wed, 16 Dec 2026 13:48:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428929;
 bh=fNTNVi/miX2/nWthtDHLNHV4hBdhAcAu85z7Unjn/FA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IMzPFYYZWWvktPfz5Q/OIPjngc/aRSKCZe2Mpuo+JQhvMeYIiIh0H+biKwfUoLh4R
 hqP+BSJRvFt51bQRsRfjExwPiUTFLAtRM2QKqO2z/JZ1PcVlyFApLABCXqFTnJNKrf
 Gkp6peIkh5zju3xcD7KVZc4iCn09oMABdX2O6Fs+JYz60W2cv4drEcfmYsA9m0jTN8
 61POdeQouQjfWUAkt8wOXhnOP7N4EVYpV45TP9T15HzkmTDMrODsTOOXFcfQq/xLYB
 l32IocIa7hOUxmP9fRaiUPKUWpKfDaggIWrUJYYumyZtoZGDRcjAlSbzWXNOjLKBb7
 J70AbrtK3Ew3Q==
Message-ID: <sashiko-outbox-273107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 08/15] drm/xe/guc: Request GuC log snapshots from VFs
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-25-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-25-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:48:48 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/xe: inverted completion check in xe_guc_log_vf_handler()
- [High] drm/xe: inverted wait timeout check in
  guc_log_vf_request_snapshot_ct_locked()
- [High] drm/xe: VF log CTB request sent as FAST_REQUEST via
  xe_guc_ct_send()
- [Medium] drm/xe: uninitialized vf_log_ready in xe_guc_log_vf_handler()
- [Medium] drm/xe: unlocked reinit_completion() race with delayed VF log
  G2H events
- [Medium] drm/xe: unsafe cast of private drm_printer arg in
  guc_log_vf_capture()
- [Medium] drm/xe: vf_log_capture_lock dropped before
  xe_guc_log_snapshot_capture()
- [Medium] drm/xe: reinit_completion() race with delayed G2H complete()
  in VF log capture
- [Medium] drm/xe: unsynchronized VF log MMIO send and CTB wait race
  with GT reset
- [Medium] drm/xe: VF GuC log snapshot reads GUC_PMTIMESTAMP via static
  runtime cache
- [Low] drm/xe: seq_file buffer size underestimated in
  guc_log_vf_capture()
--

commit 6d2a4e90ace2004626c3ab45f807d48e9b7a1b4c
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/guc: Request GuC log snapshots from VFs

This commit exposes the guc_log debugfs file on SR-IOV VFs and adds
CTB and MMIO paths to request GuC log snapshots from the GuC before
dumping the VF log buffer.

> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_=
log.c
> index 44898ad139a4a..a3155978b251a 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c

[ ... ]

> @@ -224,8 +226,15 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capt=
ure(struct xe_guc_log *log,
> =20
>  	snapshot->ktime =3D ktime_get_boottime_ns();
>  	snapshot->level =3D log->level;
> -	snapshot->ver_found =3D guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> -	snapshot->ver_want =3D guc->fw.versions.wanted;
> +
> +	if (!IS_SRIOV_VF(xe)) {
> +		snapshot->ver_found =3D guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> +		snapshot->ver_want =3D guc->fw.versions.wanted;
> +	} else {
> +		snapshot->ver_found =3D gt->sriov.vf.guc_version;
> +		snapshot->ver_want =3D gt->sriov.vf.wanted_guc_version;
> +	}
> +
>  	snapshot->path =3D guc->fw.path;
> =20
>  	return snapshot;

[Severity: Medium]
Does xe_guc_log_snapshot_capture() read a valid GuC timestamp on VFs?

Just above this hunk, xe_mmio_read64_2x32(&gt->mmio, GUC_PMTIMESTAMP_LO)
runs unconditionally on VFs because xe_force_wake_get() is a no-op there.
GUC_PMTIMESTAMP_LO and GUC_PMTIMESTAMP_HI lack XE_REG_OPTION_VF, so
xe_mmio_read32() diverts VF reads to the cached runtime register table in
xe_gt_sriov_vf_read32().

On GRAPHICS_VER < 35 platforms, those registers are absent from the PF
runtime table, causing xe_gt_WARN() splats under CONFIG_DRM_XE_DEBUG and
leaving snapshot->stamp as 0.  On GRAPHICS_VER >=3D 35, the PF snapshots
them once at init via read_many() without 64-bit rollover protection, so
VF log snapshots always report a frozen boot-time timestamp.

[ ... ]

> +static int guc_log_vf_capture(struct xe_guc_log *log, struct drm_printer=
 *p)
> +{
> +	size_t size =3D guc_log_vf_size(log);
> +	struct seq_file *m =3D p->arg;
> +	char *buf;
> +
> +	if (!IS_SRIOV_VF(log_to_xe(log)))
> +		return 0;
> +
> +	size =3D guc_log_vf_size(log);
> +	if (!size) {
> +		drm_printf(p, "GuC log capture from VF is not supported!!!\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +#if IS_ENABLED(CONFIG_DRM_XE_COMPRESS_DUMP)
> +	size =3D max(size, zstd_compress_bound(size));
> +#endif
> +
> +	/*
> +	 * Check the remaining space before asking the GuC to copy the log.
> +	 * seq_file treats an exactly full buffer as overflow. Mark it as
> +	 * overflowed and return -EFBIG to skip capture on this pass rather
> +	 * than request a new snapshot each time seq_file grows the buffer.
> +	 */
> +	if (seq_get_buf(m, &buf) <=3D size) {
> +		seq_commit(m, -1);
> +		return -EFBIG;
> +	}
> +
> +	return xe_guc_log_vf_request_snapshot(log);
> +}

[Severity: Medium]
Can guc_log_vf_capture() safely cast p->arg to struct seq_file *?

drm_printer.arg is private and varies by printer type; xe_guc_log_print()
is a public generic printer helper already called by
xe_guc_log_print_dmesg() with a drm_line_printer whose arg points to a
stack-allocated struct drm_printer.  Calling xe_guc_log_print() on a VF
with any non-seq_file printer will read out-of-bounds stack memory in
seq_get_buf(), hit BUG_ON(m->count > m->size), or corrupt the stack in
seq_commit(m, -1).

The seq_file buffer pre-sizing should live in the debugfs callback in
xe_guc_debugfs.c where struct seq_file *m is directly available.

[Severity: Low]
Does the seq_get_buf(m, &buf) <=3D size check account for ASCII85 expansion
and text headers?

xe_guc_print_blob() prints text metadata headers and ASCII85-encodes the
payload (up to 5 bytes per 4 binary bytes), while size is only the raw or
zstd_compress_bound() binary length.  When uncompressed or incompressible
output exceeds the power-of-two seq_file buffer that passed the check,
seq_file still overflows and triggers a redundant second snapshot request.

Also, guc_log_vf_size(log) is called twice at the start of
guc_log_vf_capture().

>  int xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
>  {

[ ... ]

>  	drm_printf(p, "**** GuC Log ****\n");
> =20
>  	snapshot =3D xe_guc_log_snapshot_capture(log, false);

[Severity: Medium]
Can two concurrent VF guc_log readers corrupt each other's snapshot?

xe_guc_log_vf_request_snapshot() releases log->vf_log_capture_lock before
returning to xe_guc_log_print(), so xe_guc_log_snapshot_capture() copies
chunks out of log->bo unlocked:

Reader 1                          Reader 2
xe_guc_log_vf_request_snapshot()
  lock(&vf_log_capture_lock)
  ... GuC fills log->bo ...
  unlock(&vf_log_capture_lock)
xe_guc_log_snapshot_capture()     xe_guc_log_vf_request_snapshot()
                                    lock(&vf_log_capture_lock)
                                    ... GuC overwrites log->bo ...
  xe_map_memcpy_from(log->bo)       <-- torn log snapshot

Holding vf_log_capture_lock across both the GuC request and
xe_guc_log_snapshot_capture() would prevent GuC from overwriting log->bo
mid-copy.

[ ... ]

> +int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len)
> +{
> +	xe_gt_assert(log_to_gt(log), IS_SRIOV_VF(log_to_xe(log)));

[Severity: Medium]
What happens if GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY arrives on a PF or
on a VF where VF GuC logging is disabled?

xe_guc_log_init() returns early when guc_log_size(gt) is 0 and skips
init_completion(&log->vf_log_ready) on PF/native devices, leaving
vf_log_ready.wait.task_list zero-initialized.  Because process_g2h_msg()
dispatches this action unconditionally and xe_gt_assert() compiles out
without CONFIG_DRM_XE_DEBUG, calling complete(&log->vf_log_ready) once the
check below is fixed will hit a NULL pointer dereference in
swake_up_locked().

Unlike sibling SR-IOV G2H handlers, this handler also omits runtime
IS_SRIOV_VF(), xe_guc_log_vf_supported(), and message length/MBZ checks.

> +
> +	if (READ_ONCE(log->vf_log_ready.done))
> +		complete(&log->vf_log_ready);
> +
> +	return 0;
> +}

[Severity: High]
Isn't this completion check inverted?

guc_log_vf_request_snapshot_ct_locked() resets log->vf_log_ready.done to 0
with reinit_completion() before waiting, so READ_ONCE(log->vf_log_ready.don=
e)
is false whenever a caller is waiting and complete() is never called.
Reading struct completion.done directly also reaches into a private field;
once VF log support is verified, complete(&log->vf_log_ready) should be
called unconditionally.

[ ... ]

> +	reinit_completion(&log->vf_log_ready);

[Severity: Medium]
Can a delayed G2H notification from a prior timed-out or interrupted
request wake the next VF log request early?

If a first reader times out or is interrupted by a signal, it releases
vf_log_capture_lock while GuC may still send the notification for that
request:

Reader 1 / Reader 2               g2h_worker
Reader 1: sends request 1
Reader 1: times out / -ERESTARTSYS
Reader 1: unlock(&vf_log_capture_lock)
Reader 2: lock(&vf_log_capture_lock)
Reader 2: reinit_completion()
Reader 2: sends request 2
                                  xe_guc_log_vf_handler() (for req 1)
                                    complete(&vf_log_ready)
Reader 2: wakes up early          <-- GuC still DMA-writing req 2
Reader 2: xe_guc_log_snapshot_capture()

Because requests carry no sequence correlation, Reader 2 copies log->bo
while GuC is still writing the second snapshot, producing a torn dump.

[Severity: Medium]
Does reinit_completion(&log->vf_log_ready) have a data race with
complete(&log->vf_log_ready) on g2h_worker?

reinit_completion() performs an unlocked plain store (x->done =3D 0), while
xe_guc_log_vf_handler() runs asynchronously under ct->lock without
vf_log_capture_lock and updates x->done under x->wait.lock.  If a delayed
G2H notification from a prior timed-out or interrupted request arrives
during reinit_completion(), the concurrent store can race with complete()
and lose a completion or wake the next waiter prematurely.

> +	ret =3D xe_guc_ct_send(&guc->ct, action, ARRAY_SIZE(action), 0, 0);

[Severity: High]
Does xe_guc_ct_send() violate the GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS ABI
and risk killing the CT channel?

abi/guc_actions_sriov_abi.h defines GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS as
GUC_HXG_TYPE_REQUEST expecting a GUC_HXG_TYPE_RESPONSE_SUCCESS reply.
Calling xe_guc_ct_send() passes g2h_fence =3D NULL (want_response =3D false)
and reserves no G2H credits, so h2g_write() encodes the message as
GUC_HXG_TYPE_FAST_REQUEST with CT_SEQNO_UNTRACKED; any G2H response from
GuC then triggers CT_DEAD in parse_g2h_response().

Using xe_guc_ct_send_block() would send GUC_HXG_TYPE_REQUEST with a
tracked fence and handle response, busy, and retry replies properly.

> +	ret =3D wait_for_completion_interruptible_timeout(&log->vf_log_ready,
> +							GUC_LOG_VF_READY_TIMEOUT);
> +	if (ret =3D=3D -ERESTARTSYS) {
> +		xe_gt_err(gt, "Guc log capture is interrupted!\n");
> +		return -ERESTART;
> +	} else if (ret) {
> +		xe_gt_err(gt, "Timedout waiting for Guc log capture!\n");
> +		return -ETIMEDOUT;
> +	}
> +	return 0;

[Severity: High]
Isn't the timeout check inverted here?

wait_for_completion_interruptible_timeout() returns 0 on timeout and
positive remaining jiffies on success, so else if (ret) fails every
timely completion with -ETIMEDOUT while treating an actual timeout as
success and dumping stale log->bo contents.  This should be else if (!ret).

Also, signal interruption returns -ERESTART (errno 85) instead of
-ERESTARTSYS, and xe_guc_log_print() returns 0 on all error paths even
though its return type was changed from void to int.

[ ... ]

> +	guard(mutex)(&log->vf_log_capture_lock);
> +
> +	if (xe_guc_ct_enabled(&guc->ct))
> +		return guc_log_vf_request_snapshot_ct_locked(log);
> +	else
> +		return guc_log_vf_request_snapshot_mmio_locked(log);
> +}

[Severity: Medium]
As reported by Ceraolo Spurio, Daniele on RFC [1], what happens if a GT
reset or VF post-migration recovery runs concurrently with a VF GuC log
request?

xe_guc_mmio_send_recv() accesses VF_SW_FLAG / MED_VF_SW_FLAG with no
lock, relying on callers being serialized on gt->ordered_wq.  When
gt_reset_worker() or vf_post_migration_recovery() stops CT before issuing
critical MMIO HXG commands, a concurrent debugfs read sees
!xe_guc_ct_enabled(&guc->ct) and falls back to MMIO:

gt_reset_worker()                 debugfs guc_log reader
xe_uc_stop(&gt->uc)
  ... CT state disabled ...
                                  !xe_guc_ct_enabled(&guc->ct)
do_gt_reset()                     guc_log_vf_request_snapshot_mmio_locked()
  xe_guc_mmio_send_recv()           xe_guc_mmio_send_recv()
    write VF_SW_FLAG(...)             write VF_SW_FLAG(...)  <-- corrupts H=
XG
  err -> xe_wedge_declare()

Corrupting those reset or migration MMIO transactions wedges the VF
device.  In addition, if a GT reset occurs while a caller is already
waiting on log->vf_log_ready in CTB mode, nothing cancels or wakes the
waiter, stalling it for the full 2-second timeout while holding
vf_log_capture_lock.

[1] https://lore.kernel.org/r/fd56788a-14b9-47ee-93c4-98f6599f4bf4@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D8
