Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3373606A68D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwWG5V8d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 999FB10E8D5;
	Wed,  9 Dec 2026 22:57:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F4C110ECC1
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:57:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F2FCD609E4;
 Wed,  9 Dec 2026 22:57:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981D51F0092B;
 Wed,  9 Dec 2026 22:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796857064;
 bh=YI5jPlG7yFAz/+ExG2vFLiIYxPdMU4YXoBgAt4yFXHc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YwWG5V8duApNHu4SVe2sDfrZJkR4Rrc7wIbGu0BOQDnZBIq28KZ88czHARBcuSAeN
 jnvsTkWHM/IZMew5phGWsw6QQcQxC7mo/Ezkqu2p39iZvfLHzdVhynH25KqCEQdRt3
 H8yUa+QKpbuwefYi2t1ZKZ20Oi6Pf61RioDzZt9rLi5jjdZ5xFoe1rypKhGPMztukH
 tjj+5/qXRjn131gVD5rtzx5hrxXErfTx8/4c/te4UrExL6hWNR58hrsdHt5afUFdia
 6ZzBhxiDYSVr+B/qIAiXSWbnbKT6Gqa4QwuuY4tsRbZDac1duBIeLdqUU4/TmIWq4w
 3lAPJkNlKzOxw==
Message-ID: <sashiko-outbox-259838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/14] drm/xe/vsec: Make xe_pmt_read() static
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-27-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-27-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:57:44 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/vsec: redundant xe_pmt_read() duplicates GUID lookup on
  sample reads
--

commit 9226268548444dadc215fe444b519a49c2390b6f
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Make xe_pmt_read() static

This commit makes xe_pmt_read() static and removes its declaration from
xe_vsec.h now that xe_pmt_read_sample() is its only caller.

> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 5d29dad28efd6..5a0abda550619 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -762,7 +762,7 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe=
, u32 record, u32 *guid)
>   * * count   number of bytes read on success
>   * * or any error from xe_pmt_telem_read()
>   */
> -int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data,=
 u32 count)
> +static int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64=
 *data, u32 count)
>  {
>  	u32 guid;
>  	int ret;

[Severity: Low]
Can xe_pmt_read() be removed instead of made static?

Its only caller, xe_pmt_read_sample(), already calls xe_pmt_get_telem_guid()
for the same record before calling xe_pmt_read().  Because xe_pmt_read() ju=
st
repeats xe_pmt_get_telem_guid() and calls xe_pmt_telem_read(), every sample
read runs the full GUID discovery sequence (runtime PM, firmware wait,
xe->pmt.lock, and MMIO discovery scan) twice.

Calling xe_pmt_telem_read() directly from xe_pmt_read_sample() with the
already-resolved guid avoids the duplicate lookup and allows dropping
xe_pmt_read() altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D11
