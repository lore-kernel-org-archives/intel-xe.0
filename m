Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F951606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCIYQp2J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7077112933;
	Wed, 16 Dec 2026 14:02:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11E4011293B
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 14:02:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E4EEF40304;
 Wed, 16 Dec 2026 14:02:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68C31F00936;
 Wed, 16 Dec 2026 14:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429734;
 bh=chPD9sa74DtsPaqqES/LFbJtAjcCtW/tAlxaxo+YaYk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mCIYQp2JpI11Htpzy8LPboQuTAOFQsh3FgCq1ld8eAim0gbzDLenKb59NCvDiLJ2p
 HDptvVD1W0zpyfMQn1XG+VZs7Ko6JFouVgBOb970zhpYNFn7WnuFYq09rry2SPqpCe
 KeNvg27J6QE7TJQj3MOC76DqtkpUa7V36v+eJ6wPH6vMgJVSaQcDElHLGF/PoZWZWN
 g7oYIfxR2COFfW/ANvu9ceGrnFgfN6fxrTA3N6OQmQoh5lQOZQm/Dq/mPi19CGiIUk
 031IIqVZSLdv1DZfpajeyox22VeudatNwrFt/BPf9FZi3LB6t9zX+KVwOgMlTZN8k1
 CFrqrbYcHhhsQ==
Message-ID: <sashiko-outbox-273144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 14/15] drm/xe/guc: Allow VF to process error state from
 captured list
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-31-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-31-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:02:14 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] drm/xe: NULL deref in
  xe_guc_capture_get_matching_and_lock() on VF
- [High] drm/xe: GGTT BO and node leak on VF reset/resume in
  xe_guc_capture_vf_init()
- [High] drm/xe: unsynchronized guc->capture reinit races in
  xe_guc_capture_vf_init()
- [High] drm/xe: xe_hw_engine_snapshot_capture() VF return breaks dump
  and leaks nodes
- [High] drm/xe/guc: VF state capture notify rejected with -EPROTO by
  capture handler
- [Medium] drm/xe: missing bounds checks in
  guc_capture_process_output_vf()
- [Medium] drm/xe/guc: guc_capture_process_output_vf() ignores
  wrap_offset and full flag
--

commit fd4ae65e786249a1430cdae238f140ea6f677aa9
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/guc: Allow VF to process error state from captured list

This commit removes the SR-IOV VF early returns from
xe_guc_capture_get_matching_and_lock() and
xe_engine_snapshot_capture_for_queue() so VFs can match and dump
GuC-captured engine state in devcoredump.

> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_=
guc_capture.c
> index ea47aa3ee35c2..80c3cb3ef4825 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -2073,9 +2073,6 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec=
_queue *q)
>  	if (!xe_device_uc_enabled(xe))
>  		return NULL;
> =20
> -	if (IS_SRIOV_VF(xe))
> -		return NULL;
> -
>  	ss =3D &xe->devcoredump.snapshot;
>  	if (ss->matched_node && ss->matched_node->source =3D=3D XE_ENGINE_CAPTU=
RE_SOURCE_GUC)
>  		return ss->matched_node;

[Severity: Critical]
Can removing the IS_SRIOV_VF() guard cause a NULL pointer dereference on
guc->capture?

On VFs, xe_guc_init() returns before calling xe_guc_capture_init(), and
xe_guc_capture_vf_init() returns 0 without allocating guc->capture when GuC
is older than 70.85.0 or the PF leaves the capture buffer size at 0.  On any
VF job timeout, guc_exec_queue_timedout_job() calls
xe_guc_capture_get_matching_and_lock(), which then dereferences
guc->capture->outlist and panics the guest kernel.

Checking if (!guc->capture) before traversing outlist, as
xe_guc_capture_process() does, would avoid this.

[Severity: High]
Are accesses to guc->capture and its lists synchronized against
xe_guc_capture_vf_init() running on GT reset or resume?

vf_uc_load_hw() enables G2H CT communication and then calls
xe_guc_capture_vf_init() on every VF GT reset and resume without holding
coredump->lock, flushing coredump->snapshot.work, or holding guc->ct.lock.
Because xe_guc_capture_init() publishes guc->capture before initializing
outlist and cachelist, enabling xe_guc_capture_get_matching_and_lock() on
VFs exposes a NULL pointer dereference:

CPU0 (gt_reset_worker)                CPU1 (TDR / devcoredump)
vf_gt_restart()
  ...
  xe_guc_capture_vf_init()
    xe_guc_capture_init()
      guc->capture =3D drmm_kzalloc(...)
                                      xe_guc_capture_get_matching_and_lock()
                                        list_for_each_entry_safe(...,
                                          &guc->capture->outlist, ...)
                                          <-- NULL pointer dereference
      INIT_LIST_HEAD(&guc->capture->outlist)

Two related races also exist in xe_guc_capture_vf_init() from commit
"drm/xe/vf: Query and register debug state capture buffer": it registers the
capture buffer with GuC while CT is already active before setting capture.b=
o,
capture.enabled, and max_mmio_per_node, so an early notification can hit a
NULL or stale capture.bo; and guc_capture_create_prealloc_nodes() appends to
cachelist unlocked while xe_guc_capture_put_matched_nodes() can concurrently
mutate the same list.

