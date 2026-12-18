Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B81E606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 05:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c09sDtVa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C90D10F1E5;
	Fri, 18 Dec 2026 05:41:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7984410F1E5
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 05:41:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 413664351A;
 Fri, 18 Dec 2026 05:41:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1280D1F000D9;
 Fri, 18 Dec 2026 05:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797572496;
 bh=Y+/z/IQdrEgJSVB3nsBa/jq0OFTjel4mTazhsV531Qc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=c09sDtVa1BnjqmBAB6XA6mtBwIBUZjldojoTskZJiAOKZFk13NacdHwgQ+A+GM9Q1
 DV6HuH13dFka3hlEirrED08KaTaFQra8L6ZRagAMWifCoifxNkH4iPZBzsb6jokHYy
 tRCZYPvajGAe3BwU5EekXgUQjnIRlJz/1OELNMhaRgySmwE9xRYXHSvokYSfHRDU5L
 1DaiyVfv8dQNQCjOW1B3zao9SrGdBBllHE/bJsMiD2gqDao6YbD0bYHtwbEsIUb70V
 yZxQ7R1IBRRwR+9Hw1wJj9znMkqJGjjTdvoqRCY7+At3rLCsxSouvzZmGw/bRgY5tl
 QbhEM+nQH/lOQ==
Message-ID: <sashiko-outbox-276775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/xe: Restore min_freq/max_freq to defaults on
 zero write
To: "Vinay Belgaumkar" <vinay.belgaumkar@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218052701.556524-2-vinay.belgaumkar@intel.com>
References: <20261218052701.556524-2-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:41:35 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: user_requested_min/max cleared before GuC SLPC
  restore succeeds
- [Medium] drm/xe: pc_restore_default_min_freq_locked() overrides
  ignore_eff_freq to 0
--

commit e58184cbdc68526ebc21b8c55385949e68fe167b
Author: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

drm/xe: Restore min_freq/max_freq to defaults on zero write

This commit saves the post-init default min/max frequencies and the
ignore_eff_freq override in xe_guc_pc, and restores them when userspace
writes 0 to min_freq or max_freq.

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 9558d7196a51a..29b5b2b135595 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c

[ ... ]

> @@ -636,6 +659,26 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc *pc, u32=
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
> +	if (!ret) {
> +		if (pc->default_min_freq)
> +			return pc_action_set_param(pc, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_=
MHZ,
> +						   pc->default_min_freq);
> +		else
> +			return pc_action_unset_param(pc, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FRE=
Q_MHZ);
> +	}
> +
> +	return ret;
> +}

[ ... ]

> @@ -715,6 +761,14 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_g=
uc_pc *pc, u32 freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
> =20
> +	if (!freq) {
> +		pc->user_requested_max =3D 0;
> +		if (pc->default_max_freq)
> +			return pc_set_max_freq(pc, pc->default_max_freq);
> +		else
> +			return pc_action_unset_param(pc, SLPC_PARAM_GLOBAL_MAX_GT_UNSLICE_FRE=
Q_MHZ);
> +	}

[Severity: Medium]
Should pc->user_requested_min and pc->user_requested_max only be cleared
after the SLPC H2G calls succeed?

If an H2G call fails (for example -EAGAIN from wait_for_pc_state()), the
sysfs write returns an error and GuC keeps the prior frequency limit, but
pc_adjust_requested_freq() on the next GT reset or resume will silently
drop the user's request.

In pc_restore_default_min_freq_locked(), if restoring
SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ fails after setting
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY, the latter is also left changed in
GuC while the old min frequency remains active.

[ ... ]

> @@ -955,9 +1010,22 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *=
pc)
>  	 * we aren't expecting high power output across board
>  	 *
>  	 */
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> +	if (pc_needs_min_freq_change(pc) && pc_get_min_freq(pc) < BMG_MIN_FREQ)=
 {
>  		ret =3D pc_set_min_freq(pc, BMG_MIN_FREQ);
> +		if (ret)
> +			goto out;
> +
> +		min_freq =3D BMG_MIN_FREQ;
> +	}
> =20
> +	pc->default_min_freq =3D min_freq;
> +	pc->default_max_freq =3D max_freq;
> +	ret =3D pc_get_override_param_locked(pc, SLPC_PARAM_IGNORE_EFFICIENT_FR=
EQUENCY,
> +					   &pc->default_ignore_eff_freq);
> +	if (ret =3D=3D -ENOENT) {
> +		pc->default_ignore_eff_freq =3D 0;
> +		ret =3D 0;
> +	}
>  out:
>  	return ret;
>  }

[Severity: Medium]
Does collapsing -ENOENT into pc->default_ignore_eff_freq =3D 0 cause a zero
write to min_freq to pin an explicit 0 override instead of restoring GuC's
default?

When pc_adjust_freq_bounds() does not adjust min_freq,
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY starts unset so GuC uses its native
default.  Because pc_restore_default_min_freq_locked() always calls
pc_action_set_param(), writing 0 pins an explicit 0 override instead.

Also, if GuC does not mirror H2G SLPC_EVENT_PARAMETER_SET calls into
slpc_shared_data.override_params on SLPC_EVENT_QUERY_TASK_STATE, platforms
where pc_set_min_freq(pc, BMG_MIN_FREQ) sets the override to 1 will still
get -ENOENT here and lose it on a zero write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218052701.5565=
24-2-vinay.belgaumkar@intel.com?part=3D1
