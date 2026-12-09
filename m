Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21569606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LL981gcN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB141112183;
	Wed,  9 Dec 2026 10:58:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED0CF112174;
 Wed,  9 Dec 2026 10:58:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EAD32611B9;
 Wed,  9 Dec 2026 10:58:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852581F0092B;
 Wed,  9 Dec 2026 10:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796813904;
 bh=FkXnZXZ/6GA5mzc1IA2wwpCZ5dZCWWov904kyW+/AaA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LL981gcNpigbGbqgwbhZyxJeTvmx/uZgnwqx1wcYRLTCwJM3usmWm7Kzv40gH592g
 oyDV3krdBVTySrDE3YyVC95/n40cHTlJ6aeyOPAoIqzF9MXUFPSOVB4EpMuayKS+Qf
 xxhVNVtyrVgr+AOZxrQbAHpjeZxS1Zk5LjYuzB5Gibk6IRvkl82NDvvvZ54fHa4W2w
 mxSI3fQIUoS6nLu0cSmY8ybIe3xTw9SO//kTKbrgV6pyrVjXEOmACXGwQ2UXSSaeSY
 Jz0HYq4RouHMfmjHzZZ86NL1i+qllGi9fLlE3Jerdf08h1YDhsGTUXO478YnM75E1w
 KORl+tCy54tWA==
Message-ID: <sashiko-outbox-258559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe: remove final compat i915 header
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209105209.1546943-2-jani.nikula@intel.com>
References: <20261209105209.1546943-1-jani.nikula@intel.com>
 <20261209105209.1546943-2-jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:58:24 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: stale MAINTAINERS entry for removed compat-i915-headers
  directory
--

commit 4b011d4e5bf55c5b70b7a7bc31a6ae5d0715766b
Author: Jani Nikula <jani.nikula@intel.com>

drm/xe: remove final compat i915 header

This commit deletes the last remaining header in
drivers/gpu/drm/xe/compat-i915-headers/ and drops the subdirectory from
the xe Makefile.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h b/dri=
vers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
> deleted file mode 100644
> index 723279c975b11..0000000000000
> --- a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
> +++ /dev/null
> @@ -1,6 +0,0 @@
> -/* SPDX-License-Identifier: MIT */
> -/*
> - * Copyright =C2=A9 2023 Intel Corporation
> - */
> -
> -#include "../../i915/i915_reg_defs.h"

[Severity: Low]
Should this commit also remove the stale
F: drivers/gpu/drm/xe/compat-i915-headers entry from MAINTAINERS?
Deleting the last file in that directory leaves the pattern dangling and
triggers a no-file-matches warning from
scripts/get_maintainer.pl --self-test=3Dpatterns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209105209.1546=
943-1-jani.nikula@intel.com?part=3D2
