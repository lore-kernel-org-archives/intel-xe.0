Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4551F606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbXn1ZIA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10D3110E300;
	Wed,  9 Dec 2026 22:55:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9833C10E300
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:55:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D8D44235D;
 Wed,  9 Dec 2026 22:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA001F0092B;
 Wed,  9 Dec 2026 22:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796856901;
 bh=hTXnUSPD1NksE5uJjcLntxkw1roPivJZul9HR+yOvQA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FbXn1ZIAGmPjMFC4OrVp+fuuuGFJJC0xO20sEtkmS7pcik2QFJ4/YzZlBD5fO7TZ7
 W7gjAmr02H114iKiPtsgaWE9C3XY+WJsWpAanVb1lNcm0YhpIf1qh/A3OwFVMGBZL+
 g5d4gE0PnFYuuU1GEco/Y3Ti92zWxvfWuHgOKd2JSXLjpCAE+PSigcrjSl1d2GX+fL
 KvkzSzPlsW7E9irDPY0DCtro9crhuvl1nmOWGehiBvxSCGa/+exe/oryoG/I4B1zTV
 bAe/zfiLu3f4aUTfEpFqP+R8ox2291SY1FUy2bV8nmB9q/84IPasqRMwqukI8mqyXY
 YR1zqRI2M774Q==
Message-ID: <sashiko-outbox-259829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/14] drm/xe/hwmon: Read the BMG energy and fan PWM
 as PMT samples
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-24-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-24-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:55:00 +0000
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
- [Low] drm/xe/hwmon: remove unused regs/xe_pmt.h include
- [Low] drm/xe/vsec: redundant xe_pmt_get_telem_guid() call in
  xe_pmt_read_sample()
--

commit f08012526022cbd6b449e1c95910fda8c0c7650d
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples

This commit converts BMG energy and fan PWM reads in xe_hwmon from
xe_pmt_read() with hardcoded offsets and masks to xe_pmt_read_sample(),
moving those definitions into the BMG PUNIT sample tables in xe_vsec.c.

> diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/x=
e_pmt.h
> index bf4c3959a91f9..4e6f659150b15 100644
> --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
> +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
> @@ -11,15 +11,6 @@
>  #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
> =20
>  /* PMT telemetry sample offsets, see xe_pmt_read() */
> -#define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
> -#define	ENERGY_PKG			REG_GENMASK64(31, 0)
> -#define	ENERGY_CARD			REG_GENMASK64(63, 32)
> -
> -#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
> -#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
> -#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
> -#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
> -
>  #define PUNIT_VERSION_OFFSET		0xA0

[Severity: Low]
Can the #include "regs/xe_pmt.h" in drivers/gpu/drm/xe/xe_hwmon.c be removed
now?  Those macros were the only symbols xe_hwmon.c used from regs/xe_pmt.h.

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 5f926e7684601..971fdff0a58b3 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -799,18 +799,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int cha=
nnel, long *energy)
>  	if (hwmon->xe->info.platform =3D=3D XE_BATTLEMAGE) {
>  		u64 pmt_val;
> =20
> -		ret =3D xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_ENERGY_STATUS_PMT=
_OFFSET,
> -				  &pmt_val, sizeof(pmt_val));
> -		if (ret !=3D sizeof(pmt_val)) {
> +		ret =3D xe_pmt_read_sample(hwmon->xe, channel =3D=3D CHANNEL_PKG ?
> +					 XE_PMT_ACCUM_PACKAGE_ENERGY :
> +					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);

[Severity: Low]
Does switching to xe_pmt_read_sample() double the PMT discovery lookup on
every energy and fan PWM read?

drivers/gpu/drm/xe/xe_vsec.c:xe_pmt_read_sample() {
    ...
	ret =3D xe_pmt_get_telem_guid(xe, record, &guid);
	if (ret)
		return ret;

	def =3D xe_pmt_sample_def(xe, guid, sample);
	if (!def)
		return -ENOENT;

	ret =3D xe_pmt_read(xe, record, def->sample_id * sizeof(u64), &data, sizeo=
f(data));
    ...
}

xe_pmt_read() calls xe_pmt_get_telem_guid() a second time immediately after,
repeating the runtime PM refcount cycle, xe->pmt.lock acquisition, and
uncached PCIe MMIO discovery scan on every hwmon energy and fan PWM sysfs
read.  Calling xe_pmt_telem_read() directly with the already-resolved guid
would avoid the duplicate lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D8
