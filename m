Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33FB606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 01:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sly1/ses
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7683610E638;
	Fri, 18 Dec 2026 01:46:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11AA410E638
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 01:46:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3234E60145;
 Fri, 18 Dec 2026 01:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA301F000D9;
 Fri, 18 Dec 2026 01:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797558360;
 bh=wm9bF3AktXwCK73YvyvbfjOO0QkAI9FskiS9SOEoAv4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Sly1/sesiOT8ykD4QaKNqHJ/aNXfUT3bWuXSP4hLH4UcN9VYLoJzw1MEeJ+nHmqZz
 wQbtd+WwjmWPzH9DN0BGh9N4hNKbDW9Y4FxCulLs3qf0Nr6BQgvusf2KIIkpPleNSr
 cuzt0HOn7EufbcgzpohpYTRsKLlmEZgcOw4s9rr4ukxelDoxb2pC9l1+g6KHP5EL30
 9CRPL9ah9US8DJdbumStlCpPvMfl/CBcBLbMHcIlKx4W31t4WwSoz08ZzEPEO/wZGx
 Y8uWBYmcIbVGU/YJKk9IjABd1ugT03dKW+ZivpE1w2rISKRm+BCcguZakCwkZWaeyQ
 6mP47yByRjRFQ==
Message-ID: <sashiko-outbox-276527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe: Restore min_freq/max_freq to defaults on
 zero write
To: "Vinay Belgaumkar" <vinay.belgaumkar@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218012956.476314-2-vinay.belgaumkar@intel.com>
References: <20261218012956.476314-2-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:46:00 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: zero write pins stale boot-time RPe instead of
  unsetting min_freq
- [Medium] drm/xe: pc_get_override_param_locked() fallback overrides
  ignore_eff_freq to 0
- [Medium] drm/xe: user_requested_min/max cleared before GuC SLPC
  updates succeed
--

commit 4adb6f905e26410dacc65a350e74be95c461c8e3
Author: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

drm/xe: Restore min_freq/max_freq to defaults on zero write

This commit saves the post-init default GT minimum frequency, maximum
frequency, and efficient-frequency override flag in
pc_adjust_freq_bounds(), and restores them when userspace writes 0 to
min_freq or max_freq.

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 9558d7196a51a..0c4925ffcde26 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c

[ ... ]

> @@ -636,6 +659,22 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc *pc, u32=
 *freq)
>  	return xe_guc_pc_get_min_freq_locked(pc, freq);
>  }
> =20
> +static int pc_restore_default_min_freq_locked(struct xe_guc_pc *pc)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&pc->freq_lock);
> +
> +	pc->user_requested_min =3D 0;
> +	ret =3D pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
> +				  pc->default_ignore_eff_freq);
> +	if (!ret)
> +		return pc_action_set_param(pc, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_M=
HZ,
> +					   pc->default_min_freq);
> +
> +	return ret;
> +}

[ ... ]

> @@ -715,6 +757,11 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_g=
uc_pc *pc, u32 freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
> =20
> +	if (!freq) {
> +		pc->user_requested_max =3D 0;
> +		return pc_set_max_freq(pc, pc->default_max_freq);
> +	}
> +
>  	ret =3D pc_set_max_freq(pc, freq);

[Severity: Medium]
Should pc->user_requested_min and pc->user_requested_max only be cleared
after the GuC SLPC updates succeed?

If a zero write fails (for example -EAGAIN when GuC SLPC is not running),
GuC keeps the old frequency while the cached request is already zeroed,
so pc_adjust_requested_freq() will drop it on the next GT reset or
resume.

In pc_restore_default_min_freq_locked(), if the second
pc_action_set_param() fails after the first succeeds,
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY is also left changed without
rollback.

[ ... ]

> @@ -955,9 +1005,23 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *=
pc)
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
>  		ret =3D pc_set_min_freq(pc, BMG_MIN_FREQ);
> +		if (ret)
> +			goto out;
> +
> +		min_freq =3D BMG_MIN_FREQ;
> +	}
> =20
> +	pc->default_min_freq =3D min_freq;
> +	pc->default_max_freq =3D max_freq;

[Severity: Medium]
On platforms where pc_adjust_freq_bounds() does not override min_freq,
doesn't saving pc->default_min_freq pin a stale boot-time RPe snapshot
instead of restoring GuC SLPC's default?

After SLPC_EVENT_RESET, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ is
unset so GuC follows runtime PCODE RPe changes.  Writing 0 instead
installs a hard override via pc_action_set_param(), blocking downward RPe
updates and diverging from post-boot or post-reset state.

Using pc_action_unset_param() when no platform override was applied would
restore the firmware default.

> +	ret =3D pc_get_override_param_locked(pc, SLPC_PARAM_IGNORE_EFFICIENT_FR=
EQUENCY,
> +					   &pc->default_ignore_eff_freq);
> +	if (ret =3D=3D -ENOENT) {
> +		/* Unlikely scenario, ignore_eff_freq is an override param */
> +		pc->default_ignore_eff_freq =3D 0;
> +		ret =3D 0;
> +	}

[Severity: Medium]
Is -ENOENT really unlikely here, and should it fall back to overriding
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY to 0?

xe_guc_pc_start() zeroes slpc_shared_data and never writes
override_params.  When pc_adjust_freq_bounds() does not call
pc_set_min_freq(), -ENOENT is the normal case, causing a zero write to
set an explicit 0 override instead of calling pc_action_unset_param().

Also, if GuC firmware does not mirror H2G parameter-set overrides back
into slpc_shared_data.override_params on SLPC_EVENT_QUERY_TASK_STATE,
platforms where BMG_MIN_FREQ < rpe_freq will also hit -ENOENT and revert
ignore_eff_freq to 0 on a zero write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218012956.4763=
14-2-vinay.belgaumkar@intel.com?part=3D1
