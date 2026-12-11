Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72C6606A33B
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 17:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQz2zoS/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A33AE10E667;
	Fri, 11 Dec 2026 17:16:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B2F410E667
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 17:15:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E0FFA6372F;
 Fri, 11 Dec 2026 17:15:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857AA1F01564;
 Fri, 11 Dec 2026 17:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797009353;
 bh=/f6Y8NPhmga8QUHMGkxCie+T/NYGd9wMUVMyf5lJLXQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QQz2zoS//SFjvedu+hus8aELBeI/8RIMcsqC8hQ3Z0v4KpmkX3c//bph7Xflj72Qw
 DbDTdptjE0bto/x+7ALY4CyIiNfW9v10lOUD/OJ6z6yu+euTdcrMBQ/vx1Bd74cG6p
 +IxptCsUo2o84C9lUhNvzxDB8AVS0ysnNilLoeaq9FGP7gIW2UzeCGZmLCF/kXjTkf
 DH8aq4FIabbmCgwiJxV4XX4qsvWwjN/BLa3nmxifHcWbgjLi2/DbYwujUm0BZfTXgX
 36aeZNJ/eW/pB5YcahHQdBb1sD8QfG5cxeWlnPAMwkrgwIKWb3nXnqPPgkYJYOYPy7
 8wSs6KGl2tCAA==
Message-ID: <sashiko-outbox-264087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe/guc_pc: Fix the minimum frequency within rp0
To: "Balasubramani Vivekanandan" <balasubramani.vivekanandan@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261211171307.2354707-6-balasubramani.vivekanandan@intel.com>
References: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
 <20261211171307.2354707-6-balasubramani.vivekanandan@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:15:53 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/guc_pc: min() signedness mismatch in
  pc_adjust_freq_bounds()
- [Low] drm/xe/guc_pc: Fixes trailer cites unrelated xe_pci.c commit
--

commit 06afbec547813923f85afd81badc1fe118184875
Author: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>

> drm/xe/guc_pc: Fix the minimum frequency within rp0
>
> CRI and BMG platforms set the mininum frequency to BMG_MIN_FREQ. It is
> possible that rp0 can be set to a value less than BMG_MIN_FREQ.
> In that case, pc_set_min_freq fails to set to frequency to
> BMG_MIN_FREQ leading to driver load failure.
>
> Clamp the minimum frequency to rp0.
>
> While fixing the minimum frequency ensure the max frequency is also
> adjusted.
>
> Fixes: 0305271b007d3 ("drm/xe/cri: Drop force_probe requirement")
> Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@int=
el.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  0305271b007d ("drm/xe/cri:
Drop force_probe requirement") only removed .require_force_probe in
xe_pci.c and uses a 13-character hash, so stable backport tooling will
miss kernels that carry the unclamped BMG_MIN_FREQ logic without it.

Should this use 12-character hashes pointing to the commits that
introduced the unclamped BMG_MIN_FREQ programming instead?

  Fixes: bdde16c9ac5c ("drm/xe/bmg: Update Wa_14022085890")
  Fixes: d0672008cde3 ("drm/xe: Set GT rp min frequency as 1.2GHz default f=
or BMG/CRI")

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 7765b96264f5f..753c0475b7e80 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -944,8 +944,12 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *p=
c)
>  	 * we aren't expecting high power output across board
>  	 *
>  	 */
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> -		min_freq =3D BMG_MIN_FREQ;
> +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
> +		min_freq =3D min(BMG_MIN_FREQ, pc->rp0_freq);
> +
> +		if (max_freq < BMG_MIN_FREQ)
> +			max_freq =3D min(BMG_MIN_FREQ, pc->rp0_freq);
> +	}
> =20
>  	if (max_freq !=3D pc_get_max_freq(pc)) {
>  		ret =3D pc_set_max_freq(pc, max_freq);

[Severity: Medium]
Can min(pc_get_max_freq(pc), pc->rp0_freq) earlier in
pc_adjust_freq_bounds() (added by commit "drm/xe/guc_pc: Refactor
pc_adjust_freq_bounds for new changes") fail to compile with a signedness
error?

pc_get_max_freq() returns signed int while pc->rp0_freq is u32.  When the
compiler does not inline pc_get_max_freq() or cannot statically prove the
result is non-negative, such as with CONFIG_CC_OPTIMIZE_FOR_SIZE=3Dy, min()
triggers the signedness BUILD_BUG_ON_MSG in include/linux/minmax.h and
breaks the build of xe_guc_pc.c.

Changing pc_get_max_freq() to return u32, matching decode_freq() and
pc_get_min_freq(), fixes the min() mismatch and the signed-to-unsigned
comparison in max_freq !=3D pc_get_max_freq(pc).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211171307.2354=
707-4-balasubramani.vivekanandan@intel.com?part=3D2
