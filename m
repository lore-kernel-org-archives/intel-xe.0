Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A9F606A696
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQcnLI/B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 571F610E227;
	Thu, 10 Dec 2026 10:16:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84F3410E227
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:16:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8390061195;
 Thu, 10 Dec 2026 10:16:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FFAA1F00A15;
 Thu, 10 Dec 2026 10:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796897787;
 bh=l6Tissl/KuORqC2YE+xIw8reNUsgw04S8LD5uISogNw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lQcnLI/BxTGTICFOqHjWnPlU/gdOq+FBrVCx66wJBnjas83SOCSvErn7YW7/pWpW7
 +xhIcKrmBepi8Z8X7GlS4yfdvZoVh5vQVcvzlufTJn/QWJQfi0VChZPMazJvZHSzuc
 QHoKLuM4ZR6ZUZSPoZY55jifQACq3jOlE/RfZylybe1Qnsr/VlOP83z7VU7ZQ+dvpS
 Wl6Kr03dxKsVKQjmZeGjuo41oVzhoufTpX3vS3LUu1NXnoXBB9mQXcx0WLUjq6iBRv
 Homw9gCRjgaDIIpVaaD1w5Tq+XDOQ5a8foFNFxy/ggBDlviohcxE1Mjs8T4ERASQm/
 qgpNywM6hZf7w==
Message-ID: <sashiko-outbox-260768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] drm/xe/log: Add xe_log_* logging helpers for
 atomic context
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210100520.2552419-8-mallesh.koujalagi@intel.com>
References: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
 <20261210100520.2552419-8-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:16:26 +0000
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
- [Low] drm/xe: duplicate __xe_log_emit() and log_emit_cper() for atomic
  logging
--

commit b559b4efe689159759aa49372967a37a9bd7e718
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/log: Add xe_log_* logging helpers for atomic context

This commit adds __xe_log_emit_atomic() and atomic-context xe_log_* wrapper
macros in xe_log.c and xe_log.h.

> diff --git a/drivers/gpu/drm/xe/xe_log.c b/drivers/gpu/drm/xe/xe_log.c
> index 80e2b1724cebc..78c114754daa2 100644
> --- a/drivers/gpu/drm/xe/xe_log.c
> +++ b/drivers/gpu/drm/xe/xe_log.c
> @@ -25,6 +25,17 @@ static void log_emit_cper(struct pci_dev *pdev, int cp=
er_sev, enum xe_sigid sigi
>  		     component, location, data, len, vaf);
>  }
> =20
> +static void log_emit_cper_atomic(struct pci_dev *pdev, int cper_sev, enu=
m xe_sigid sigid,
> +				 u32 component, u32 location, const void *data, size_t len,
> +				 struct va_format *vaf)
> +{
> +	KUNIT_STATIC_STUB_REDIRECT(log_emit_cper_atomic, pdev, cper_sev, sigid,
> +				   component, location, data, len, vaf);
> +
> +	xe_cper_emit(xe_any_to_xe(pdev), cper_sev, sigid,
> +		     component, location, data, len, vaf);
> +}
> +
>  static const char *log_unknown_component_prefix(u32 component)
>  {
>  	u32 class =3D FIELD_GET(XE_LOG_COMPONENT_CLASS_MASK, component);

[ ... ]

> @@ -245,6 +256,23 @@ void __xe_log_emit(struct pci_dev *pdev, int cper_se=
v, enum xe_sigid sigid,
>  	va_end(args);
>  }
> =20
> +void __xe_log_emit_atomic(struct pci_dev *pdev, int cper_sev, enum xe_si=
gid sigid,
> +			  u32 component, u32 location, const void *data, size_t len,
> +			  const char *fmt, ...)
> +{
> +	struct va_format vaf;
> +	va_list args;
> +
> +	va_start(args, fmt);
> +	vaf.fmt =3D fmt;
> +	vaf.va =3D &args;
> +
> +	log_emit_dmesg(pdev, cper_sev, sigid, component, location, data, len, &=
vaf);
> +	log_emit_cper_atomic(pdev, cper_sev, sigid, component, location, data, =
len, &vaf);
> +
> +	va_end(args);
> +}
> +
>  #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
>  #include "tests/xe_log_kunit.c"
>  #endif

[Severity: Low]
Can __xe_log_emit() and log_emit_cper() take a gfp_t argument instead of
duplicating both functions for atomic context?

log_emit_cper_atomic() and __xe_log_emit_atomic() duplicate log_emit_cper()
and __xe_log_emit() verbatim; even after commit "drm/xe/cper: Add gfp
argument to xe_cper_emit()", the only difference is GFP_KERNEL vs
GFP_ATOMIC.

Splitting log_emit_cper() also splits the KUnit static-stub hook, preventing
tests that stub log_emit_cper() from intercepting atomic calls or verifying
the gfp_t flag passed to xe_cper_emit().

Since xe_log_emit() and xe_log_emit_atomic() are the only callers, passing
gfp_t into a single __xe_log_emit() and log_emit_cper() avoids both
duplicates and keeps one KUnit stub point.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100520.2552=
419-7-mallesh.koujalagi@intel.com?part=3D1
