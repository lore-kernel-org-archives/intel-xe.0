Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091DB606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4oq1gJj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1A8111294F;
	Thu, 10 Dec 2026 09:48:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41BDD1127EC;
 Thu, 10 Dec 2026 09:48:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 098BA43261;
 Thu, 10 Dec 2026 09:48:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50CA1F0092B;
 Thu, 10 Dec 2026 09:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796896091;
 bh=yK371f7ZkZiYYxmRlrroJC8/Q6THo/w9+Oc6wTKGEmw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=D4oq1gJj+Z7S25RjQpsNPSkK1Mgh+C/SKM4Jy+F+LK7CjKbREstJ5qhmLLrGF9sGK
 oITAhx+W9htNRj25qjWrUOGtUESHH/Ss94wlr8SHQMPIusd8a4e5FZAEbWHk198bQ6
 rfcKMmVAN5VDYR0HGjSmtwS03QaW13DyY3/yjEJDuUjKAITej0uji3PkdlBIVHZvBp
 j+Zep8worZpdfRlhPn3uJ2S/yPbGw6vfhXPeVDm+2TSE8uL4+ZMMu1Q2Xqzffc484V
 EjogLPK04tLsC4Oovp48TumRj/9ewcSK2zg9ao7jr+nR5FMIshKfknhdPEu4JZiYCY
 Jle33n/nKTnEg==
Message-ID: <sashiko-outbox-260720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/8] drm/i915/color:
 s/plane_color_changed/need_plane_color_dsb_space
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210091340.1257377-4-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-4-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:48:11 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/color: inaccurate commit message on HDR fixed-matrix
  CSC writes
--

commit 0f7a9dbc4a8b25ffd5f168519bf2be50f750f4dc
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/color: s/plane_color_changed/need_plane_color_dsb_space

This commit renames plane_color_changed in struct intel_crtc_state to
need_plane_color_dsb_space to reflect that it is only used to size the
commit DSB.

> Not every plane color change needs the extra space, e.g. the fixed
> matrix CSC only changes bits in a register that is written anyway, so
> the flag tracks only the color blobs.

[Severity: Low]
Is the claim that the fixed-matrix CSC only changes bits in a register
written anyway accurate for HDR planes?

HDR planes also expose INTEL_PLANE_CB_CSC_FF, and when
plane_state->hw.csc_ff_enable is set, icl_plane_update_noarm() calls
icl_program_input_csc() to emit 12 PLANE_INPUT_CSC_* DSB writes.

Those writes still fit in the default 1024-command budget, so there is
no runtime issue, but the commit message could reflect that HDR planes
do write the input CSC registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091340.1257=
377-1-chaitanya.kumar.borah@intel.com?part=3D3
