Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B00606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKa5dbWp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB49310E8F1;
	Sun,  6 Dec 2026 10:40:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7730A10E8F1
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:40:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2243A40F3A;
 Sun,  6 Dec 2026 10:40:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E490F1F0093B;
 Sun,  6 Dec 2026 10:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796553630;
 bh=dNjykBHslg3N7uXaIQxHR/44eMIfLfHwZKzwBM5uUDo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OKa5dbWpOOU0hLZR7vmqL2e5Gih3xAZXOWHyT9skUFlUtG2dpMVMTyX6KHtb/VhTV
 qW+dGB5RwwMTbEnJpw3vKb20MGw0Vwnc9ToWWxfyC0IPevyHpXaR2Z3dDJ7H0tGyCP
 O1fnL0EXcDOhdGBFo3vETHSo3c3BtfK1jU7sS2IKZP0ik9lQ5HjIX7ze130tMwpLa6
 Q7uY4dBcN4Tp3IqDTxGcRHHbKdV45uG/TbBxLgFhVcHBARbgh1IoriuFu0sye9VGVf
 xyO12RuHec0Ts54bIlc+YGMTd8hLzYApBdx8GG6Wz4dk299Zm8rI/1V0Ti2Fis/ARo
 4ZzQzaULCFEiQ==
Message-ID: <sashiko-outbox-252364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 3/6] drm/xe/abi: Add PF2VF_OFFLINE_PAGE and
 VF2PF_PAGE_OFFLINE_DONE relay actions
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261206102648.274371-11-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-11-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:40:29 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/abi: VF_PFN omits fixed page size unit in offline page
  relay actions
--

commit 23b8d69e62366b5c96ebcb2ab982d0e31faf0c48
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/abi: Add PF2VF_OFFLINE_PAGE and VF2PF_PAGE_OFFLINE_DONE relay actions

This commit adds the VF/PF GuC relay ABI version 1.1 definitions for
PF2VF_OFFLINE_PAGE, VF2PF_PAGE_OFFLINE_DONE, and the associated bad page
status codes.

> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu=
/drm/xe/abi/guc_relay_actions_abi.h
> index 85be0ea3ceb66..a7772358d4846 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h

[ ... ]

> @@ -255,6 +261,110 @@

[ ... ]

> +/**
> + * DOC: VF2PF_PAGE_OFFLINE_DONE

[ ... ]

> + *  | 2 |  31:0 | DATA2 =3D **VF_PFN** - PFN of the bad page (0-based of=
fset     |
> + *  |   |       | within the LMEM range assigned to the VF)             =
       |
> + *  +---+-------+-------------------------------------------------------=
-------+
> + */
> +#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0201u

[ ... ]

> +/**
> + * DOC: PF2VF_OFFLINE_PAGE

[ ... ]

> + *  | 2 |  31:0 | DATA2 =3D **VF_PFN** - PFN of the bad page (0-based of=
fset     |
> + *  |   |       | within the LMEM range assigned to the VF)             =
       |
> + *  +---+-------+-------------------------------------------------------=
-------+

[Severity: Low]
Should VF_PFN specify a fixed page size unit (for example, 4 KiB) in the
wire ABI?

GuC relay messages can be exchanged between PF and VF drivers on different
operating systems, so the protocol cannot rely on an implicit PAGE_SIZE.
If PF and VF disagree on whether VF_PFN counts 4 KiB GPU pages, 64 KiB VRAM
pages, 2 MiB LMTT pages, or host pages, the VF will retire the wrong page.

Fixing the page size unit explicitly in the ABI for both actions (as well as
VF2PF_QUERY_BAD_PAGES) before version 1.1 is frozen would avoid that
mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206102648.2743=
71-8-tejas.upadhyay@intel.com?part=3D3
