Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A32606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPVY36xa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05C6810F4CA;
	Tue, 15 Dec 2026 03:34:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6526510E44F;
 Tue, 15 Dec 2026 03:34:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 820C260EFE;
 Tue, 15 Dec 2026 03:34:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9661F01564;
 Tue, 15 Dec 2026 03:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797305683;
 bh=nHMVMOdEY9onZYqhs8osaWEK4to3ED5coWUT8YiqIhs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZPVY36xaYfCKarDL7edQz3BQU0dDwzkwAWFfAOKq5IOGThKdeiFFAbN0hHYkkW2UR
 xclgXyT+L3c/t2HbaMsWqNxoYieDxGR7sUgjEzthhEeBEeegSnTKj8PzK9zIrvARL6
 Cz4sifE8TV30trs7eaTisXLwwkNjBSlWUmg0+QRGIGs1CDI2zWKqoR3hsp4rpodfQM
 FBUudelrnnhTlqTRDgiCbDb2IYTD+0C+TfBB7MCj7od6qz1qdhi2zZ9SS2whKlbYpJ
 Gr1e5Z62day+IPO2qfjV2U8UlA6hZ8k/kTpBFSZVW32sSr0IvkEIQin43S8xb5nY7K
 at4JM1Hh/51gA==
Message-ID: <sashiko-outbox-269925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/18] drm/i915/pipelock: Document pipelock
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215032321.1614255-10-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-10-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:34:42 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/pipelock: DOC claims port sync defeatured from Xe3
  instead of Xe3p
--

commit 0370eef8cca869b2041a6bade92c8107560d1e48
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Document pipelock

This patch adds a DOC comment describing transcoder pipelock to
intel_pipelock.c and includes it in the Intel display documentation.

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

HAS_PIPELOCK() is defined as DISPLAY_VER(display) >=3D 35 (Xe3p_LPD), and
intel_ddi_port_sync_transcoders() keeps port sync enabled for
IS_DISPLAY_VER(display, 9, 30), which includes Xe3_LPD (display version 30).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215032321.1614=
255-1-suraj.kandpal@intel.com?part=3D9
