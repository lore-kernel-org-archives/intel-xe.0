Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF657606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzPCg6xT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEF5E10F4CC;
	Mon, 14 Dec 2026 10:15:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB80B10F4A3;
 Mon, 14 Dec 2026 10:15:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 26D236205E;
 Mon, 14 Dec 2026 10:15:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C3F1F01564;
 Mon, 14 Dec 2026 10:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243323;
 bh=i5Kl0252/9xxSpo7pojGaXWq8FwcEfjdm5pcpVZCChQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HzPCg6xT+nq7kyLDJ9yph99ftxy2+6xmHLUzD8d80ypVKwj4xps5+V6rKQeXxSZSo
 pHW1dpahMydTG5jqZYARgxLnXWXSM31JXCq+nF49VWf0uqByUAjQoh9bWwOmiRGOTl
 nkC/op9s+6bC5GEnbHK5/WTxudxpj28rcIk3+m6uMhfzUgXCD3V+VQjvmcZStf3T38
 gLL/ULXlYUU6wplN/8opHiIQwXMaoZvRfSqYC7WeHprpUqfruOhuFR8ZVqSnALyF+w
 0Ac7493/RxxYLp7uKibbN2HyleLvJJtNpEhY7h+0Jq+vcjdFom0eSkvxtQEyNfGldX
 N6t/LaCOjkgkg==
Message-ID: <sashiko-outbox-268282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/16] drm/i915/audio: Reset the Hblank Early fields
 on each enable
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-7-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-7-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:15:23 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/audio: missing Fixes trailer for commit 48b8b04c791d
--

commit 9f5231e3433a010622fd954f402ef3301409a96e
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

> drm/i915/audio: Reset the Hblank Early fields on each enable
>
> AUD_CONFIG_BE is read-modify-written, and the Hblank Early start
> count and the samples per line fields are cleared only in the 4k DSC
> branch. A modeset on the same transcoder that doesn't take that branch
> keeps the values programmed by an earlier one, for example the 128
> tcclk start count of a 4k DSC mode.
>
> Clear the two fields on every enable, so that a modeset which doesn't
> program them doesn't inherit the values of an earlier one. A cleared
> start count is 8 tcclks and a cleared samples per line is all the
> samples in the buffer.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

[Severity: Low]
This fixes a bug where stale Hblank Early fields are inherited across
modesets on the same transcoder.  Should this include a Fixes tag?

  Fixes: 48b8b04c791d ("drm/i915/display: Enable DP Display Audio WA")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D6
