Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D78606A32E
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzvGeZgR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41384112913;
	Wed, 16 Dec 2026 13:45:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC1AF11291D
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:45:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95CE9411FC;
 Wed, 16 Dec 2026 13:45:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F071F01562;
 Wed, 16 Dec 2026 13:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428747;
 bh=5b62mxpSyz/GXVEVFrSLFnG6Y1FeFG2mNaRp6XH9CUs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jzvGeZgR6GpOZ1HJnyKs68/6sKTIgDZ0VVmDFZS6U5vcdVXeEFcb/IImQawrDaIPS
 jMCsMLxYlbUlr0pID0bDo+zURErpAqF/mXJRWD95fZ/fJIzoSEaNUVFPY83tSqjd8P
 udkhVkOgwj6kTVz6RruT6k+s3XUpTxJ/Rcij+MBBnwowM+XpB++V0NojGqysAs5eUJ
 zcoXrSiwEUZwYYDGh722Yd4TBR3CVdiYgSi68qRooj/WjfNkxa8xDcCZmcxwEQsb3T
 +/F5+dK2gZPE0E+MtRfyoAIQ1JJCm+Rxgcy6LAbfXeAvxWdvq3GFLOugXoP03wvpzW
 rh0oQtkyqQAAQ==
Message-ID: <sashiko-outbox-273102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 03/15] drm/xe/guc: Add GuC actions and KLV definitions for
 VF debug logs
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-20-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-20-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:45:47 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/xe/guc: stray duplicate GUC2PF_RELAY_FROM_VF_EVENT_MSG_0_MBZ
  definition
- [Low] drm/xe/guc: G2H notify events use HXG REQUEST macros and
  Response doc labels
- [Low] drm/xe/guc: duplicate VF Configuration KLVs DOC section with
  invalid action
--

commit 328e16cd54549ae8f1b654c356677f2cc8a2b7b0
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/guc: Add GuC actions and KLV definitions for VF debug logs

This commit adds GuC SR-IOV ABI action definitions, KLV keys, and KLV
key-to-string mappings needed to support VF access to GuC logs and debug
state capture buffers starting with GuC VF compatibility 1.48.0.

> diff --git a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h b/drivers/gpu=
/drm/xe/abi/guc_actions_sriov_abi.h
> index d9f21202e1a9f..c8569e25f98d3 100644
> --- a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> @@ -703,4 +703,132 @@

[ ... ]

> +/**
> + * GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY - Notify the VF that GuC logs =
are ready
> + *
> + * This G2H message must be sent as `CTB HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + * Response message format:
> + *  +---+-------+-------------------------------------------------------=
-------+
> + *  |   | Bits  | Description                                           =
       |
> + *  +=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D+
> + *  | 0 |    31 | ORIGIN =3D GUC_HXG_ORIGIN_GUC_                        =
         |
> + *  |   +-------+-------------------------------------------------------=
-------+
> + *  |   | 30:28 | TYPE =3D GUC_HXG_TYPE_EVENT_                          =
         |
> + *  |   +-------+-------------------------------------------------------=
-------+
> + *  |   | 27:16 | DATA0 =3D MBZ                                         =
         |
> + *  |   +-------+-------------------------------------------------------=
-------+
> + *  |   |  15:0 | ACTION =3D _`GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY` =
=3D 0x5513  |
> + *  +---+-------+-------------------------------------------------------=
-------+
> + */
> +
> +#define GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY			0x5513u
> +
> +#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_LEN			GUC_HXG_REQUEST_MSG_MIN_LEN
> +#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_0_MBZ			GUC_HXG_REQUEST_MSG_0_DA=
TA0

[Severity: Low]
Should GUC2VF_NOTIFY_GUC_LOG_READY_MSG_LEN and _0_MBZ use _EVENT_MSG_
naming and GUC_HXG_EVENT_MSG_* constants instead of GUC_HXG_REQUEST_MSG_*?
This is a GUC_HXG_TYPE_EVENT_ notification, matching existing G2H events in
this header such as GUC2PF_VF_STATE_NOTIFY_EVENT_MSG_LEN and _0_MBZ.

The "Response message format:" label above also contradicts
TYPE =3D GUC_HXG_TYPE_EVENT_, since this is an unsolicited event rather than
an HXG response.  GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE below has
the same issues.

> +
> +#define GUC2PF_RELAY_FROM_VF_EVENT_MSG_0_MBZ			GUC_HXG_EVENT_MSG_0_DATA0

[Severity: Low]
Is this GUC2PF_RELAY_FROM_VF_EVENT_MSG_0_MBZ definition a stray copy-paste?
It is already defined earlier in this file for
XE_GUC_ACTION_GUC2PF_RELAY_FROM_VF and will cause a macro redefinition error
if either definition changes.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/a=
bi/guc_klvs_abi.h
> index d6fa69f154b3f..16209d46739e6 100644
> --- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h

[ ... ]

> @@ -70,6 +86,35 @@

[ ... ]

> +/**
> + * DOC: GuC VF Configuration KLVs
> + *
> + * `GUC_KLV_VF_CFG_`_ keys available for use with HOST2GUC_VF_CFG_.
> + *
> + * _`GUC_KLV_VF_CFG_GUC_LOG_ENABLE` : 0x0600
> + *	This KLV is configured only by PF to enable GuC log access for a spec=
ific
> + *	VF during provisioning. When set, GuC log access is enabled for this =
VF
> + *	and when cleared, GuC log access is disabled by default.
> + *
> + * _`GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE` : 0x0601
> + *	This KLV is configured only by PF to enable debug state capture for a
> + *	specific VF during provisioning. When set, debug state capture is ena=
bled
> + *	for this VF and when cleared, debug state capture is disabled by defa=
ult.
> + *	This KLV is independent of GUC_KLV_VF_CFG_GUC_LOG_ENABLE and does not
> + *	enable or disable GuC log access.
> + */
> +#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY		0x0600u
> +#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN		1u
> +
> +#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY	0x0601u
> +#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN	1u

[Severity: Low]
Should these keys be added to the existing DOC: GuC VF Configuration KLVs
section later in this file instead of introducing a duplicate one?
kernel-doc emits an RST target anchor for each DOC: title, so duplicating
the title creates duplicate target labels and splits the GUC_KLV_VF_CFG_*
definitions across the header.

This duplicate block also references a non-existent HOST2GUC_VF_CFG_ action
(the existing section documents PF2GUC_UPDATE_VF_CFG) and has malformed RST
link syntax around GUC_KLV_VF_CFG_.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D3
