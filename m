Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECABD606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 07:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anqbb5jQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B133E10F03C;
	Mon,  7 Dec 2026 07:52:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E963110F03A;
 Mon,  7 Dec 2026 07:52:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6C7461D2F;
 Mon,  7 Dec 2026 07:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840C61F00936;
 Mon,  7 Dec 2026 07:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796629960;
 bh=poiUa5bqUTVqfHhRqArzLh/v7U5qiHZ8Gyfba4lKNG0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=anqbb5jQrJvWKWaejf2NagtSpiM5fHLSELcvev+E4snsnO2zojNrUS7ojkIPq2qZs
 HG0folhuGY5Kz1gUUDHnrRC9HFHwZ1kxdqbQPTWUW4SeuOrK0YBpMSyEHpChWgz2qq
 EOJIlqbgJM54O71rALDy+NNslrh6RfPgAhiMKQEHeUwVlaU8guTd0wk8vz5MfioaXE
 oarU1LeZeCH/g2sev/pYEFoyTbNabqfEDFOn7yI8xMKxW3g/aO9tNP8dW2lFYmV2Ym
 LaojBAC0C1lUAE1+o1eTmTsNTlVb97AIX3WGP1duyLn80tgOy4flezmN5Ylwt8WZRi
 ggIoI31lB4l3w==
Message-ID: <sashiko-outbox-253514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/i915/cmtg: Increase CMTG disable timeout to 100ms
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207073135.2336240-2-animesh.manna@intel.com>
References: <20261207073135.2336240-1-animesh.manna@intel.com>
 <20261207073135.2336240-2-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:52:40 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/cmtg: CI-only timeout bump in intel_cmtg_disable()
  lacks root cause
- [Low] drm/i915/cmtg: missing Fixes trailer referencing commit
  3bb44e8d421a
--

commit b4fabff0f1488cdcbb09e6d87153b06fae586b4a
Author: Animesh Manna <animesh.manna@intel.com>

> drm/i915/cmtg: Increase CMTG disable timeout to 100ms
>
> CI intermittently reports "CMTG: <transcoder> disable timeout" warnings
> from intel_cmtg_disable(), where CMTG_STATE in TRANS_CMTG_CTL does not
> clear within 50ms after CMTG_ENABLE is cleared. The issue is not
> reproducible locally. This is an initial test patch for CI validation onl=
y.
>
> Signed-off-by: Animesh Manna <animesh.manna@intel.com>

[Severity: Low]
Once the fix is finalized for upstream merge, should this include a Fixes
tag for the commit that introduced intel_cmtg_disable() and its 50ms
timeout?

  Fixes: 3bb44e8d421a ("drm/i915/cmtg: Modify existing hook to disable CMTG=
")

> diff --git a/drivers/gpu/drm/i915/display/intel_cmtg.c b/drivers/gpu/drm/=
i915/display/intel_cmtg.c
> index b7f4c4755bf0b..4b4ed4b48435e 100644
> --- a/drivers/gpu/drm/i915/display/intel_cmtg.c
> +++ b/drivers/gpu/drm/i915/display/intel_cmtg.c
> @@ -206,7 +206,7 @@ void intel_cmtg_disable(const struct intel_crtc_state=
 *crtc_state)
> =20
>  	intel_de_rmw(display, TRANS_CMTG_CTL(cpu_transcoder), CMTG_ENABLE, 0);
> =20
> -	if (intel_de_wait_for_clear_ms(display, TRANS_CMTG_CTL(cpu_transcoder),=
 CMTG_STATE, 50)) {
> +	if (intel_de_wait_for_clear_ms(display, TRANS_CMTG_CTL(cpu_transcoder),=
 CMTG_STATE, 100)) {
>  		drm_WARN(display->drm, 1, "CMTG: %s disable timeout\n",
>  			 transcoder_name(cpu_transcoder));
>  		return;

[Severity: Medium]
Is this patch ready for upstream merge while it is still an unverified CI
experiment without a root cause?

Doubling the CMTG_STATE timeout from 50ms to 100ms without hardware timing
justification risks masking an underlying CMTG disable sequencing bug and
doubles the synchronous stall when CMTG_STATE is genuinely stuck.

In addition, intel_cmtg_enable_sync() still uses a 50ms timeout while
waiting for CMTG_SYNC_TO_PORT to clear on a frame boundary.  If long frame
durations are causing the disable timeout, the enable path shares the same
exposure and this change leaves an unexplained asymmetry between the two.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207073135.2336=
240-1-animesh.manna@intel.com?part=3D2
