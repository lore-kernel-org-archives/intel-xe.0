Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC91606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnR+Zuv2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9594C11293B;
	Wed, 16 Dec 2026 14:02:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FCA1112943
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 14:02:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 798E1436F0;
 Wed, 16 Dec 2026 14:02:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B8A1F00936;
 Wed, 16 Dec 2026 14:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429735;
 bh=Ca1a8wz8iRg4yRGcJlotqo1vq0giKV+9uEE0XVR0Q3g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FnR+Zuv2BEWRx1kIsmQuI5fc97fTNxzdnkpkdnFMCUbLTA02vY0o5d6Vm/1VRuTjO
 sjVELyLwItQrdyGxmtbZ1cUgYnI9B3Malt6Ug9U/L2ko9eFwESn58/RWnXnl9wmztg
 msg7oYActDXkjwFadbmz0KbptC5wYanK3zzrQrANVpe4LbTEqP1F0R96ZqH0dPDCdA
 MlXzcXAlnizKUP/VSmyhPhuMZloSOl7hKkfcGAi5L5IjEx14/VG3DQtXDY6e/c0e9F
 0E7VQckshIms+0A3+w9qxgL7t0RkX6KdTzSaPeB4yTgW61pstBnAPSiCEAEKsR1ISU
 SMyuGuQfU2jew==
Message-ID: <sashiko-outbox-273145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 11/15] drm/xe/guc: Register VF-accessible registers for
 error capture
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-28-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-28-satyanarayana.k.v.p@intel.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/xe/guc: VF capture lists missing from xe_hpg_lists and
  xe_lp_lists
- [Medium] drm/xe/guc: PF-owned RING_HWS_PGA and execlist regs left in
  VF capture lists
- [Medium] drm/xe/guc: GT-wide SFC_DONE registers exposed in VF capture
  list
- [Medium] drm/xe/guc: RING_EXECLIST_SQ_CONTENTS exposed in VF capture
  lists
- [Low] drm/xe/guc: duplicate identical VF engine-instance capture
  register tables
--

commit a18572a90728f75324b562a590363bec4de2b1aa
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/guc: Register VF-accessible registers for error capture

This commit splits PF-only engine-instance registers out of the common GuC
error capture macros and registers VF capture lists in xe3p_lists[].

> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_=
guc_capture.c
> index e528b3e9d158c..49a15f86eca8e 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -106,13 +106,11 @@ struct __guc_capture_parsed_output {
>  	{ FORCEWAKE_GT,			REG_32BIT,	0,	0,	0,	"FORCEWAKE_GT"}
> =20
>  #define COMMON_BASE_ENGINE_INSTANCE \
> -	{ RING_HWSTAM(0),		REG_32BIT,	0,	0,	0,	"HWSTAM"}, \
>  	{ RING_HWS_PGA(0),		REG_32BIT,	0,	0,	0,	"RING_HWS_PGA"}, \

[Severity: Medium]
Should RING_HWS_PGA(0) also move to COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
alongside RING_HWSTAM(0)?

xe_hw_engine_enable_ring() programs RING_HWS_PGA with the PF global HWSP
GGTT address only when !IS_SRIOV_VF(xe), and guc_mmio_regset_write() saves
it as PF state in the ADS.  Leaving RING_HWS_PGA(0) in
COMMON_BASE_ENGINE_INSTANCE includes it in every VF engine-instance
capture list in xe3p_lists[].

RING_EXECLIST_STATUS_LO/HI(0) and PF-managed control registers such as
RESET_CTRL(0) and CS_DEBUG_MODE1(0) also remain in the VF instance lists.
Unless GuC firmware filters or scrubs these entries, a hanging VF batch
can leak PF GGTT layout and shared physical-engine state to the VF guest.

[ ... ]

> @@ -138,6 +136,10 @@ struct __guc_capture_parsed_output {
>  	{ RING_BUFFER_HEAD_PREEMPT_REG(0),		REG_32BIT, 0,	0,	0,	"RING_BUFFER_HE=
AD_PREEMPT_REG"}, \
>  	{ RING_BB_ADDR_DIFF(0),		REG_32BIT, 0,	0,	0,	"RING_BB_ADDR_DIFF"} \
> =20
> +#define COMMON_BASE_ENGINE_INSTANCE_PF_ONLY \
> +	{ RING_HWSTAM(0),               REG_32BIT,      0,      0,      0,     =
 "HWSTAM"}, \
> +	{ GFX_MODE(0),                  REG_32BIT,      0,      0,      0,     =
 "GFX_MODE"}

[Severity: Medium]
Can keeping RING_EXECLIST_SQ_CONTENTS_LO/HI(0) out of
COMMON_BASE_ENGINE_INSTANCE_PF_ONLY leak another tenant's LRC descriptor
into a VF capture dump?

As shown in __start_lrc(), RING_EXECLIST_SQ_CONTENTS_LO/HI hold the 64-bit
LRC descriptor (GGTT LRCA, flags, and context ID) written to ELSQ slot 0,
and hardware does not clear ELSQ registers after submission.

If GuC writes a preempting PF or co-resident VF descriptor into ELSQ
slot 0 before a hanging VF context hits preemption timeout and error
capture, dumping this pair into the VF capture buffer discloses that
tenant's descriptor unless GuC firmware guarantees scrubbing.

[ ... ]

> @@ -193,6 +197,7 @@ static const struct __guc_mmio_reg_descr xe_lp_global=
_regs[] =3D {
>  /* Render / Compute Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_rc_inst_regs[] =3D {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
>  };

[Severity: Medium]
Why are VF capture lists missing for xe_hpg_lists[] and xe_lp_lists[],
including a VF counterpart to xe_rc_inst_regs[]?

xe_gt_sriov_pf_debug_log_supported() gates VF error capture only on GuC
firmware version >=3D 70.85.0, not on GRAPHICS_VER(xe) >=3D 35.  Pre-Xe3p
SR-IOV platforms such as BMG, PTL, and ADL select xe_hpg_lists[] or
xe_lp_lists[] in guc_capture_get_device_reglist().

Because VF MAKE_REGLIST() entries are added only to xe3p_lists[],
guc_capture_prep_lists() gets -ENODATA for every VF type and class on
those platforms and points every VF capture slot in the ADS to null_ggtt,
silently producing empty VF error captures.

[ ... ]

> @@ -209,6 +214,11 @@ static const struct __guc_mmio_reg_descr xe_hpg_rc_c=
lass_regs[] =3D {
>  /* Media Decode/Encode Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_vd_inst_regs[] =3D {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
> +};
> +
> +static const struct __guc_mmio_reg_descr xe_vd_inst_regs_vf[] =3D {
> +	COMMON_BASE_ENGINE_INSTANCE,
>  };
> =20
>  /* Video Enhancement Engine-Class */
> @@ -219,23 +229,45 @@ static const struct __guc_mmio_reg_descr xe_vec_cla=
ss_regs[] =3D {
>  /* Video Enhancement Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_vec_inst_regs[] =3D {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
>  };
> =20
> -#define XE_BLT_INST_REGS \
> -	COMMON_BASE_ENGINE_INSTANCE
> +static const struct __guc_mmio_reg_descr xe_vec_inst_regs_vf[] =3D {
> +	COMMON_BASE_ENGINE_INSTANCE,
> +};
> =20
>  /* Blitter Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_blt_inst_regs[] =3D {
> -	XE_BLT_INST_REGS,
> +	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
> +};
> +
> +static const struct __guc_mmio_reg_descr xe_blt_inst_regs_vf[] =3D {
> +	COMMON_BASE_ENGINE_INSTANCE,
>  };
> =20
>  /* XE_LP - GSC Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_lp_gsc_inst_regs[] =3D {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
> +};
> +
> +static const struct __guc_mmio_reg_descr xe_lp_gsc_inst_regs_vf[] =3D {
> +	COMMON_BASE_ENGINE_INSTANCE,
>  };

[Severity: Low]
Could xe_vd_inst_regs_vf[], xe_vec_inst_regs_vf[], xe_blt_inst_regs_vf[],
and xe_lp_gsc_inst_regs_vf[] be collapsed into a single shared array?

All four expand only COMMON_BASE_ENGINE_INSTANCE, duplicating the same
table in both source and .rodata, whereas this file already shares
identical tables like empty_regs_list[] across engine classes.

[ ... ]

> @@ -307,16 +347,28 @@ static const struct __guc_mmio_reg_descr_group xe3p=
_lists[] =3D {
>  	MAKE_REGLIST(xe_lp_global_regs, PF, GLOBAL, 0),
>  	MAKE_REGLIST(xe_hpg_rc_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_C=
LASS_RENDER_COMPUTE),
>  	MAKE_REGLIST(xe3p_rc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_C=
LASS_RENDER_COMPUTE),
> +	MAKE_REGLIST(xe3p_rc_inst_regs_vf, VF, ENGINE_INSTANCE,
> +		     GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
>  	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_=
VIDEO),
> +	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_=
VIDEO),
>  	MAKE_REGLIST(xe_vd_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLA=
SS_VIDEO),
> +	MAKE_REGLIST(xe_vd_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_=
CLASS_VIDEO),
>  	MAKE_REGLIST(xe_vec_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLAS=
S_VIDEOENHANCE),
> +	MAKE_REGLIST(xe_vec_class_regs, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLAS=
S_VIDEOENHANCE),

[Severity: Medium]
Should the VF VIDEOENHANCE ENGINE_CLASS entry use empty_regs_list[] like
the other VF class entries instead of xe_vec_class_regs[]?

xe_vec_class_regs[] expands to SFC_DONE(0) through SFC_DONE(3), which are
absolute GT-wide MMIO registers across all four shared SFC pipelines
rather than per-engine registers.  guc_capture_prep_lists() writes this
list directly into ads.capture_class for VF without filtering.

Unless GuC firmware scopes or filters these entries for VF captures, a
VF that triggers a VECS hang can read live SFC pipeline status from the
PF or co-resident VFs across the GT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D11
