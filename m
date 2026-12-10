Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80261606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQwoOAuk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4498D112FC7;
	Thu, 10 Dec 2026 22:46:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97EF7112FB3
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:45:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 547ED43F2D;
 Thu, 10 Dec 2026 22:45:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604541F0092B;
 Thu, 10 Dec 2026 22:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796942757;
 bh=DQdPUIJ62P4UcFSmpEfkR13uTzNsm6TyRmPi1V1/zHM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OQwoOAukToYkKe6vGWcS7cuo8WmuTg8LB4dvYu7MtFH4BwPRLWm/dI27DXAESUKYX
 N/p1Zw15hNdlVhlruureee8HMOMF2WMVdi1GxGENeaoRrwtseGVB1m1y9yFE5NdNFu
 CkUoJmTAN+tOt7kkn6HKqGTokDfHH9XJFbhGsSO71ez4Th9d0vCOPEXPS//Fi+xrAn
 okWa2/8l9wwBTZGDku7hEY1PMFwwI0H7UtINigD9poY/k1+2YszDrsrrCTMQP82zTn
 fNfU2NNrcO2KIF0ZVNheDQi6hZWs8tuA6BxQyrgVZiIVYJ+Tr8EKvTnLnXAreLxprM
 +TRawa6EnMXlg==
Message-ID: <sashiko-outbox-262156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/13] drm/xe/vsec: Remove xe_vsec_get_guid()
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210223733.1780862-21-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
 <20261210223733.1780862-21-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 22:45:54 +0000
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
- [Low] drm/xe/vsec: xe_pmt_telem_read() left non-static and exposed in
  xe_vsec.h
--

commit ada184533676c1ef9a1288f3b0a5bb07857d50d9
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Remove xe_vsec_get_guid()

This commit removes xe_vsec_get_guid(), its cached PUNIT GUID field in
struct xe_device, and the PUNIT GUID register definitions now that callers
use xe_pmt_read().

> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 36f343aa384a3..534adfb99c8ae 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -41,7 +41,6 @@ enum xe_pmt_cri_record {
> =20
>  void xe_vsec_init(struct xe_device *xe);
>  void xe_vsec_remove(struct xe_device *xe);
> -int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
>  int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t us=
er_offset, u32 count);
>  int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data,=
 u32 count);

[Severity: Low]
Can xe_pmt_telem_read() also be removed from xe_vsec.h and made static in
drivers/gpu/drm/xe/xe_vsec.c?

With external callers migrated to xe_pmt_read() and xe_vsec_get_guid()
removed, xe_pmt_telem_read() is only referenced inside xe_vsec.c, like the
other pmt_callbacks handlers.  Removing its prototype from xe_vsec.h also
allows dropping the now-unused struct device forward declaration there.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210223733.1780=
862-15-rodrigo.vivi@intel.com?part=3D6
