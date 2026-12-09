Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09F5606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWeynkjL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B149210ECD1;
	Wed,  9 Dec 2026 23:46:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CBD810ED0C
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:46:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 72C7E60E22;
 Wed,  9 Dec 2026 23:46:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 176B41F00936;
 Wed,  9 Dec 2026 23:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796859999;
 bh=xciVXFQ9EGWL5s4b9e7RShlrH6McrdjdoZoOOUagINE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SWeynkjL8CYYPnsw5d3MoBRG9hdKnmI4CHYmu1TaxUMxYVrTWXF0F4KywGD9wKl2x
 7uIFyCxlCqozqSRIU9ekZySaAxaM0WpVwOIqCRW1/+SGWiWR9t6q2GitS8k9ED/oVD
 vWbWLN5Mz55iFWWuE2lgxSpglMgyPeacmRdJoIYvkzE0Kx771XkGzM0EHyc1QqCMrA
 d+4lnigAQj1LL2FaYaD2MBg23QfolIRa5i2cWd0U2bCSW2GNrcOHGs9nnWt8TSxAl2
 90UkGOD1Mg4hkdIljEZNVwgg/F16q734vgRl4N35a+lmZSGod0JzKKunWbI5jUNAo6
 CZFvZJLajrATQ==
Message-ID: <sashiko-outbox-259869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <6eefd8a3a264203fd6e1da4d3557bb3e01adbc63.1796858140.git.harish.chegondi@intel.com>
References: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
 <6eefd8a3a264203fd6e1da4d3557bb3e01adbc63.1796858140.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 23:46:38 +0000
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
- [Medium] drm/xe/eu_stall: missing write drain and GGTT invalidation
  before BO free
--

commit 94a2d351e7420e760b533b5afb61c0d1adc4434a
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Don't clear the buffer address when disabling EU stall

This commit changes xe_eu_stall_disable_locked() to clear only the
XEHPC_EUSTALL_BASE_ENABLE_SAMPLING bit via xe_gt_mcr_multicast_rmw()
instead of zeroing XEHPC_EUSTALL_BASE, leaving the EU stall buffer base
address programmed while sampling is disabled.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index c728f8f4f25ed..0628f98df3946 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -889,7 +889,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_st=
all_data_stream *stream)
> =20
>  	stream->enabled =3D false;
> =20
> -	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
> +	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENAB=
LE_SAMPLING, 0);
> =20
>  	cancel_delayed_work_sync(&stream->buf_poll_work);

[Severity: Medium]
Can in-progress EU stall writes still cause a DMA use-after-free on
stream->bo when the stream is closed?

xe_eu_stall_disable_locked() leaves stream->bo's GGTT address in
XEHPC_EUSTALL_BASE and clears the enable bit with a posted MMIO write,
without draining in-flight writes.  xe_eu_stall_stream_close() then calls
xe_eu_stall_data_buf_destroy() -> xe_bo_unpin_map_no_vm(stream->bo).

Because stream->bo has no dma_resv fences tracking EU stall writes,
ttm_bo_release() synchronously runs xe_ttm_tt_unpopulate() to DMA-unmap and
free the backing pages, then clears the GGTT PTEs and frees the GGTT range.
In-flight writes can hit freed pages or a new BO reusing that GGTT range.

In addition, xe_eu_stall_data_buf_alloc() omits XE_BO_FLAG_GGTT_INVALIDATE,
so ggtt_node_remove() skips GGTT and engine TLB invalidation and leaves
stale translations cached.  Draining hardware writes before destroying
stream->bo and setting XE_BO_FLAG_GGTT_INVALIDATE would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/f21b047f78b40ee8a44=
be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com?part=3D3
