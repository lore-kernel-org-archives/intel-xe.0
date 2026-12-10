Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B434A606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsZS5B5T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77A9F10E45A;
	Thu, 10 Dec 2026 10:42:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBB2510F4C9;
 Thu, 10 Dec 2026 10:42:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 702836120E;
 Thu, 10 Dec 2026 10:42:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C30C1F00936;
 Thu, 10 Dec 2026 10:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796899326;
 bh=SrRFxL9BGNAJxeWvGXMjUHbdZOxoud4xLrwv5kT+66Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZsZS5B5T6AmSS93mj3w3hUjbmu8foan8bP7NEqPdXpATCdzx8wpEXvOcIauVL5Fig
 WPNLVcniCLKzE5aNWrZs1hk0WmpJxiyaRUBQebhZjraL/OOvt2WoTKZeHXc3KagtQA
 +ZUbDMdiuHipOgGi/iFBhuz9TcYWOuac9v8bFwCTIXSkkv5pqBm8/WrBTPWUgogJpe
 8OSqy/kKDEMV4GmJZhNkKkCRM4edaHdtTzhh3056tXkx129BtcoeTj2VART2G0l4Cj
 gyB7YHVVRsI4vNsIT2p02g/8c7EwogHa13AARsAVFB35OHeT9Tei1oXPkxoewFGnex
 Yoz5tpwJO/FtQ==
Message-ID: <sashiko-outbox-260831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] drm/i915: override LT's default
 vswing/pre-emphasis when requested
To: =?utf-8?b?TWljaGHFgiBHcnplbGFr?= <michal.grzelak@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210102308.2556779-2-michal.grzelak@linux.intel.com>
References: <20261210102308.2556779-1-michal.grzelak@linux.intel.com>
 <20261210102308.2556779-2-michal.grzelak@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:42:05 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915: intel_bios_get_lt_vspeo() returns 16 entries for
  8b/10b DP/eDP
- [Medium] drm/i915: intel_bios_get_lt_vspeo() reads VBT block 57 out of
  bounds
--

commit eb1aec8b7339f1936ce7bf8a44e6bd98de568e02
Author: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>

drm/i915: override LT's default vswing/pre-emphasis when requested

This commit adds support for reading VBT block 57 vswing/pre-emphasis
override tables for Nova Lake LT PHYs and wires up the override callback in
intel_ddi_buf_trans_init().

> diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/=
i915/display/intel_bios.c
> index bcb379ec097af..ea4462ffc15ba 100644
> --- a/drivers/gpu/drm/i915/display/intel_bios.c
> +++ b/drivers/gpu/drm/i915/display/intel_bios.c
> @@ -3938,6 +3938,52 @@ validate_vspeo(const struct intel_bios_encoder_dat=
a *devdata, bool has_dp)
>  	return true;
>  }
> =20
> +const struct intel_ddi_buf_trans *
> +intel_bios_get_lt_vspeo(const struct intel_bios_encoder_data *devdata,
> +			bool has_dp, bool is_uhbr, bool has_edp)
> +{
> +	struct intel_display *display =3D devdata->display;
> +	union intel_ddi_buf_trans_entry *entries =3D devdata->entries;
> +	struct intel_ddi_buf_trans *vspeo =3D devdata->vspeo;
> +	const u32 *tables =3D display->vbt.vspeo.tables;
> +	int num_columns =3D display->vbt.vspeo.num_columns;
> +	int num_rows =3D display->vbt.vspeo.num_rows;
> +	size_t offset =3D 0;
> +	int level, idx;
> +
> +	if (!validate_vspeo(devdata, has_dp))
> +		return NULL;
> +
> +	if (has_edp)
> +		idx =3D 0;
> +	else if (is_uhbr)
> +		idx =3D 2;
> +	else
> +		idx =3D 1;
> +
> +	offset +=3D idx * num_rows * num_columns;
> +
> +	for (level =3D 0; level < num_rows; level++) {
> +		u32 main_cursor =3D tables[offset];
> +		u32 pre_cursor =3D tables[offset + 1];
> +		u32 post_cursor =3D tables[offset + 2];
> +		u32 txswing =3D tables[offset + 3];
> +		u32 txswing_level =3D tables[offset + 4];
> +
> +		entries[level].lt.main_cursor =3D main_cursor;
> +		entries[level].lt.pre_cursor =3D pre_cursor;
> +		entries[level].lt.post_cursor =3D post_cursor;
> +		entries[level].lt.txswing =3D txswing;
> +		entries[level].lt.txswing_level =3D txswing_level;
> +
> +		offset +=3D num_columns;
> +	}

[Severity: Medium]
Can this loop read past the end of the VBT block 57 buffer?

bdb_blocks[] only enforces a 2-byte minimum size for BDB_VSWING_PREEMPH, and
parse_vswing_preemph_override() stores block->tables without checking
get_blocksize(block) or validating num_tables and num_columns.

With idx up to 2 and five u32 reads per row, a truncated or smaller-layout
block 57 causes an out-of-bounds slab read and can program adjacent slab
memory into LT PHY registers.  Validating idx < num_tables, num_columns >=
=3D 5,
and the block payload size before indexing tables[] would avoid this.

> +
> +	vspeo->entries =3D entries;
> +
> +	return vspeo;
> +}

[Severity: Medium]
Should vspeo->num_entries be set to 10 for 8b/10b eDP and DP 1.4 links?

allocate_vswing_preemph_override() initializes devdata->vspeo->num_entries =
to
num_rows (16 on DISPLAY_VER >=3D 14), and intel_bios_get_lt_vspeo() returns
vspeo with that count unchanged even when selecting the 10-entry eDP (idx =
=3D 0)
or DP 1.4 (idx =3D 1) tables.

During 8b/10b link training, intel_ddi_dp_voltage_max() gets n_entries =3D =
16
from intel_ddi_buf_trans_get() and hits
drm_WARN_ON(display->drm, n_entries > ARRAY_SIZE(index_to_dp_signal_levels))
(10 elements) on every lane adjustment step.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210102308.2556=
779-1-michal.grzelak@linux.intel.com?part=3D1
