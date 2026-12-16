Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5E4606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTdafoiq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C8DE10E1A4;
	Wed, 16 Dec 2026 06:47:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB66B10E1A4
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:47:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CD6CE60E51;
 Wed, 16 Dec 2026 06:47:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BA91F00936;
 Wed, 16 Dec 2026 06:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797403656;
 bh=zom9iWZZ+5drO/hqOxVGIZEf1gokzzA5Jwa9dKlW1hk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TTdafoiq2mFiuc99UENCxUN7kw+Ibewn4sALfwO8uPWHEGJiZdbumqGtMNyXA0r/Y
 Aqp/ejqDP/Jf9vNgnDPcFVtL8RtxINnZd0usKHKNxfK68jRZgZ/fqoru/Ytl5aQlUM
 R5LvJHcBta9c4sGPYgzj3YXX0a/MR12BoSTlF2T9dmc8fbaZyCg+Vw/hWyCaW6AZcU
 SHyG/wEq/rWXXuS0Dim4j6zpGDqd1g/f3njZAgDgtzzNx1r73ODuklVOXdN1i1MPPv
 l/N/qA8dZPI6vu8hxkMg9k7EYaElxMhwL/f8Q/wQ//xsP2fz1HrmV29PT4xXeXPDQF
 tuLkdc3iBbycg==
Message-ID: <sashiko-outbox-272333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/3] drm/xe/ras: Skip page offline processing if
 page offline policy is disabled
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216063732.922450-7-soham.purkait@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-7-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:47:36 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: process_offline_pages() skips draining firmware SRAM
  offline queue
- [Low] drm/xe: vram_bad_pages debugfs reports max_pages 0 when
  offlining disabled
--

commit f7fc34559796ebaece88fbb1a1c260d80180d6dc
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Skip page offline processing if page offline policy is disabled

This commit adds an early return to process_offline_pages() when the VRAM
page offline policy is disabled.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 9568c41b0a698..7760a0d778041 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -423,6 +423,9 @@ static void process_offline_pages(struct xe_device *x=
e, u32 cmd, void *req, size
>  	size_t rlen;
>  	int ret, i;
> =20
> +	if (!xe_ras_get_enable_vram_page_offline(xe))
> +		return;

[Severity: Medium]
Does returning early here leave queued pages stuck in firmware SRAM?

process_offline_pages() is shared by get_offline_list() and
get_offline_queue().  When enable_vram_page_offline is false,
handle_page_offline() still sends XE_RAS_PAGE_ACTION_REMOVE when
notify_fw is true so firmware clears pending entries without offlining.

Skipping get_offline_queue() at probe leaves pre-existing entries
undrained in warm-retained SRAM, where they can accumulate or be
offlined if the device is later rebound with page offlining enabled
without a cold reset.

[Severity: Low]
Should xe_ttm_vram_debugfs_init() also gate the vram_bad_pages debugfs
entry on xe_ras_get_enable_vram_page_offline()?

state->max_pages is only populated in process_offline_pages() from the
XE_SYSCTRL_CMD_GET_OFFLINE_LIST response.  With this early return,
vram_bad_pages_show() prints max_pages: 0 when offlining is disabled,
while xe_drm_ras_register_retired_pages() skips creating its node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216063732.9224=
50-5-soham.purkait@intel.com?part=3D2
