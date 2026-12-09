Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E63A606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2iCpw6r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63C3910E89F;
	Wed,  9 Dec 2026 22:57:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB8310E8D5
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:57:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5997F609E4;
 Wed,  9 Dec 2026 22:57:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0009F1F00936;
 Wed,  9 Dec 2026 22:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796857049;
 bh=aZEBk0GUbefsOtzwexM2L1fAnrH6vFUh08hNRyRkyik=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=j2iCpw6reUUHO/I2laQkxBVSSJ/wYj2InlUhP8XYdsemyr+BLEwcrx4sXY0zJTBky
 FaO74gkaQp3SVhml9sJKTm/c1uvnljhzhilQivOf5kpF+za+wIMOGUhhyT9ZvWwQIo
 6zZErg+nW6zkIpdgwFbQCkhI4VCxygOY8aQrYwE0tgSUBa2jZ3yjrclt9i0n4PJ4js
 roFfhBgANppEN49m2kugqY0rM4Y2oB+BuGH6t6GdseOl+Lv1FxTvtDhqFt/XNaX6m+
 2ZfAep1czQmQbtzLwkPgg0hruOhsF+u7TAbIDEZvSSszT8Kpe1eVf7v8rJGq/d77vd
 XQk2N9LWUZX8Q==
Message-ID: <sashiko-outbox-259837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/14] drm/xe/hwmon: Do not read the BMG energy where
 the PMT telemetry has none
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-28-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-28-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:57:28 +0000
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/hwmon: missing Fixes trailer for BMG rev1 PMT energy bug
  fix
--

commit 191b393ef553da8bf0fa2373dcdc5bc982c5a789
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

> drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has none
>
> The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
> energy samples: where the energy is read, it has ADM_FREQUENCY and other
> ADM samples. The energy attributes are only hidden there because those
> samples happen to read as 0 at probe, and would show them otherwise.
>
> Leave the energy out of the definition of that telemetry, so the energy
> read returns -ENOENT there, and do not warn about it.
>
> Behavior change: on BMG with the first PUNIT telemetry, the energy
> attributes are never shown, instead of being shown if the ADM samples
> read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
> where the energy is defined.
>
> v2 (Rodrigo+LLM):
>  - Log at debug level when the telemetry has no energy (Karthik).
>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

[Severity: Low]
This fixes a pre-existing bug where Battlemage devices with PUNIT rev1
telemetry unconditionally read PMT offset 0x30 as energy in
xe_hwmon_energy_get().  Should this include:

  Fixes: 0c5405d3aa4a ("drm/xe/hwmon: Read energy status from PMT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D12
