Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5EA606A32D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov3+/ftG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 045E910F48E;
	Mon, 14 Dec 2026 10:12:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9022910F48E;
 Mon, 14 Dec 2026 10:12:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 32BA945207;
 Mon, 14 Dec 2026 10:12:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8931F00936;
 Mon, 14 Dec 2026 10:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243143;
 bh=qMH3Zllr/nhuvY9QamHpGupd8wi5WL+ofLCPE2MWO7s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ov3+/ftGlffS1y+zzpiYq0mQ5LPSSMmVey9Kl3a6asEdlOXqwshtS9Re1GgW6tMg4
 2zX70EoUQ2vlN6qpQBw15AcDA8y6/cKDmbXzs0hlrbMEBlOfW9+Kr+5eQumQz8fwnn
 erVOo9A9ZBbqs/Bodi/RKnNvHboDTjab2nFIzpof3FjcdqngaUha+R7UpFTfi5Jsun
 WpVO0fy6QuiKbEuhhUqSQxHXFHx9ohkcjFRu6cLPpjaZuXXUvY8SRPCqO6NSfgbWFv
 2VluoAenxp1SCSgt06ORlqEHuL5Asua6h0/gg8qmM/rT+bengcMLfHmxGz6bGaADSu
 d8vxYKBIDc3RQ==
Message-ID: <sashiko-outbox-268273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/16] drm/xe/kunit: Build the MSA placement WA
 display tests
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-5-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-5-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:12:22 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe: duplicate KUnit suite name intel_dp_msa_wa collides with
  i915
- [Low] drm/i915: intel_dp_msa_wa_test_compute_m_n() compares struct
  padding bytes
--

commit 9aa067cc6b827f56c4dc59dc9a8665487f2e9487
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/xe/kunit: Build the MSA placement WA display tests

This commit adds the shared i915 display MSA placement WA KUnit tests to the
xe_display_test build.

> diff --git a/drivers/gpu/drm/xe/display/tests/Makefile b/drivers/gpu/drm/=
xe/display/tests/Makefile
> index c716864580721..924d5868b8dba 100644
> --- a/drivers/gpu/drm/xe/display/tests/Makefile
> +++ b/drivers/gpu/drm/xe/display/tests/Makefile
> @@ -10,4 +10,5 @@ $(obj)/i915-display/tests/%.o: $(srctree)/drivers/gpu/d=
rm/i915/display/tests/%.c
> =20
>  obj-$(CONFIG_DRM_XE_KUNIT_TEST) +=3D xe_display_test.o
>  xe_display_test-y =3D \
> -		i915-display/tests/intel_dp_link_test.o
> +		i915-display/tests/intel_dp_link_test.o \
> +		i915-display/tests/intel_dp_msa_wa_test.o

[Severity: Low]
Does adding intel_dp_msa_wa_test.o here cause a KUnit suite name collision
with i915_display_test?

intel_dp_msa_wa_test_suite in intel_dp_msa_wa_test.c hardcodes
.name =3D "intel_dp_msa_wa" for both builds.  When both suites register with
CONFIG_KUNIT_DEBUGFS, kunit_debugfs_create_suite() hits -EEXIST on the
second suite, logging a dmesg error and omitting its debugfs entries.

Differentiating .name under #ifdef I915 (for example, i915_dp_msa_wa vs
xe_dp_msa_wa) would avoid the collision.

[Severity: Low]
Can KUNIT_EXPECT_MEMEQ() in intel_dp_msa_wa_test_compute_m_n() compare
unspecified struct padding bytes on the error path?

struct intel_link_m_n has five u32 fields and two bool fields, leaving two
bytes of tail padding.  Initializing m_n via struct assignment from m_n_init
does not guarantee those padding bytes match, so comparing sizeof(m_n) can
fail spuriously under CONFIG_INIT_STACK_ALL_PATTERN or trip KMSAN.

Comparing the individual fields of struct intel_link_m_n instead would avoid
reading padding bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D4
