Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84240606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/5sIZEv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48C4810E18B;
	Wed,  9 Dec 2026 07:25:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6C3E10E18B
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:25:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5CF4A4023C;
 Wed,  9 Dec 2026 07:25:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E5FE1F0092B;
 Wed,  9 Dec 2026 07:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796801141;
 bh=2gYJLLM9jleTo6nNxX1nLLBgltG7nOiGVIOzznDV1Jg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=f/5sIZEvcFlz+14zqHS42VOeJWzBZGKq/NDelpEumiaoLB/SPvleh7JtGzDx5mtWz
 uJYq+BKzM67rMXl90xJt6G67xJDLzBATOdhQKXNgfCmCMS3mTx7sPnkpEkpbQy0I/G
 B70cXQf+kxtFeOp5044EDRPNHgTGiZtd/3co6DYR6QOP7/LXBZSRiMTrCYNyzM76Ox
 qBxTFT/mzdmpMuKFiiFx/XYR1GthTVpHg4gpSv/ILMFycwVIqk84pzc3SQ17RPVJdb
 vFsSTFv8b9VsGQpNTRCgUjYXwKO18+7D9F+xgE5ga6FLICw8W0VlOpdRVUGF/zSAIY
 b0+fZEtk4bBWw==
Message-ID: <sashiko-outbox-258243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] drm/xe/eu_stall: Disable TDL clk gating during
 EU stall sampling
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <1fc239c78f9427b6bcbf95cbb3a6852f8097e196.1796799920.git.harish.chegondi@intel.com>
References: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
 <1fc239c78f9427b6bcbf95cbb3a6852f8097e196.1796799920.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:25:40 +0000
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
- [High] drm/xe: missing runtime PM in xe_eu_stall_stream_close() MMIO
  path
- [Medium] drm/xe: TDL clock gating setting lost across suspend/reset in
  EU stall
- [Medium] drm/xe: MCR RMW runs after forcewake failure in
  toggle_tdl_clk_gating()
--

commit a0d126be46f0a4fbb728bc1500ef90b8ef3464a9
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eu_stall: Disable TDL clk gating during EU stall sampling

This commit defines TDLUNIT_CLKGATE_DIS in SUBSLICE_UNIT_LEVEL_CLKGATE2
and adds toggle_tdl_clk_gating() to disable TDL clock gating when an EU
stall stream is opened and re-enable it when the stream is closed.

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index c918fe3851c47..4ebfc0b270259 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c

[ ... ]

> @@ -686,6 +689,18 @@ static int xe_eu_stall_data_buf_alloc(struct xe_eu_s=
tall_data_stream *stream,
>  	return 0;
>  }
> =20
> +static void toggle_tdl_clk_gating(struct xe_gt *gt, bool enable)
> +{
> +	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_RENDER);
> +	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FW_RENDER))
> +		xe_gt_err(gt, "Failed to acquire render forcewake.\n");
> +
> +	if (enable)
> +		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKG=
ATE_DIS, 0);
> +	else
> +		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, 0, TDLUNIT_C=
LKGATE_DIS);
> +}
> +
>  static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *str=
eam)
>  {
>  	u32 write_ptr_reg, write_ptr, read_ptr_reg, reg_value;

[Severity: Medium]
Should toggle_tdl_clk_gating() return early when acquiring XE_FW_RENDER
forcewake fails?

Right now it logs an error and still calls xe_gt_mcr_multicast_rmw(),
which requires forcewake to be held.  Reading the non-masked register
without forcewake can return 0 or 0xFFFFFFFF, letting the multicast
write clobber unrelated clock-gating bits across all DSS instances.

Because toggle_tdl_clk_gating() returns void and runs after
anon_inode_getfd() in xe_eu_stall_stream_open_locked(), open-time
failures to disable TDL clock gating are also silently ignored.

[ ... ]

> @@ -928,6 +943,7 @@ static int xe_eu_stall_stream_close(struct inode *ino=
de, struct file *file)
>  	xe_eu_stall_disable_locked(stream);
>  	xe_eu_stall_data_buf_destroy(stream);
>  	xe_eu_stall_stream_free(stream);
> +	toggle_tdl_clk_gating(gt, ENABLE_TDL_CLK_GATING);
>  	mutex_unlock(&gt->eu_stall->stream_lock);
> =20
>  	drm_dev_put(&gt->tile->xe->drm);

[Severity: High]
Can toggle_tdl_clk_gating() run here without a runtime PM reference?

xe_eu_stall_stream_close() is a file release callback and enters without
runtime PM held.  When the stream was never enabled or was already
disabled, xe_eu_stall_disable_locked() returns immediately; even for an
active stream, it calls xe_pm_runtime_put() before returning.

Issuing XE_FW_RENDER forcewake and MCR MMIO on a suspended or suspending
device can spin with IRQs disabled for up to 50 ms in __domain_wait(),
trigger forcewake warnings in xe_pm_runtime_suspend(), and fail to
re-enable TDL clock gating.

Acquiring runtime PM here like xe_oa_release() does, or moving the RMW
into xe_eu_stall_stream_enable() and xe_eu_stall_disable_locked() where
runtime PM and XE_FW_RENDER are already held, would avoid this.

[ ... ]

> @@ -980,6 +996,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_=
device *dev,
>  		goto err_destroy;
>  	}
> =20
> +	toggle_tdl_clk_gating(gt, DISABLE_TDL_CLK_GATING);
>  	/* Take a reference on the driver that will be kept with stream_fd
>  	 * until its release.
>  	 */

[Severity: Medium]
Will TDLUNIT_CLKGATE_DIS be lost across a GT reset or suspend while the
stream fd stays open?

If a GT reset or D3cold suspend happens before enable, or during
disable/enable reset recovery on the same fd, do_gt_restart() only
restores gt->reg_sr and wipes TDLUNIT_CLKGATE_DIS.  Subsequent sampling
then runs with TDL clock gating enabled.

Disabling it at open also wastes power while the stream is idle and adds
extra XE_FW_RENDER forcewake cycles on open and close.

Applying and reverting TDLUNIT_CLKGATE_DIS in
xe_eu_stall_stream_enable() and xe_eu_stall_disable_locked() alongside
the other EU stall workarounds would keep it intact on every enable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4e8b63b35b64c226ca7=
057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com?part=3D2
