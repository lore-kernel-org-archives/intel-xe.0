Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C061C606A327
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkMtOhMI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 772E510E255;
	Wed,  9 Dec 2026 22:52:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B3BF10E255
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:52:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5BB3860CF6;
 Wed,  9 Dec 2026 22:52:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023F51F0092B;
 Wed,  9 Dec 2026 22:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796856738;
 bh=BTjLA+QfKKQXAsUCnrQOdVFjUXrVa+k6Ok9rqmg8/E0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LkMtOhMIYZdN8I3O3Ac8W30a0VtqOhlv0HgusxKvfUvpjCYH1ukdu00EFeSX66DZR
 7mAthwQxy6TORPn83FaiAATHBW+GpjDFcAzFN1eieGqbqVsw1XYvLmN7T++iu2Whyu
 //7rWKkQ1hveuL2rDOpKtMC/bEfALOiDIM8S10wQtgVw3BxNHAmh1Z4L/cJ61/9Br8
 2kbQvvSr3LRK71TH+8XO3NqHpn+BZ/+HaGQ8GxQ8U2t93g/Yg+whgXtXqobILPatuo
 KAf/zZbMRDqMO7JrVwPAdX46k0J7ees3MYFyevcZDQyTUagHR405npoaCYNtAX+n6H
 uQckmhkMvGg/g==
Message-ID: <sashiko-outbox-259824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/14] drm/xe/pcode: Read the pcode version as a PMT
 sample
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-25-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-25-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:52:17 +0000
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
- [Low] drm/xe/pcode: unused include of regs/xe_pmt.h in xe_pcode.c
- [Low] drm/xe/vsec: xe_pmt_read_sample() repeats
  xe_pmt_get_telem_guid()
--

commit 6f84cb94c137a5e75ea16bc277b1614b53677885
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/pcode: Read the pcode version as a PMT sample

This commit switches xe_get_pcode_version() from reading PUNIT_VERSION_OFFS=
ET
via xe_pmt_read() to reading XE_PMT_PUNIT_VERSION via xe_pmt_read_sample(),
adding the sample definition to the BMG and CRI PUNIT GUID tables and
removing PUNIT_VERSION_OFFSET.

> diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
> index 40179dc0a0675..58f9044ab1e8f 100644
> --- a/drivers/gpu/drm/xe/xe_pcode.c
> +++ b/drivers/gpu/drm/xe/xe_pcode.c
> @@ -413,17 +413,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO);=
 /* See xe_pci_probe */
>   */
>  int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *=
version)
>  {
> -	u32 record;
> -	int ret =3D 0;
> +	u64 val;
> +	int ret;
> +
> +	BUILD_BUG_ON(sizeof(*version) !=3D sizeof(val));
> =20
>  	guard(xe_pm_runtime)(xe);
> =20
> -	record =3D xe->info.platform =3D=3D XE_CRESCENTISLAND ? XE_PMT_CRI_PUNI=
T : XE_PMT_BMG_PUNIT;
> -	ret =3D xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, s=
izeof(*version));

[Severity: Low]
Can the #include "regs/xe_pmt.h" at the top of xe_pcode.c be dropped now
that PUNIT_VERSION_OFFSET is no longer used here?

> -	if (ret !=3D sizeof(*version)) {
> +	ret =3D xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);

[Severity: Low]
Does switching xe_get_pcode_version() to xe_pmt_read_sample() cause a
redundant GUID discovery lookup on every read?

xe_pmt_read_sample() resolves the telemetry GUID via
xe_pmt_get_telem_guid(), then calls xe_pmt_read(), which calls
xe_pmt_get_telem_guid() a second time:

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

On Crescent Island, each xe_pmt_get_telem_guid() runs wait_for_fw() ->
xe_sysctrl_is_oobmsm_fw_ready() -> xe_sysctrl_send_command(), adding an
extra blocking System Controller mailbox round-trip, xe->pmt.lock cycle,
and discovery MMIO scan per pcode version read.

Calling xe_pmt_telem_read() directly with the already-resolved guid in
xe_pmt_read_sample() avoids the duplicate lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D9
