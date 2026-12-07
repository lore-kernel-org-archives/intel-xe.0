Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27D5606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko7XcHip
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96F8410F247;
	Mon,  7 Dec 2026 11:07:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B388210E435
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:07:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5D9C4438BB;
 Mon,  7 Dec 2026 11:07:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF9F1F00A07;
 Mon,  7 Dec 2026 11:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796641653;
 bh=cxDEPl5CK7y7dmIbPLkApq/f6i1Q4STJK6t5ZYZn2tc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ko7XcHip0frRBs/52jzwA630BHyJfghsS5biGUPR8kX5tAtcb8S+VORl11lRvqQ3w
 HbivdK30XcuOPWqyRiHoYmhNjFZc6Coc8hesjUvHvKvkQMjiM+GZtlwOqjgQ+KUynl
 M5tXSILLi7BcxCDY+I9Hg0k5SFM4hK9aIZpR/BdcbCOAy06j/Eu1AEr5jhy8pCLXK1
 i85rczH+EnVi02hkbEj7HUDv4KD/C/E+6IS7BGuS1Bvo32FzIcxT3itL9FSfoP6Otr
 +okjVJc8Nw0E4DJYi2NnBVosTJ4kLzpND+6EpajUQJ/8o4kP0BCCnKLKz84rvaeLy+
 RtfaX3fKi6Xcw==
Message-ID: <sashiko-outbox-253854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 12/12] drm/xe/kunit: Test VGPU profiles import
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207104626.649886-13-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
 <20261207104626.649886-13-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:07:32 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/kunit: import_invalid_description() omits over-length
  -E2BIG test
--

commit 73beb3df45aa78556431ac7d4c5bb8f8018ecffe
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe/kunit: Test VGPU profiles import

This commit adds a KUnit test suite for VGPU profile blob decoding,
validation, replacement, and deletion in xe_sriov_pf_profiles.c.

> diff --git a/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c b/driv=
ers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
> new file mode 100644
> index 0000000000000..dd419bb2998dd
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c

[ ... ]

> +static void import_invalid_description(struct kunit *test)
> +{
> +	struct test_profile tp =3D TEST_PROFILE("VGPU_1");
> +	char *desc;
> +
> +	tp.desc =3D "tab\tseparated";
> +	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EILSEQ);
> +
> +	tp.desc =3D "non\xa0space";
> +	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EILSEQ);
> +
> +	tp.desc =3D NULL;
> +	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
> +	tp.name =3D "VGPU_2";
> +
> +	desc =3D kunit_kzalloc(test, sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_=
LEN, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, desc);
> +
> +	memset(desc, 'x', sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN);
> +	desc[sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN - 1] =3D '\0';
> +	tp.desc =3D desc;
> +	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
> +}

[Severity: Low]
Should import_invalid_description() also test an over-length description
against the -E2BIG check in klv_vgpu_profile_decoder()?

Unlike import_invalid_name() and import_invalid_devids(), this allocates
only sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN bytes and
NUL-terminates the last byte, leaving the -E2BIG path untested.

Allocating one extra byte would allow testing -E2BIG before truncating
desc to the maximum valid length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104626.6498=
86-1-piotr.piorkowski@intel.com?part=3D12
