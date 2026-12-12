Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126E6606A32D
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPDOwqYk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D10A310E469;
	Sat, 12 Dec 2026 00:29:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C4A110E469
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:29:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 192AA60252;
 Sat, 12 Dec 2026 00:29:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2671F00936;
 Sat, 12 Dec 2026 00:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797035349;
 bh=XRgdj53kowLu9sY4GXGGsIB8w7IUbmnfelA0pB6rd9g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TPDOwqYksYzHtoTgBZoDNzJyX7iEMpaczfiKFV9eE+PQYP9ZC3sNMFo/+nWm4Puj+
 0M7ZsFLQxJo6+7tt1+SlafTn8NKrkWN+pW/+700d5p+sTfSc3KEyOFod/X5wbQ0QU0
 tgI1o615TpzGkQFshh9pvh5Wklnl4zEoGyF1zOVIMkYd7cE2a72vjI6WSegulzcO1u
 zEisIc2qEYVRalDJd978Xa426Q8GftPFwxK7TbGpfxODfE3qzW1YpKd6MeG+iz4k3T
 a8TQ5D8I+krLjKWogAPJKgKBAEM1uMt7AwINxW2VMV/A6PTxnEg/2HTwveXm0+UcLp
 wvOgr2N3PgG7w==
Message-ID: <sashiko-outbox-264811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] drm/xe/gsc: define GSC for WCL
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261212001216.1421928-16-daniele.ceraolospurio@intel.com>
References: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
 <20261212001216.1421928-16-daniele.ceraolospurio@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:29:09 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/uc: uc_fw_request() logs wanted_path instead of path on
  -ENOENT
--

commit ca1da8eadb5f613ce2d5a202bbe0e2bfeaa10673
Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

drm/xe/gsc: define GSC for WCL

This commit adds a WCL subplatform GSC firmware entry ahead of the generic
PTL entry so WCL prefers the WCL firmware while falling back to PTL.

> diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
> index 802b5cd4398db..8e05f9b71f500 100644
> --- a/drivers/gpu/drm/xe/xe_uc_fw.c
> +++ b/drivers/gpu/drm/xe/xe_uc_fw.c
> @@ -150,6 +150,7 @@ struct fw_blobs_by_type {
>  #define XE_GSC_FIRMWARE_DEFS(fw_def, major_ver)		\
>  	fw_def(NOVALAKE_P,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
>  	fw_def(NOVALAKE_S,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
> +	fw_def(PANTHERLAKE,	PANTHERLAKE_WCL,	major_ver(xe,	wcl,	105, 1, 0))	\
>  	fw_def(PANTHERLAKE,	ANY,			major_ver(xe,	ptl,	105, 1, 0))	\
>  	fw_def(LUNARLAKE,	ANY,			major_ver(xe,	lnl,	104, 1, 0))	\
>  	fw_def(METEORLAKE,	ANY,			major_ver(i915,	mtl,	102, 1, 0))

[Severity: Low]
In uc_fw_request(), should the -ENOENT log print uc_fw->path instead of
uc_fw->wanted_path?

Commit "drm/xe/uc: Add FW file fallback support" changed the -ENOENT
message in uc_fw_request() to log uc_fw->wanted_path:

drivers/gpu/drm/xe/xe_uc_fw.c:uc_fw_request() {
    ...
	if (err =3D=3D -ENOENT)
		xe_gt_info(gt, "%s firmware %s not found\n",
			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->wanted_path);
    ...
}

When a firmware path is overridden via a module parameter, uc_fw_override()
updates uc_fw->path without updating uc_fw->wanted_path.  If that file is
missing, uc_fw_request() jumps to fail and logs the default platform path
(or (null) if no default entry exists) instead of the override path.

The same mismatch happens if parse_headers() returns -ENOENT on a fallback
blob such as the PTL GSC firmware on WCL.  Since the fallback loop already
resets uc_fw->path =3D uc_fw->wanted_path when all entries are exhausted,
logging uc_fw->path here handles all three cases accurately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212001216.1421=
928-9-daniele.ceraolospurio@intel.com?part=3D7
