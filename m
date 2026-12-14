Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8CD606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QccotMP/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFBDD10F4B1;
	Mon, 14 Dec 2026 10:14:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C4A910F4A5;
 Mon, 14 Dec 2026 10:14:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F28B62049;
 Mon, 14 Dec 2026 10:14:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1E01F01576;
 Mon, 14 Dec 2026 10:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243254;
 bh=5eG3dQjWrXGaOs5BfHHQOC2Pipb/qpty11S7cX8EGzI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QccotMP/VWp5vu2JhIHL+0ug/VcuFUXA4CBv5xYOOjbO4EH1q++8iHTa+OgpH9MYV
 D9bE9tpDxr1JeugqpmBaYsCvRuc+Xe32lg3aZcAeNRimI6rY79Upzduuloqbput4uX
 +XZFUSWRnEfEs4KhuX9OYv8PXeGFweo9DT1JauvusMHAk1jg7xyjv2ydvIDBXphy61
 JAwoE0YjtFXMPZmMUHc0MHNidrVmH8kqGwJb/sDX0xxb+TfkMvBIy2TX228n87MXKE
 0BAyfOxbmjxexsC5sRjR4TjKzWOvzZU3UT8OcFTS+L4OY3H71WGk9JpLNItfrKDrm9
 Zbrk9HwP3Pqig==
Message-ID: <sashiko-outbox-268281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/16] drm/i915/kunit: Export the MSA placement WA
 Data M/N helper for testing
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:14:14 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/display: triplicate KUnit test-ops export boilerplate
  in intel_dp
--

commit 183897a8fbfa672fb362c56a6bdcec10135095b6
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/kunit: Export the MSA placement WA Data M/N helper for testing

This commit exports intel_dp_msa_wa_compute_m_n() via a KUnit test ops table
under separate i915 and xe symbol names for upcoming tests.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index e9ce38152455f..9fb284c7d5d47 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -8262,3 +8264,32 @@ void intel_dp_link_cleanup(struct intel_dp *intel_=
dp)
>  	intel_dp_link_caps_cleanup(intel_dp->link.caps);
>  	intel_dp_link_training_cleanup(intel_dp->link.training);
>  }
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +
> +#define __INIT_MEMBER(__name, __fn) \
> +	.__name =3D __fn,
> +
> +#define INTEL_DP_MSA_WA_TEST_OPS_INIT \
> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__INIT_MEMBER)
> +
> +#ifdef I915
> +
> +const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops =
=3D {
> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
> +};
> +EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_msa_wa_test_ops);
> +
> +#else
> +
> +const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops =
=3D {
> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
> +};
> +EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_msa_wa_test_ops);
> +
> +#endif	/* I915 */
> +
> +#undef INTEL_DP_MSA_WA_TEST_OPS_INIT
> +#undef __INIT_MEMBER
> +
> +#endif	/* CONFIG_KUNIT */
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i9=
15/display/intel_dp.h
> index 3265d8424b309..873f717e8eb65 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -256,4 +256,30 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_c=
rtc_state *crtc_state,
>  				int link_rate, int lane_count, int link_bpp_x16,
>  				bool dsc, struct intel_link_m_n *m_n);
> =20
> +#if IS_ENABLED(CONFIG_KUNIT)
> +
> +#define INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__X) \
> +	__X(msa_wa_compute_m_n,	intel_dp_msa_wa_compute_m_n)
> +
> +#define __DECLARE_MEMBER(__name, __fn) \
> +	typeof(__fn) *__name;
> +
> +#define INTEL_DP_MSA_WA_TEST_OPS_DECLARE \
> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__DECLARE_MEMBER)
> +
> +struct intel_dp_msa_wa_test_ops {
> +	INTEL_DP_MSA_WA_TEST_OPS_DECLARE
> +};
> +
> +#undef INTEL_DP_MSA_WA_TEST_OPS_DECLARE
> +#undef __DECLARE_MEMBER
> +
> +#ifdef I915
> +extern const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test=
_ops;
> +#else
> +extern const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_tes=
t_ops;
> +#endif	/* I915 */
> +
> +#endif	/* CONFIG_KUNIT */
> +
>  #endif /* __INTEL_DP_H__ */

[Severity: Low]
Can this KUnit test-ops boilerplate be factored into shared display helper
macros?

Both the struct/extern declaration in intel_dp.h and the table definition
with EXPORT_SYMBOL_IF_KUNIT() in intel_dp.c duplicate the same pattern
already copied in intel_dp_link_caps.{c,h} and intel_dp_link_training.{c,h}.
Within this patch itself, the #ifdef I915 / #else branches repeat the
declarations and definitions with only the i915_display_ and intel_display_
symbol prefixes differing.

Any change to the display KUnit export convention, like bb2635be7646
("drm/i915/dp: use EXPORT_SYMBOL_IF_KUNIT() for kunit helpers"), has to be
replicated across all three file pairs, and intel_dp.h reuses the
__DECLARE_MEMBER macro name from intel_dp_link_caps.h, relying on manual
#undef cleanup to avoid redefinition warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D2
