Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AD8606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imWR5myK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE6E71128F1;
	Wed, 16 Dec 2026 13:59:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD13E1128F1
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:59:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 93B5644DE3;
 Wed, 16 Dec 2026 13:59:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9091F00936;
 Wed, 16 Dec 2026 13:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429557;
 bh=u9Ym6zIi/b0F8yeVUrXQZ637Fl/gRzoBtVnL6gPA4Pk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=imWR5myK0F9i106TObuFEIj3Qpra7WD9LGhf7WJKWNQ990K0xCzH6+CinQN8EkfyQ
 JiEn2CjLrhCCjRTmnJW6feRrzokQCNRmUXMpzcaaIJmSPQpExtsyIOeN635+V6laZ9
 aGrWRVwG94LNRX72zrxXGJPrXpF2NPKHcNlZIggsdADLJvPfoN4UkaEjMGirlmMNn5
 y671WfIM1yiEjSDqIo62QhkytuCAvmFyhSMctQ4tYnk7BjlgmzP1/vZry8anCtOXld
 0H+YVKSnhgjQ54JXHYNxwInmdLlce0hRJCjxU0SunodAzDfGQWdKXEUyL7HhNXi+/b
 uGTgIaMYgYbxA==
Message-ID: <sashiko-outbox-273134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 13/15] drm/xe/guc: Handle GuC debug state capture
 notification for VF
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-30-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-30-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:59:16 +0000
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
- [High] drm/xe: VF debug state capture G2H fails with -EPROTO and kills
  CT
- [High] drm/xe: xe_guc_capture_vf_init() leaks capture BOs and drmm
  state on reset
- [High] drm/xe: unlocked race between xe_guc_capture_vf_init() and
  g2h_worker
- [Medium] drm/xe: guc_capture_process_output_vf() ignores wrap_offset
  and FULL/OVERFLOW
- [Medium] drm/xe: guc_capture_process_output_vf() lacks runtime
  NULL/enabled BO checks
- [Medium] drm/xe: unvalidated VF header bounds cause OOB read/overflow
  in capture parser
- [Medium] drm/xe: devm teardown-order UAF on VF capture.bo before CT
  and IRQs stop
- [Medium] drm/xe: missing DMA barriers and start_ptr race in VF capture
  processing
- [Low] drm/xe: bitfields, missing bits.h, and inaccurate VF DOC in
  guc_log_abi.h
- [Low] drm/xe: unused local variable uc in
  guc_capture_process_output_vf()
- [Low] drm/xe: dead xe_guc_capture_vf_handler(), unused uc, and stale
  commit msg
--

commit e5666bc63137a362ef6671ff0040a10a02c7f0e7
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/guc: Handle GuC debug state capture notification for VF

This commit defines the VF debug state capture buffer state header in
guc_log_abi.h, adds guc_capture_process_output_vf() to extract VF error
capture data, and routes GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE to
xe_guc_error_capture_handler().

> diff --git a/drivers/gpu/drm/xe/abi/guc_log_abi.h b/drivers/gpu/drm/xe/ab=
i/guc_log_abi.h
> index fbf212d59a40e..31d353b6d426a 100644
> --- a/drivers/gpu/drm/xe/abi/guc_log_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_log_abi.h
> @@ -42,6 +42,44 @@
>   *  +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+ Total: GUC_LOG_SIZE
>   */
> =20
> +/**
> + * DOC: GuC Log buffer and capture dump state Layout for VF

[ ... ]

> + *  +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+         0000h
> + *  |    Crash dump state header    |           ^
> + *  +-------------------------------+ 32B       |
> + *  |                               |           |
> + *  |            Reserved           |           4KB
> + *  |                               |           |
> + *  |                               |           v
> + *  +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+ <--- STATE_CAPTURE_OFFSET

[ ... ]

> @@ -106,4 +144,61 @@ struct guc_log_buffer_state {
>  	u32 version;
>  } __packed;
> =20
> +/**
> + * struct guc_debug_snapshot_buffer_state_vf - guc debug capture snapshot

[ ... ]

> +struct guc_debug_snapshot_buffer_state_vf {
> +	/** @marker: buffer state start marker */
> +	u32 marker[2];
> +	/** @version: The version of the this structure */
> +	struct {
> +		/** @version.minor: Minor version number  */
> +		u32 minor:8;
> +		/** @version.major: Major version number */
> +		u32 major:8;
> +		/** @version.reserved: Reserved for future use */
> +		u32 reserved:16;
> +	} __packed version;

