Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03403606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEsY4XjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBD7810E11B;
	Mon, 14 Dec 2026 08:31:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D67CE10F326
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:31:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 297B5600D1;
 Mon, 14 Dec 2026 08:31:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D871F01569;
 Mon, 14 Dec 2026 08:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797237111;
 bh=mNoHBVjb63WcOGRt9x3AL+nobY/v87xwvrNMYIV8Uj4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oEsY4XjXTWTIIhrYYf8G5+LBEIJdTTlNe2M5PEA5eylknxquFuA4+RdVbxAVMFybS
 1pnDgyF2YidKn6JXAycBw77+uKBCZ9ARAiHPR0Ks7Lw/mw7p4/8axb/1IYBpyqWr1b
 3zYS2P72ViHc1CbCZO66H16BDFVMKrhPpkKacoX9V6HvNDMWcHE/nURCnL9419XhRW
 EfIC3ckfSSByvjKyYgv0z6aCb6mKta1n2gRAaud70JtgIuPOds1iJk3Tqq2i8aOGCM
 sWNs3GF1/+V5OzMshoJWXg4mlxi4pwjVcB1MH38rM2BxuDZMLYFq/GPFFVfhOq6IMo
 qr340s8x42/yw==
Message-ID: <sashiko-outbox-268113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/xe/guc_pc: Clamp the minimum frequency to RP0
To: "Balasubramani Vivekanandan" <balasubramani.vivekanandan@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214083146.2454582-8-balasubramani.vivekanandan@intel.com>
References: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
 <20261214083146.2454582-8-balasubramani.vivekanandan@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:31:51 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe/guc_pc: Fixes trailer cites unrelated xe_pci.c commit
- [Low] drm/xe/guc_pc: unconditional xe_gt_info() log spam in
  pc_adjust_freq_bounds()
--

commit c9f286161be5fffab45e3b1282edbe0218d3cdbd
Author: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>

> drm/xe/guc_pc: Clamp the minimum frequency to RP0
>
> CRI and BMG platforms set the minimum frequency to BMG_MIN_FREQ. The
> fused RP0 can be lower than BMG_MIN_FREQ. In that case, pc_set_min_freq
> fails to set the frequency to BMG_MIN_FREQ leading to driver load
> failure.
> Clamp the minimum frequency to RP0.
>
> Fixes: 0305271b007d3 ("drm/xe/cri: Drop force_probe requirement")
> Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@int=
el.com>
> Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  0305271b007d ("drm/xe/cri:
Drop force_probe requirement") only removed .require_force_probe in
xe_pci.c (and uses a 13-character hash), so stable backport tooling would
miss kernels carrying the unclamped BMG_MIN_FREQ logic.

The unclamped BMG_MIN_FREQ floor in pc_adjust_freq_bounds() came from
bdde16c9ac5c ("drm/xe/bmg: Update Wa_14022085890") and d0672008cde3
("drm/xe: Set GT rp min frequency as 1.2GHz default for BMG/CRI").  Should
the Fixes tags reference those commits instead?

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 77defd820dde1..9637528a297ad 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -944,8 +944,14 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *p=
c)
>  	 * we aren't expecting high power output across board
>  	 *
>  	 */
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> -		min_freq =3D BMG_MIN_FREQ;
> +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
> +		min_freq =3D min(BMG_MIN_FREQ, pc->rp0_freq);
> +
> +		if (pc->rp0_freq < BMG_MIN_FREQ)
> +			xe_gt_info(pc_to_gt(pc),
> +				   "Minimum frequency is clamped by RP0 to %u MHz\n",
> +				   pc->rp0_freq);
> +	}

[Severity: Low]
Will this xe_gt_info() spam dmesg on every D3cold runtime PM resume?

When fused pc->rp0_freq is below BMG_MIN_FREQ, min_freq is already capped
at pc->rp0_freq, so this logs on every pc_adjust_freq_bounds() call via
xe_pm_runtime_resume() -> xe_gt_resume() -> do_gt_restart() ->
xe_uc_load_hw() -> xe_guc_pc_start() -> pc_init_freqs().

It also runs before pc_adjust_requested_freq(), logging even when min_freq
is unchanged or overridden by pc->user_requested_min.  Using xe_gt_dbg()
(matching xe_gt_resume() and the v2 changelog) or logging once per GT would
avoid the repeated info messages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214083146.2454=
582-5-balasubramani.vivekanandan@intel.com?part=3D3
