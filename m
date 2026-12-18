Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD46606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkNjL1mW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1627510EE0D;
	Fri, 18 Dec 2026 04:42:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CAD710EE0D;
 Fri, 18 Dec 2026 04:42:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 294074511B;
 Fri, 18 Dec 2026 04:42:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1D6A1F000DA;
 Fri, 18 Dec 2026 04:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797568948;
 bh=bArqkgSC4CG5MjnxEolxAZOvfCUS3S0aG0b+Wr/Vfs8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dkNjL1mWpM/Lp62Z97QNMc2kv06y3Lboam6I7LH7VtTPGiQUFi0p9dhANoJXgJftV
 fguRKQM05kcmsNVdhbpcBBaeVKm/ZTKUj1Eqnq1eeXjxeu2ccxDRVRTXfMmjiZT7i4
 AzQEKCEWfyNkOBQGQR3n7b6L1W9cJVMfh6paInls5TCMtJKQEuNpX3GzaUhiiufeZT
 8034VloZxy5CeoE6AZZ6i6TriIunI0VZs+K6a8eXrAE86B9Ow0WkYp+0DvsLYAcLFO
 6rSx8NtSFoR8F2CDasUIi0YvlbDMgvhFV/hOqBmpv1JA7MG0IVj/YuY9PWd8e1ZW3a
 2PZ1+Jbe035rA==
Message-ID: <sashiko-outbox-276708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/i915/display: Read out joiner pipe_src widths
To: "Nemesa Garg" <nemesa.garg@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218042603.1087470-4-nemesa.garg@intel.com>
References: <20261218042603.1087470-1-nemesa.garg@intel.com>
 <20261218042603.1087470-4-nemesa.garg@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:42:27 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/display: missing pipe power guard in
  intel_joiner_pipe_src_width()
--

commit 4a23702977936d108e1804d80e624ab8919cf767
Author: Nemesa Garg <nemesa.garg@intel.com>

drm/i915/display: Read out joiner pipe_src widths

This commit adds intel_joiner_pipe_src_width() to sum PIPESRC widths
across a pipe mask from hardware registers, and uses it during readout to
compute mode->hdisplay and per-pipe pipe_src x offsets for joined pipes.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index b4c820b3ce05a..1cd54319cf3c1 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -2377,8 +2377,23 @@ static void intel_splitter_adjust_timings(const st=
ruct intel_crtc_state *crtc_st
>  	mode->crtc_clock *=3D n;
>  }
> =20
> +static int intel_joiner_pipe_src_width(struct intel_display *display, u8=
 pipe_mask)
> +{
> +	struct intel_crtc *iter;
> +	int width =3D 0;
> +
> +	for_each_intel_crtc_in_pipe_mask(display, iter, pipe_mask) {
> +		u32 tmp =3D intel_de_read(display, PIPESRC(display, iter->pipe));
> +
> +		width +=3D REG_FIELD_GET(PIPESRC_WIDTH_MASK, tmp) + 1;
> +	}
> +
> +	return width;
> +}

[Severity: Medium]
Can intel_joiner_pipe_src_width() read PIPESRC on a power-gated pipe?

intel_crtc_readout_derived_state() previously did no MMIO reads, so
callers do not hold POWER_DOMAIN_PIPE().  In particular,
verify_crtc_state() can reach it via intel_encoder_get_config() after
intel_atomic_commit_tail() has put the power domain for a disabled CRTC.

Reading PIPESRC on a power-gated pipe triggers an unclaimed MMIO warning
and returns 0xffffffff, which adds 65536 to the width and truncates
mode->hdisplay to 0.

Wrapping each per-pipe read in
with_intel_display_power_if_enabled(display, POWER_DOMAIN_PIPE(iter->pipe)),
as done in enabled_uncompressed_joiner_pipes(), would guard the register
access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218042603.1087=
470-1-nemesa.garg@intel.com?part=3D3
