Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FEA606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4oryADd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A412610E0B8;
	Mon, 14 Dec 2026 05:17:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8966F10E0B8;
 Mon, 14 Dec 2026 05:17:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 36FB14039D;
 Mon, 14 Dec 2026 05:17:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D0A1F00936;
 Mon, 14 Dec 2026 05:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797225443;
 bh=2eFYLLPqZidT5pJKieQlCqYRaECL9w/uuIeMtpOtM/0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=m4oryADdB63EGTHXM3kzI80lYRhw12OmEwYuqhVui+rErJlXh7tLZ0gswI8BNvdnR
 jKTBQEK0a6K6MgNOL86RHbcJm/2EqK9cUQK0CegS3psYJ/ZqziH+9e7FsKLeYho+HI
 DCQRescKKI4V3/WkpBjfc53uXgmZKufB84sb4f51TiwYHQ49gQU2fcKQUMcFzyUZ3C
 meVFIs8W1FSg8VrNWb6zdOBzohC9iFiZjj/SISFmED65zD7sFrtzsaCEA7MGdMtzj4
 TUg7j5gZXNqvrAU1mm/hFD/uzt9p8iuMBTzrgbMqJkUtMEb7o5QER7cLWIVb56nBCD
 V5FUc500q5wyw==
Message-ID: <sashiko-outbox-267831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/18] drm/i915/pipelock: Document pipelock
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214050503.1231136-10-suraj.kandpal@intel.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-10-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 05:17:22 +0000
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
- [Low] drm/i915/pipelock: DOC claims port sync defeatured from Xe3
  instead of Xe3p
--

commit 30ecaf532ae54ee8def00db4172634cd97badb86
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Document pipelock

This commit adds kernel-doc documentation for transcoder pipelock in
intel_pipelock.c and wires it into the Intel display documentation.

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 67c643b6626c5..41bbd96ecbe03 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -7,6 +7,58 @@
>  #include "intel_display_types.h"
>  #include "intel_pipelock.h"
> =20
> +/**
> + * DOC: Transcoder Pipelock
> + *
> + * Pipelock is a local variant of Genlock. It locks the timing generator=
s (TG)
> + * of several transcoders in the same display engine together, so that t=
hey
> + * run at the same frequency and phase. The driver uses it to keep the t=
iles
> + * of a tiled display in sync, in place of transcoder port sync, which is
> + * defeatured from Xe3 onwards. Pipelock is used on platforms where
> + * HAS_PIPELOCK() is true, older platforms keep using port sync.

[Severity: Low]
Should this say Xe3p instead of Xe3?

HAS_PIPELOCK() is defined for DISPLAY_VER() >=3D 35 (Xe3p_LPD), while
intel_ddi_port_sync_transcoders() still enables port sync through display
version 30 (Xe3_LPD) via IS_DISPLAY_VER(display, 9, 30).

Saying port sync is defeatured from Xe3 onwards contradicts both those
version checks and the next sentence stating that older platforms keep
using port sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214050503.1231=
136-1-suraj.kandpal@intel.com?part=3D9