[ ... ]

> +	u32 flags;
> +#define        GUC_LOG_BUFFER_STATE_FULL       BIT(0)
> +#define        GUC_LOG_BUFFER_STATE_OVERFLOW   BIT(1)

[Severity: Low]
Should version be a plain u32 with GENMASK() definitions instead of C
bitfields?  C bitfield layout reverses bit positions on big-endian
architectures, and all other Xe firmware ABI headers avoid them.

In addition, GUC_LOG_BUFFER_STATE_FULL and GUC_LOG_BUFFER_STATE_OVERFLOW use
BIT(), but guc_log_abi.h does not include linux/bits.h.  The new VF layout
DOC comment also shows the state header as 32B instead of 36B (9 u32 fields=
),
labels the capture header as "Crash dump state header", and names the 4KB
offset STATE_CAPTURE_OFFSET even though guc_capture_process_output_vf() uses
XE_GUC_LOG_EVENT_DATA_OFFSET.

> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_=
guc_capture.c
> index 57ebd11298188..ea47aa3ee35c2 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c

[ ... ]

> @@ -1502,6 +1505,48 @@ static int __guc_capture_flushlog_complete(struct =
xe_guc *guc)
>  	return xe_guc_ct_send_g2h_handler(&guc->ct, action, ARRAY_SIZE(action));
>  }
> =20
> +static void guc_capture_process_output_vf(struct xe_guc *guc)
> +{
> +	struct guc_debug_snapshot_buffer_state_vf log_buf_state_local;
> +	struct xe_uc *uc =3D container_of(guc, typeof(*uc), guc);

[Severity: Low]
uc is declared and initialized here, but never used in
guc_capture_process_output_vf().

> +	u32 src_data_offset =3D XE_GUC_LOG_EVENT_DATA_OFFSET;
> +	struct __guc_capture_bufstate buf;
> +	struct xe_gt *gt =3D guc_to_gt(guc);
> +	int ret;
> +
> +	xe_gt_assert(gt, xe_gt_sriov_vf_debug_log_supported(gt));
> +	xe_gt_assert(gt, gt->sriov.vf.debug_log.capture.bo);
> +	xe_gt_assert(gt, gt->sriov.vf.debug_log.capture.enabled);

[Severity: Medium]
Can guc_capture_process_output_vf() dereference a NULL capture.bo?

xe_gt_assert() compiles out when CONFIG_DRM_XE_DEBUG is disabled and does n=
ot
return when enabled.  xe_guc_capture_process() only checks guc->capture,
which xe_guc_capture_vf_init() sets before assigning capture.bo and leaves
non-NULL if BO allocation or registration fails.  A runtime guard returning
early when !capture.enabled or !capture.bo is needed before dereferencing
capture.bo->vmap.

> +	/*
> +	 * Make a copy of the state structure, inside GuC log buffer
> +	 * (which is uncached mapped), on the stack to avoid reading
> +	 * from it multiple times.
> +	 */
> +	xe_map_memcpy_from(guc_to_xe(guc), &log_buf_state_local,
> +			   &gt->sriov.vf.debug_log.capture.bo->vmap,
> +			   0,
> +			   sizeof(struct guc_debug_snapshot_buffer_state_vf));

[Severity: Medium]
Can this access hit a use-after-free on capture.bo during VF device removal?

xe_guc_capture_vf_init() allocates capture.bo via
xe_managed_bo_create_pin_map() during vf_uc_load_hw(), after
xe_guc_ct_init() has already registered guc_action_disable_ct().  Because
devm actions run in LIFO order, capture.bo is unmapped and freed before
ct->g2h_worker is canceled:

CPU0                            CPU1 (g2h_worker)
devres_release_all()
  __xe_bo_unpin_map_no_vm(bo)
    xe_bo_put(bo)
                                process_g2h_msg()
                                  ...
                                    guc_capture_process_output_vf()
                                      capture.bo->vmap  <-- use-after-free
  guc_action_disable_ct()
    cancel_work_sync(...)

> +	buf.size =3D log_buf_state_local.size;
> +	buf.rd =3D log_buf_state_local.start_ptr;
> +	buf.wr =3D log_buf_state_local.end_ptr;
> +	buf.data_offset =3D src_data_offset;

[Severity: Medium]
Can unvalidated header values in log_buf_state_local cause an out-of-bounds
read or buffer overflow in guc_capture_log_remove_bytes()?

Unlike __guc_capture_process_output(), these fields are used without checki=
ng
them against xe_bo_size(capture.bo) - XE_GUC_LOG_EVENT_DATA_OFFSET or
verifying rd <=3D size and wr <=3D size.  If rd > size and rd > wr,
guc_capture_buf_cnt_to_end() returns a negative int that sign-extends to
size_t in xe_map_memcpy_from(), overflowing the stack or heap output buffer=
s.
xe_guc_capture_vf_init() also only checks size !=3D 0 without ensuring
size > XE_GUC_LOG_EVENT_DATA_OFFSET.

> +	if (!xe_guc_read_stopped(guc)) {
> +		do {
> +			ret =3D guc_capture_extract_reglists(guc, &buf);
> +			if (ret && ret !=3D -ENODATA)
> +				xe_gt_dbg(guc_to_gt(guc), "Capture extraction failed:%d\n", ret);
> +		} while (ret >=3D 0);
> +	}
> +
> +	/* Make start_ptr same as end_ptr */
> +	xe_map_wr(guc_to_xe(guc), &gt->sriov.vf.debug_log.capture.bo->vmap,
> +		  offsetof(struct guc_debug_snapshot_buffer_state_vf,
> +			   start_ptr), u32, log_buf_state_local.end_ptr);
> +}

