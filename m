Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA67606A320
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 03:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofzedyNe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C87B210E32F;
	Wed,  9 Dec 2026 03:15:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6502E10E53A
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 03:15:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D43DB61217;
 Wed,  9 Dec 2026 03:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782901F0092B;
 Wed,  9 Dec 2026 03:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796786126;
 bh=ADXxA6I/nuqsFNQXvSCifZy/o6q/8s8JWDjZXTQUoVs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ofzedyNelLhzI1jNz5BPjHcK/owKWa0sZYwBoQjq75Xs+Cw9g6EjzIsyvwXa1rzzN
 hqblq41GNsUeYVMA/nlPE6s5qhd39EoRgTUngkmZaNCeJ9KINVeqrltH4Fcun6fWra
 SCn2POnvoXC/blvBe0eSnNGoSiqpTFP+IfqSclq8bUeRJG02SpzGEnn70QUp32S0g1
 gX/o02YMs5r0maskQ24ULBghqv46Zjk/9/lIoTegfqP5cDlnlif6Hg9Uj/e+tuVSee
 OHxT+ernpisvwz+kUeBk0HPa51Y4zDvpaggLs4fjQ43SfWCZuS8+ello25ic/w3w1M
 y4moSZxOe3X2A==
Message-ID: <sashiko-outbox-257966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] drm/xe: Disallow freq changes while mert cap is
 active
To: "Vinay Belgaumkar" <vinay.belgaumkar@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209024923.3219499-3-vinay.belgaumkar@intel.com>
References: <20261209024923.3219499-3-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:15:26 +0000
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
- [Medium] drm/xe: xe_guc_pc_restore_stashed_freq() leaves cap flag
  stuck on error
- [Medium] drm/xe: moving xe_gt_sanitize_freq() delays uncapping across
  proxy wait
- [Medium] drm/xe: xe_guc_pc_start() leaves mert_freq_cap_active set on
  error
--

commit 35e7437611632ec9a3235763550798c44adb6cc4
Author: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

drm/xe: Disallow freq changes while mert cap is active

This commit adds a mert_freq_cap_active flag to defer sysfs min/max frequen=
cy
changes while Wa_22019338487 is active, and moves xe_gt_sanitize_freq() into
gsc_work() so the cap is also lifted when GSC load fails.

> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd8..c818a4e7863ef 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c
> @@ -290,9 +290,6 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
> =20
>  	xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
> =20
> -	/* GSC load is done, restore expected GT frequencies */
> -	xe_gt_sanitize_freq(gt);
> -
>  	xe_gt_dbg(gt, "GSC FW async load completed\n");
> =20
>  	/* HuC auth failure is not fatal */
> @@ -376,6 +373,9 @@ static void gsc_work(struct work_struct *work)
>  			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
>  		else
>  			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_RUNNING);
> +
> +		/* Undo the mert cap now that GSC load was attempted */
> +		xe_gt_sanitize_freq(gt);
>  	}
> =20
>  	if (actions & GSC_ACTION_SW_PROXY)

[Severity: Medium]
Does moving xe_gt_sanitize_freq() out of gsc_upload_and_init() keep the med=
ia
GT frequency cap active across HuC authentication and GSC proxy startup?

xe_gsc_proxy_start() calls xe_gsc_proxy_request_handler(), which polls for =
up
to GSC_PROXY_INIT_TIMEOUT_MS (20 seconds) waiting for the mei_gsc_proxy
component to bind before running the proxy handshake.  During that window,
the media GT stays capped at 800 MHz and sysfs min_freq/max_freq updates
remain deferred, even though xe_gt_sanitize_freq() already treats
XE_UC_FIRMWARE_TRANSFERRED as sufficient to remove the cap.

Keeping xe_gt_sanitize_freq() after XE_UC_FIRMWARE_TRANSFERRED while also
calling it in gsc_work() (now idempotent via mert_freq_cap_active) would
handle failed GSC loads without delaying uncapping on the normal path.

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 9558d7196a51a..5efd5aa786c21 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c

[ ... ]

