Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72483606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEnl9Hn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35BD110E89F;
	Wed,  9 Dec 2026 22:57:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C3E310E9DA
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:57:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C3480609E4;
 Wed,  9 Dec 2026 22:57:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4751F0092B;
 Wed,  9 Dec 2026 22:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796857028;
 bh=wQOI9nY3Svjux1UCY2mM4cQoFZ+al/PBoi5ZcssbYUw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nEnl9Hn8zpbYVL9hGfzHlONF/HVszs5Ccp9NVzpQwpCmr9j4/X1Wn/GUr8SZoTY0X
 pNlCHzhUWl5Lt2Ga//wX2e39bwZl4eEPJVfvDGj/o59UMJw33QgKngtENTDKoAN2eR
 ygNbxKCVltVuFpzvluhEHJi6ijZGx+xa0IJGhiUSbJyShyXtIegHRc1Tj8enAeux5m
 7Ubuxl6OhlFQiV8IdKD5vqwQdS9ZnK6PR1jhpp+Ap1YTW1Tay13rqfTe7V3pUyvPok
 ja8TFM9ldh9dIhNije1VFFaKJqPZbmQ4+Rts84IoWYTeOZDZ5IMvg8s2Yvu4T+/AZP
 FkgPj+zH56MNg==
Message-ID: <sashiko-outbox-259834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/14] drm/xe/debugfs: Use xe_pmt_read() for the
 residencies
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-21-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-21-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:57:08 +0000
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
- [Low] drm/xe: mixed enum types in ternary in read_residency_counter()
--

commit 09b6b2bf622a048409fee545fdff6ea1d14db224
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/debugfs: Use xe_pmt_read() for the residencies

This commit replaces the xe_vsec_get_guid() and xe_pmt_telem_read() calls
in read_residency_counter() with a single xe_pmt_read() call, selecting the
platform-specific PUNIT telemetry record.

> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debu=
gfs.c
> index 52c50496fa352..4ca53b0b5e806 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -152,17 +152,12 @@ static void xe_fault_inject_debugfs_register(struct=
 xe_device *xe,
>  static void read_residency_counter(struct xe_device *xe, u32 offset, con=
st char *name,
>  				   struct drm_printer *p)
>  {
> +	u32 record =3D xe->info.platform =3D=3D XE_CRESCENTISLAND ? XE_PMT_CRI_=
PUNIT :
> +							       XE_PMT_BMG_PUNIT;

[Severity: Low]
Does this ternary trigger a Clang -Wenum-compare-conditional warning under
W=3D1 builds?  XE_PMT_CRI_PUNIT (enum xe_pmt_cri_record) and XE_PMT_BMG_PUN=
IT
(enum xe_pmt_bmg_record) belong to different enum types, and
scripts/Makefile.warn does not suppress that warning when W=3D1 is set.

With -Werror enabled (for example via CONFIG_DRM_XE_WERROR), this fails the
build.  Commit "drm/xe/debugfs: Read the residencies as PMT samples" later
removes this ternary, so intermediate commits break bisecting under Clang
W=3D1 with -Werror; assigning record with an if/else avoids the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D5
