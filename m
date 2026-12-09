Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74604606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSoeJXAq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3807F10E8DB;
	Wed,  9 Dec 2026 07:35:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FBF710E8DB
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:35:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6986461F2C;
 Wed,  9 Dec 2026 07:35:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101181F0092B;
 Wed,  9 Dec 2026 07:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796801718;
 bh=hPkbJFkcakU+S2wa9RTNNrcRyR7xyaBxgKEGuGeCrG8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BSoeJXAqjeQYzGKwbR8PsZsfTGOTB5iC7SYMH03ZnuQxooGxnHM32/7Hx0awKoAkH
 2iwpp+YdJpkmxFJ8h7/hpnA3yKhi1LFnk8Tmdh5jrrpTfrrQWuDWE+9LHfplyF8GiR
 RGH0Au+8ZAaFAd+zVmplo8moaueNquBzGFPmbUBCppoF9nGgRORUTSmWKQnXPt3UON
 KsjM6CIxczStwRoZAedc98xEvBOBoWuauA3IbsGMbpDl1WnP3rcyzvuEDX06a66aTF
 +f/nTGYWpLROp22aj388Vzp2NbPFnSjHyYdURqXLZiq6OybetPgGbbqbQs8b5k0irG
 NohJbRhCbKG9Q==
Message-ID: <sashiko-outbox-258256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <59c1207793a02c23650008efa10375aab37695de.1796799920.git.harish.chegondi@intel.com>
References: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
 <59c1207793a02c23650008efa10375aab37695de.1796799920.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:35:17 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/eu_stall: missing RPM and forcewake check in
  toggle_tdl_clk_gating()
- [Medium] drm/xe/eu_stall: stream->bo freed on close without draining
  in-flight writes
- [Medium] drm/xe/eu_stall: TDLUNIT_CLKGATE_DIS lost across reset or
  suspend on open fd
--

commit 4355cf0cf44d1ea6d7c377af9f0ed890019c8aab
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Don't clear the buffer address when disabling EU stall

This commit updates xe_eu_stall_disable_locked() to use
xe_gt_mcr_multicast_rmw() so only XEHPC_EUSTALL_BASE_ENABLE_SAMPLING is
cleared when disabling EU stall sampling, preserving the buffer base
address in XEHPC_EUSTALL_BASE.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index 4ebfc0b270259..fa4fd9949acd1 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -886,7 +886,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_st=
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
Can in-flight EU stall writes still target stream->bo after
xe_eu_stall_stream_close() frees it?

xe_eu_stall_disable_locked() leaves stream->bo's GGTT base address in
XEHPC_EUSTALL_BASE so in-progress writes can complete, but finishes with
a posted write and does not drain those writes before returning.
xe_eu_stall_stream_close() then immediately calls
xe_eu_stall_data_buf_destroy() -> xe_bo_unpin_map_no_vm(stream->bo),
which synchronously DMA-unmaps and frees the backing pages via
xe_ttm_tt_unpopulate() and removes the GGTT mapping without TLB
invalidation (xe_eu_stall_data_buf_alloc() omits
XE_BO_FLAG_GGTT_INVALIDATE).

If hardware writes are still in flight across close(), they can trigger
IOMMU/GGTT write faults or DMA use-after-free into reused memory.
Should xe_eu_stall_disable_locked() wait for in-progress writes to drain
and allocate stream->bo with XE_BO_FLAG_GGTT_INVALIDATE?

[Severity: High]
In the earlier patch in this series, commit "drm/xe/eu_stall: Disable
TDL clk gating during EU stall sampling", can
xe_eu_stall_stream_close() call toggle_tdl_clk_gating() while the device
is runtime-suspended?

xe_eu_stall_stream_close() holds no runtime PM reference, and
xe_eu_stall_disable_locked() either returns early when the stream is
disabled or drops its reference via xe_pm_runtime_put().  Closing a
stream fd that was never enabled or was already disabled reaches
toggle_tdl_clk_gating() with the device suspended:

drivers/gpu/drm/xe/xe_eu_stall.c:toggle_tdl_clk_gating() {
	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_RENDER);
	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FW_RENDER))
		xe_gt_err(gt, "Failed to acquire render forcewake.\n");

	if (enable)
		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKGATE=
_DIS, 0);
	else
		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, 0, TDLUNIT_CLKG=
ATE_DIS);
}

This issues forcewake and MCR MMIO against a suspended device, causing
forcewake timeouts and warnings.  In addition, toggle_tdl_clk_gating()
does not return early when XE_FW_RENDER forcewake fails, so
xe_gt_mcr_multicast_rmw() reads invalid data and writes corrupted bits
back to SUBSLICE_UNIT_LEVEL_CLKGATE2.

[Severity: Medium]
Also in commit "drm/xe/eu_stall: Disable TDL clk gating during EU stall
sampling", can TDLUNIT_CLKGATE_DIS in SUBSLICE_UNIT_LEVEL_CLKGATE2 be
lost across a GT reset or D3cold suspend while the stream fd stays open?

toggle_tdl_clk_gating(gt, DISABLE_TDL_CLK_GATING) is only called in
xe_eu_stall_stream_open_locked(), and SUBSLICE_UNIT_LEVEL_CLKGATE2 is
not saved in gt->reg_sr.  If a GT reset or D3cold suspend/resume occurs
while the stream fd is open and disabled, xe_eu_stall_stream_enable()
later re-applies DISABLE_DOP_GATING but does not set
TDLUNIT_CLKGATE_DIS, leaving TDL clock gating enabled during sampling.

Moving the TDL clock gating toggle into xe_eu_stall_stream_enable() and
xe_eu_stall_disable_locked(), where runtime PM and XE_FW_RENDER
forcewake are already held, would address both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4e8b63b35b64c226ca7=
057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com?part=3D3