> @@ -1094,11 +1125,14 @@ static int pc_set_mert_freq_cap(struct xe_guc_pc =
*pc)
>  	if (!ret)
>  		ret =3D pc_set_max_freq(pc, min(pc->rp0_freq, pc_max_freq_cap(pc)));
> =20
> +	if (!ret)
> +		pc->mert_freq_cap_active =3D true;
> +
>  	return ret;
>  }

[Severity: Medium]
Can pc->mert_freq_cap_active remain stuck true if xe_guc_pc_start() or
xe_uc_load_hw() fails after pc_set_mert_freq_cap() succeeds?

In xe_guc_pc_start(), xe_guc_pc_set_power_profile() runs after
pc_set_mert_freq_cap() and returns on error without calling xe_guc_pc_stop(=
);
the same happens if xe_guc_rc_enable() fails in xe_uc_load_hw().  When
do_gt_restart() aborts on that error during resume or GT reset, neither
xe_gsc_load_start() nor xe_gt_sanitize_freq() runs, and xe_wedge_declare()
does not call xe_guc_pc_stop().

With both pc->freq_ready and pc->mert_freq_cap_active left true, subsequent
sysfs min_freq/max_freq reads return stale cached values and writes silently
return 0 while deferring to a restore that will never run, rather than
returning -EAGAIN or an error.

Calling xe_guc_pc_stop() on the error paths after pc_init_freqs() in
xe_guc_pc_start() and after xe_guc_pc_start() in xe_uc_load_hw() would clear
both flags.

[ ... ]

> @@ -1112,11 +1146,27 @@ int xe_guc_pc_restore_stashed_freq(struct xe_guc_=
pc *pc)
>  		return 0;
> =20
>  	mutex_lock(&pc->freq_lock);
> -	ret =3D pc_set_max_freq(pc, pc->stashed_max_freq);
> +
> +	/* Restore not needed any more */
> +	if (!pc->freq_ready || !pc->mert_freq_cap_active)
> +		goto done;
> +
> +	/* Apply any user min/max request made while the cap was active, else t=
he stash. */
> +	ret =3D pc_set_max_freq(pc, pc->user_requested_max ?: pc->stashed_max_f=
req);
> +	if (ret) {
> +		xe_gt_err_once(pc_to_gt(pc), "Failed to restore stashed max freq %u:%d=
",
> +			       pc->user_requested_max ?: pc->stashed_max_freq, ret);
> +	} else {
> +		ret =3D pc_set_min_freq(pc, pc->user_requested_min ?: pc->stashed_min_=
freq);
> +		if (ret)
> +			xe_gt_err_once(pc_to_gt(pc), "Failed to restore stashed min freq %u:%=
d",
> +				       pc->user_requested_min ?: pc->stashed_min_freq, ret);
> +	}
> +
>  	if (!ret)
> -		ret =3D pc_set_min_freq(pc, pc->stashed_min_freq);
> +		pc->mert_freq_cap_active =3D false;
> +done:
>  	mutex_unlock(&pc->freq_lock);
> -
>  	return ret;
>  }

[Severity: Medium]
Does gating pc->mert_freq_cap_active =3D false on !ret leave the cap flag s=
tuck
true permanently when restoring either frequency fails?

All callers of xe_gt_sanitize_freq() (xe_device_probe(), do_gt_restart(), a=
nd
gsc_work()) are one-shot and discard the return value.  If pc_set_max_freq()
or pc_set_min_freq() fails transiently (for example, -EAGAIN from
wait_for_pc_state()), mert_freq_cap_active stays true until a GT reset or
D3Cold/S3 cycle; meanwhile sysfs min_freq/max_freq writes silently return 0
without programming GuC and reads return cached values, preventing recovery
via sysfs.

Putting pc_set_min_freq() inside the else branch also skips restoring the
minimum frequency whenever pc_set_max_freq() fails.

Restoring min and max independently and clearing pc->mert_freq_cap_active
unconditionally, matching xe_guc_pc_remove_flush_freq_limit(), would avoid
wedging sysfs frequency control.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209024923.3219=
499-3-vinay.belgaumkar@intel.com?part=3D1