[Severity: Medium]
Does guc_capture_process_output_vf() drop full capture buffers and corrupt
wrapped ones by ignoring wrap_offset and flags?

Per struct guc_debug_snapshot_buffer_state_vf, wrapped data occupies
[start_ptr, wrap_offset) followed by [0, end_ptr), but guc_capture_buf_cnt()
and guc_capture_buf_cnt_to_end() wrap at buf->size, reading stale bytes in
[wrap_offset, size).  When GUC_LOG_BUFFER_STATE_FULL is set with
start_ptr =3D=3D end_ptr, guc_capture_buf_cnt() returns 0 and
guc_capture_extract_reglists() immediately returns -ENODATA, discarding the
full dump.

Writing start_ptr =3D end_ptr without clearing GUC_LOG_BUFFER_STATE_FULL al=
so
leaves the shared header marked full rather than empty, and
GUC_LOG_BUFFER_STATE_OVERFLOW is never checked.

[Severity: Medium]
Are DMA memory barriers and host-GuC synchronization missing around the
capture.bo header reads and start_ptr writeback?

capture.bo is allocated with XE_BO_FLAG_SYSTEM, so xe_map_memcpy_from() and
xe_map_wr() lower to plain memory accesses without barriers.  On
weakly-ordered architectures, a dma_rmb() is needed after reading
log_buf_state_local before reading the payload, and a dma_mb() before and
xe_device_wmb() after writing start_ptr.

Because there is no flush-complete handshake with GuC, unconditionally
writing log_buf_state_local.end_ptr back to start_ptr can also overwrite an
updated start_ptr if GuC writes a new capture or overflows while extraction
is running.

> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_=
guc_capture.h
> index cf33d40ddcfa9..5194294c57eb0 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.h
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.h
> @@ -60,5 +60,6 @@ void xe_guc_capture_steered_list_init(struct xe_guc *gu=
c);
>  void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
>  int xe_guc_capture_init(struct xe_guc *guc);
>  int xe_guc_capture_vf_init(struct xe_guc *guc);

[Severity: High]
Does xe_guc_capture_vf_init() (added in commit "drm/xe/vf: Query and regist=
er
debug state capture buffer") leak capture BOs and drmm capture state on eve=
ry
VF GT reset and suspend/resume?

vf_gt_restart() and xe_gt_resume() call xe_uc_load_hw() -> vf_uc_load_hw() =
->
xe_guc_capture_vf_init(), which unconditionally allocates a new
guc->capture, a new GGTT-pinned capture.bo via xe_managed_bo_create_pin_map=
(),
and another set of prealloc nodes without freeing or reusing the prior ones.
Repeated resets or suspend/resume cycles will exhaust VF GGTT space, and a
failed xe_gt_sriov_vf_register_debug_state_capt_buff() also leaves the new =
BO
pinned until device teardown.

> +int xe_guc_capture_vf_handler(struct xe_guc *guc, u32 *msg, u32 len);
> =20
>  #endif

[Severity: Low]
xe_guc_capture_vf_handler() has no definition or caller anywhere in the tre=
e.
The commit message also still says "Install a new handler to process this
notification", which contradicts reusing xe_guc_error_capture_handler() in
xe_guc_ct.c (and uc in guc_capture_process_output_vf() is left unused).

> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_c=
t.c
> index 7b0f49cc42291..aff6a3ce88be5 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c
> @@ -1858,6 +1858,7 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u3=
2 *msg, u32 len)
>  		/* Selftest only at the moment */
>  		break;
>  	case XE_GUC_ACTION_STATE_CAPTURE_NOTIFICATION:
> +	case GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE:
>  		ret =3D xe_guc_error_capture_handler(guc, payload, adj_len);
>  		break;

[Severity: High]
Does routing GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE into
xe_guc_error_capture_handler() fail with -EPROTO and kill the CT channel on
every VF capture notification?

GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_LEN is GUC_HXG_REQUEST_MSG_MIN_LEN
(1 dword, header only), so adj_len is 0.  xe_guc_error_capture_handler()
requires len =3D=3D XE_GUC_ACTION_STATE_CAPTURE_NOTIFICATION_DATA_LEN (1) a=
nd
returns -EPROTO without calling xe_guc_capture_process(), causing
process_g2h_msg() to invoke CT_DEAD(ct, NULL, PROCESS_FAILED).

[Severity: High]
Can process_g2h_msg() race with xe_guc_capture_vf_init() on guc->capture,
capture.bo, and guc->capture->cachelist?

vf_uc_load_hw() enables GuC interrupts and CT communication via
xe_guc_enable_communication() before calling xe_guc_capture_vf_init().
xe_guc_capture_vf_init() publishes guc->capture and registers the buffer wi=
th
GuC before assigning capture.bo and populating cachelist without holding
ct->lock:

CPU0 (vf_uc_load_hw)            CPU1 (g2h_worker)
xe_guc_enable_communication()
xe_guc_capture_vf_init()
  xe_guc_capture_init()
  ...
  capture.bo =3D bo
  guc_capture_create_prealloc_nodes()
    list_add(..., &cachelist)
                                process_g2h_msg() [holds ct->lock]
                                  ...
                                    guc_capture_get_prealloc_node()
                                      list_del(...)  <-- list corruption

If a notification arrives before capture.bo is assigned, g2h_worker also hi=
ts
a NULL pointer dereference on capture.bo->vmap.  On VF GT reset or resume,
overwriting guc->capture and capture.bo while g2h_worker is active can also
cause torn accesses across old and new BOs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D13
