Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66939606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0Ijj+hF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2358D10E221;
	Wed, 30 Dec 2026 09:43:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 037A010E139;
 Wed, 30 Dec 2026 09:43:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B271343E30;
 Wed, 30 Dec 2026 09:43:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780D51F000D9;
 Wed, 30 Dec 2026 09:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798623815;
 bh=DCRk2jF8FTo3XeSzQyGKknHjhC9MszsN2I917GoWTVY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=M0Ijj+hFZMX+kJ3pR1w60EW29Pgl4SdSmrGOkd+NB6M7B2KKHTFp8bDQ5BiO3I0AI
 dnbbFW4+m5QYlpTeIECRnkpKmwmj714FNEE0f4OKODpB0fR+cLp7w2EF06RtCwau4l
 nDLoT8BeWZPthH7SSYDD9ZwvHROoIA68elctY6mECWQ7Yrhk+uDTNAWEo6GJxJA1o9
 ou5eplQKu3f5i60B5wWLu1bo1bEgOQj3j44aLkQKqxmJhyQu2LfdM+ueNXnREW8B3V
 Pjv/NJhPTYqoRpQVxo5fggTcC17wnqGU7fJye2TRVfKMqxxemzCimK0mjmxqV0LGjn
 lCvrGUuIKPeMw==
Message-ID: <sashiko-outbox-292632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/i915/display: Conditionally allow odd
 ypan/ysize on semiplanar
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261230-nv12-odd-ysize-v1-2-7614626309f4@intel.com>
References: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
 <20261230-nv12-odd-ysize-v1-2-7614626309f4@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:43:35 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/display: missing Fixes trailer for commit c128c31393ba
--

commit 14109c23c07a6f768587212d6aa674af873b564c
Author: Arun R Murthy <arun.r.murthy@intel.com>

> drm/i915/display: Conditionally allow odd ypan/ysize on semiplanar
>
> Commit c128c31393ba ("drm/i915/xe3p_lpd: Don't allow odd ypan or ysize
> with semiplanar format") unconditionally disallows odd ypan/ysize for
> semiplanar formats on display ver 35. Per Bspec an odd vertical size/pan
> only needs to be rejected when the chroma upsampler can't get a 1 line
> window between the end of V. Active and the start of the delayed V. Blank,
> i.e. when the plane touches the bottom of the pipe source with no delayed
> vblank and neither pipe nor plane scaling in use.
>
> Bspec: 68903
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>

[Severity: Low]
This fixes the overly restrictive check on display version 35 that
unconditionally rejected valid odd ypan/ysize semiplanar plane
configurations.  Should this include:

  Fixes: c128c31393ba ("drm/i915/xe3p_lpd: Don't allow odd ypan or ysize wi=
th semiplanar format")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-nv12-odd-y=
size-v1-0-7614626309f4@intel.com?part=3D2
