Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE75A606A330
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2OezzGf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83E1E10E300;
	Wed,  9 Dec 2026 22:57:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44FB510E300
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:57:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 145D140286;
 Wed,  9 Dec 2026 22:57:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3571F0092B;
 Wed,  9 Dec 2026 22:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796857023;
 bh=XxA1FgdxnsiDzi3/G07Aqww2fIvcTqqTOFfEWni6+1I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Q2OezzGfjm9sPCT02Ua3QKK7r+r2Fw//b41yXeja09Vhnlc6jxty0U+0HMhuu9/Ts
 ei0k73QNriw0bIEEBwYaSXjlAs89+DtDs1xKjbMm/hi69h6S6Kijr5I5csb6wkzT/2
 xewK2DdHPDFnDCc+FjrawMQtaFE1wGtufMZyb9wzfEGzrL07lDGZSguSpTWwgAweIr
 xMN3ri4VBgw9p0k9AP679nBQGODUkY+VHjGlp6Qb4NErzuoYnPvgwlxFS+asN54Xpg
 vtyFhN4VSMoqRaTXz7hkJj7OeW2bNP5eL2PnnVdeC5DZHNbTqKmjllRt96DUlOusSp
 AJtLrGOKvI9dA==
Message-ID: <sashiko-outbox-259833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/14] drm/xe/vsec: Add the PMT telemetry samples per
 GUID
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-23-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-23-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:57:02 +0000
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
- [Medium] drm/xe/vsec: xe_pmt_read_sample() repeats PMT GUID discovery
  lookup
--

commit 895eb86326d76c067506b85c52e835350419085c
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Add the PMT telemetry samples per GUID

This commit adds per-GUID PMT telemetry sample tables for Battlemage and
Crescent Island PUNIT records along with xe_pmt_read_sample() to look up
and read a sample for the device's GUID.

> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index e558f635bbf5c..49005d5de67b8 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -774,6 +774,152 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u=
32 offset, u64 *data, u32 cou

[ ... ]

> +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, =
u64 *val)
> +{
> +	u32 record =3D xe->info.platform =3D=3D XE_CRESCENTISLAND ? XE_PMT_CRI_=
PUNIT :
> +							       XE_PMT_BMG_PUNIT;
> +	const struct xe_pmt_sample_def *def;
> +	u64 data;
> +	u32 guid;
> +	int ret;
> +
> +	if (sample >=3D XE_PMT_SAMPLE_COUNT)
> +		return -EINVAL;
> +
> +	ret =3D xe_pmt_get_telem_guid(xe, record, &guid);
> +	if (ret)
> +		return ret;
> +
> +	def =3D xe_pmt_sample_def(xe, guid, sample);
> +	if (!def)
> +		return -ENOENT;
> +
> +	ret =3D xe_pmt_read(xe, record, def->sample_id * sizeof(u64), &data, si=
zeof(data));

[Severity: Medium]
Should this call xe_pmt_telem_read() directly with guid instead of
xe_pmt_read()?

xe_pmt_read() only calls xe_pmt_get_telem_guid() again before forwarding
to xe_pmt_telem_read(), so every sample read repeats the runtime PM cycle,
wait_for_fw(), xe->pmt.lock acquisition, and MMIO discovery scan.

On Crescent Island, wait_for_fw() also runs a synchronous firmware mailbox
round-trip via xe_sysctrl_is_oobmsm_fw_ready() -> xe_sysctrl_send_command()
under sc->cmd_lock.  Calling xe_pmt_telem_read() directly avoids the
duplicate lookup and guarantees the read uses the GUID matched above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D7
