Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1F7606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZqo5i7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD6A910E9D4;
	Fri, 11 Dec 2026 17:21:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FCE010E9D4
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 17:21:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3E2D04012E;
 Fri, 11 Dec 2026 17:21:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E68B1F01562;
 Fri, 11 Dec 2026 17:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797009664;
 bh=6m9Aya91U/zIIJdR67k16kfRAHQhI9RIUnd7GxRPxcg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nZqo5i7VySsb4bgsyoW3Zty9g1ySHGLfDY3keTPyCcDNxKEZU+MnbmbP6VSHi5Qw/
 8hDXT55a/Gr6WLN0uV6/t9ABTzrlr+YMnYFRbxpDWK1nc0RDgBID4Z3r4Ulal91+++
 nVlmcbjou6oRYs/wz/xPeYC+Jc7M0TYtsdamarJyxhq3URKt0gtb+8dwb4KQbNXaHv
 ncHM7QLPZPBlvg8BqWSkdRg9T2XyaiKK4uuA6GGttV01pHhdlLbSwGZnX7BLsIUOpz
 SI+7x5Zhq8+Kzt7+XEzvuRf7rHg6BIEmyiVbqdoPlAjGznMe2Fh5nCUFnJi0fCSaiN
 gSHlmA1X+QMzA==
Message-ID: <sashiko-outbox-264103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/xe/guc_pc: Refactor pc_adjust_freq_bounds for
 new changes
To: "Balasubramani Vivekanandan" <balasubramani.vivekanandan@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261211171307.2354707-5-balasubramani.vivekanandan@intel.com>
References: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
 <20261211171307.2354707-5-balasubramani.vivekanandan@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:21:03 +0000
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
- [High] drm/xe/guc_pc: min() signedness error in
  pc_adjust_freq_bounds()
--

commit 469438d8a78fa4aec2fae6e1809bd1b456817fdb
Author: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>

drm/xe/guc_pc: Refactor pc_adjust_freq_bounds for new changes

This commit refactors pc_adjust_freq_bounds() to compute the target min and
max frequencies before calling pc_set_max_freq() and pc_set_min_freq() once
each.

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 9558d7196a51a..7765b96264f5f 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c

[ ... ]

> @@ -925,24 +925,13 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *=
pc)
>  	 * overclocking. Let's adjust it to the Hardware RP0, which is the
>  	 * regular maximum
>  	 */
> -	if (pc_get_max_freq(pc) > pc->rp0_freq) {
> -		ret =3D pc_set_max_freq(pc, pc->rp0_freq);
> -		if (ret)
> -			goto out;
> -	}
> +	max_freq =3D min(pc_get_max_freq(pc), pc->rp0_freq);

[Severity: High]
Does this min() call break the build with a signedness error?

pc_get_max_freq() returns a signed int while pc->rp0_freq is a u32.  When
the compiler cannot statically prove the return value is non-negative (for
example under Clang, or GCC with -Os or sanitizers), min() fails its
compile-time signedness check.

Changing pc_get_max_freq() to return u32, matching pc_get_min_freq() and
decode_freq(), fixes the build failure and also avoids the signed/unsigned
comparison against max_freq later in pc_adjust_freq_bounds().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211171307.2354=
707-4-balasubramani.vivekanandan@intel.com?part=3D1
