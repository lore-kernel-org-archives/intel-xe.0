Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF5B606A322
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 12:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRwsC0Eh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B44C310E95A;
	Wed, 16 Dec 2026 12:20:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B59E112823
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 12:20:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 56BEF41944;
 Wed, 16 Dec 2026 12:20:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261ED1F00936;
 Wed, 16 Dec 2026 12:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797423636;
 bh=+303nqvf/Me/yNppGHBaVQi8b3CNvreptVwt1y9zGW8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NRwsC0Eh5tA586TKKeIpzMcgo/bndua5pHNWRPbFzOHTrX7t9TkukQgKOG+GFgKsc
 4PXIjgdGLK0vAS373PvcKZyZv/EQSiz5orC3uAdjmC7fu0I4bieQRI877tj3TB2Efs
 AppW+bDURd++AvpnI6GZTl8iAOlB2u+IeosbsK+ouV0gB2AILwQU7vSG8N4KFdUOmw
 YAC7p1vLoU8foC1b9jlwSwYBFLaf/1gmh043bj+vWWXdC+Yglhrp1/wFMQc6avNBBW
 OS+AWzgssCdDfi0D7uxBSsnuYzZDjZz/bm+UIVuTBGdialuq77XSX2c+dOQFj7UBYa
 zGxHMRYsRoCcA==
Message-ID: <sashiko-outbox-273005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe: Allow overriding Ocode firmware file
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216120817.2585856-2-mallesh.koujalagi@intel.com>
References: <20261216120817.2585856-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:20:35 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: Ocode override skip logged at drm_dbg in
  xe_late_bind_work()
--

commit ae3e11cb1ab3333c6eff5cdfd311110cf1085445
Author: Badal Nilawar <badal.nilawar@intel.com>

drm/xe: Allow overriding Ocode firmware file

This commit adds an ocode_firmware_path module parameter to override the
default Ocode late-binding firmware file and logs when the override fails
to load or is skipped because Ocode is already running.

> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe=
_late_bind_fw.c
> index ad39383a7e41f..c2fca37283de0 100644
> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c

[ ... ]

> @@ -262,8 +263,12 @@ static void xe_late_bind_work(struct work_struct *wo=
rk)
>  	/* TODO: Compare the running OCODE version at probe when available. */
>  	if (lbfw->type =3D=3D INTEL_LB_TYPE_OCODE && !late_bind->force_ocode_lo=
ad &&
>  	    xe_sysctrl_is_oobmsm_fw_ready(xe)) {
> -		drm_dbg(&xe->drm, "%s firmware already loaded, skipping\n",
> -			fw_id_to_name[lbfw->id]);
> +		if (xe_modparam.ocode_firmware_path && *xe_modparam.ocode_firmware_pat=
h)
> +			drm_dbg(&xe->drm, "Ocode firmware override %s skipped: Ocode already =
running\n",
> +				lbfw->blob_path);
> +		else
> +			drm_dbg(&xe->drm, "%s firmware already loaded, skipping\n",
> +				fw_id_to_name[lbfw->id]);
>  		goto out;
>  	}

[Severity: Low]
As reported by Rodrigo Vivi on v1 [1], should this skipped override
message use drm_warn() or drm_info() instead of drm_dbg()?

On a module reload with ocode_firmware_path set and force_ocode_load
unset, __xe_late_bind_fw_init() still logs "Using ocode firmware from ..."
at drm_info() level.  Because drm_dbg() is hidden by default, dmesg claims
the override is in use without showing that uploading it was skipped.

[1] https://lore.kernel.org/r/ayBiKwnLdhQ6nGSM@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216120817.2585=
856-2-mallesh.koujalagi@intel.com?part=3D1
