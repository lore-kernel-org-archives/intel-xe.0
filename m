Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDC1606A31C
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 20:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAxcm2cH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FDBA10F62B;
	Mon,  7 Dec 2026 20:16:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB83510F64A;
 Mon,  7 Dec 2026 20:16:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9581962467;
 Mon,  7 Dec 2026 20:16:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304E71F00A04;
 Mon,  7 Dec 2026 20:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796674576;
 bh=dJs5WdmxwL2NW1J46NyFdTKpV4NUyppiM75jVS4TD9M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cAxcm2cHZQ8yQPUAX1FlbKFJIf+rGDjt/AvtvULQ7a2QtFRXbqe21x/hkUTwTiWzD
 iH4RHe4tIMUaBockP53u8F9ZAISe5tDIBc+YHHpcL0RnYA9/rA/jVcwdXbdsVKvDXF
 28nBUls5X67T7fcWN2h1kxqcjyt9Ey9lWOUV3BWihqQ/Vb29LBDp7/5JIkD3yovC6H
 1awNnK9v6tYvxrmjKOcD7PJYSMgXyVBoeSNIarstpRG+UHPSr5sk5D/nkTRH2wxwky
 fXRQ69wxOGYjE/Z77KezMKegPp1XiNNMXZeWiNnOWyG+2/7o6j5XtlJ/W7ghn3/uC7
 aQ0UThumWAtzg==
Message-ID: <sashiko-outbox-254989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/13] drm/i915/dp: Allow rebuilding the source rate
 list
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-2-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-2-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:16:15 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dp: commit message omits v2 resume clarification
--

commit 8521879c9a6050ae5b5e1ef0149ece135fce626e
Author: Imre Deak <imre.deak@intel.com>

> drm/i915/dp: Allow rebuilding the source rate list
>
> Follow-up changes will move the handling of a legacy PHY to a different
> encoder, requiring the source rates to be rebuilt, allow for this.
>
> v2:
> - Clarify in the commit message that only the source rates need to be
>   rebuilt on resume.
>
> Signed-off-by: Imre Deak <imre.deak@intel.com>

[Severity: Low]
Did the v2 clarification get dropped from the commit message body?

The v2 note says the message clarifies that only the source rates need to
be rebuilt on resume, but the body mentions neither resume nor why only
the source rates (and not intel_dp->link.caps) need rebuilding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D1
