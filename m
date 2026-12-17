Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08243606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 07:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9VJJbge
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C252310E78C;
	Thu, 17 Dec 2026 07:23:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8650410E8CE
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 07:23:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A87BD61B6E;
 Thu, 17 Dec 2026 07:23:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8B41F01568;
 Thu, 17 Dec 2026 07:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797492189;
 bh=jo76NJu/aGymygFxxf9qpGI1sAErWFZW4WMoj0WWgRg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=H9VJJbgelVoDnX0pVPM+52709zB6fGA/MQom/90rjjNOeE7pv/mTgSY4WgWbwofHQ
 mEuBiiV3nt+HydAPCLzjvLKIAkLGXKgcm3ldNXmAIJJ10fQc5u/bnbefpzQH4cEA3S
 Bq19CdiddsVsKcntQRmf+y0Of1MqtuI6IokRoRGxrdY1Mw5LOzn9XZFcMAqZUiMmct
 LaOoX+KK2kBw47M1xZIOFhsMP2qoO6Xsog9T0kbJcsrHFyyKrZo2HbRJXWwxnIJPQV
 bkr8t9nP5JAdU3i0Ac3j1Q5pP2zN1/dNNRdfi5VAbct82zsLKnUUDs9jYZahhNO2iX
 X7CZHqg5UxLFQ==
Message-ID: <sashiko-outbox-274679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] Docs/ABI: drm/xe: correct Xe GPU max memory
 bandwidth unit
To: "Nareshkumar Gollakoti" <naresh.kumar.g@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217071339.2585346-1-naresh.kumar.g@intel.com>
References: <20261217071339.2585346-1-naresh.kumar.g@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:23:08 +0000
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
- [Low] drm/xe: xe_vram_config.c still documents max_bw in Mbps instead
  of MBps
--

commit 0bef6aa86df544f067614541a5497fef794c2186
Author: Nareshkumar Gollakoti <naresh.kumar.g@intel.com>

Docs/ABI: drm/xe: correct Xe GPU max memory bandwidth unit

This commit updates the sysfs ABI documentation for tile<N>/memory/max_bw
to state that the reported maximum memory bandwidth is in megabytes per
second (MBps) instead of megabits per second (Mbps).

> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu b/Docume=
ntation/ABI/testing/sysfs-driver-intel-xe-gpu
> index 2ff5939af249e..c5fa0d76038a7 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> @@ -15,7 +15,7 @@ KernelVersion:	7.5
>  Contact:	intel-xe@lists.freedesktop.org
>  Description:
>  		RO. Maximum achievable memory bandwidth reported by firmware, in
> -		megabits per second (Mbps), as a decimal integer.
> +		megabytes per second (MBps), as a decimal integer.

[Severity: Low]
Should the DOC: Xe VRAM config kernel-doc comment in
drivers/gpu/drm/xe/xe_vram_config.c also be updated to MBps?  It still
documents device/tile#/memory/max_bw in Mbps, leaving an 8x unit
contradiction with this ABI entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217071339.2585=
346-1-naresh.kumar.g@intel.com?part=3D1