[Severity: High]
Does xe_guc_capture_vf_init() leak the pinned GGTT capture BO and
preallocated capture nodes on every VF GT reset and resume?

Both gt_reset_worker() and xe_gt_resume() run do_gt_restart() ->
vf_gt_restart() -> xe_uc_load_hw() -> xe_guc_capture_vf_init().  That
function, added in commit "drm/xe/vf: Query and register debug state capture
buffer", never checks whether guc->capture or
gt->sriov.vf.debug_log.capture.bo was already initialized.

On each reset or resume, it overwrites both pointers with fresh
drmm_kzalloc() and xe_managed_bo_create_pin_map() allocations and
preallocates another 1,536 capture nodes, leaking pinned GGTT space and
memory until device removal while orphaning any active devcoredump
matched_node.

[Severity: High]
Will GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE notifications ever popula=
te
guc->capture->outlist?

GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE is defined as a 1-dword
header-only HXG event, so process_g2h_msg() strips the header and passes
adj_len =3D 0 to xe_guc_error_capture_handler(), which was wired up in comm=
it
"drm/xe/guc: Handle GuC debug state capture notification for VF".

xe_guc_error_capture_handler() rejects any length other than
XE_GUC_ACTION_STATE_CAPTURE_NOTIFICATION_DATA_LEN (1) with -EPROTO before
calling xe_guc_capture_process(), so every VF capture notification is dropp=
ed
and outlist stays empty.

[Severity: Medium]
Can malformed buffer state in the shared VF capture BO cause an out-of-boun=
ds
read or stack buffer overflow in guc_capture_log_remove_bytes()?

guc_capture_process_output_vf(), introduced in commit "drm/xe/guc: Handle G=
uC
debug state capture notification for VF", copies log_buf_state_local.size,
start_ptr, and end_ptr directly into buf without validating them against
xe_bo_size(capture.bo) - XE_GUC_LOG_EVENT_DATA_OFFSET or checking rd <=3D s=
ize
and wr <=3D size, and xe_guc_capture_vf_init() does not verify that the
allocated BO size exceeds XE_GUC_LOG_EVENT_DATA_OFFSET.

If rd exceeds both size and wr, guc_capture_buf_cnt_to_end() returns a
negative int avail, making copy_size negative in
guc_capture_log_remove_bytes() and sign-extending to a huge size_t in
xe_map_memcpy_from(), overflowing stack buffers in
guc_capture_extract_reglists().

[Severity: Medium]
Does guc_capture_process_output_vf() handle wrap_offset and
GUC_LOG_BUFFER_STATE_FULL from struct guc_debug_snapshot_buffer_state_vf?

Commit "drm/xe/guc: Handle GuC debug state capture notification for VF"
initializes buf.size from log_buf_state_local.size and ignores both
wrap_offset and flags.  When the ring wraps with wrap_offset < size,
guc_capture_buf_cnt_to_end() reads unwritten padding in [wrap_offset, size)
as capture records, corrupting parsed state or failing with -EIO.

When the buffer is full (start_ptr =3D=3D end_ptr with GUC_LOG_BUFFER_STATE=
_FULL
set), guc_capture_buf_cnt() returns 0, causing guc_capture_extract_reglists=
()
to return -ENODATA and drop the capture without clearing
GUC_LOG_BUFFER_STATE_FULL.

> @@ -2128,9 +2125,6 @@ xe_engine_snapshot_capture_for_queue(struct xe_exec=
_queue *q)
>  	enum xe_hw_engine_id id;
>  	u32 adj_logical_mask =3D q->logical_mask;
> =20
> -	if (IS_SRIOV_VF(xe))
> -		return;
> -
>  	for_each_hw_engine(hwe, q->gt, id) {
>  		if (hwe->class !=3D q->hwe->class ||
>  		    !(BIT(hwe->logical_instance) & adj_logical_mask)) {

[Severity: High]
Does the remaining IS_SRIOV_VF() early return in
xe_hw_engine_snapshot_capture() prevent MMIO capture output and leak locked
capture nodes?

drivers/gpu/drm/xe/xe_hw_engine.c:xe_hw_engine_snapshot_capture() {
    ...
	/* no more VF accessible data below this point */
	if (IS_SRIOV_VF(gt_to_xe(hwe->gt)))
		return snapshot;

	if (q) {
		/* If got guc capture, set source to GuC */
		node =3D xe_guc_capture_get_matching_and_lock(q);
    ...
}

When GuC delivers a capture before TDR runs, guc_exec_queue_timedout_job()
calls xe_guc_capture_get_matching_and_lock(), locking the node without
storing matched_node, and skips the early snapshot.  Later,
devcoredump_snapshot() calls xe_engine_snapshot_capture_for_queue() ->
xe_hw_engine_snapshot_capture(), which returns early on VF before setting
coredump->snapshot.matched_node.

As a result, xe_engine_snapshot_print() prints no MMIO registers, and
xe_guc_capture_put_matched_nodes() never unlocks or frees the node,
permanently leaking it from the fixed PREALLOC_NODES_MAX_COUNT pool on every
hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D14
