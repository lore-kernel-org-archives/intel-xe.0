Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73217606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 16:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeRzvcn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 209DF88C11;
	Wed, 23 Dec 2026 16:31:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93CAF10FD39
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 16:31:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 462AA4138D;
 Wed, 23 Dec 2026 16:31:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17AA11F000D9;
 Wed, 23 Dec 2026 16:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798043501;
 bh=piInJwEgDrI5ABDZjDtQMmiSloHgKfX9X7heG7h1SQo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SeRzvcn8uXDKa3/jIfZ8kZFrVu5j978rjkhf86xFDBes39zrD/76Vg+8LYbmcwk2w
 6Po9NGGaqkBkHDKe4chLTUDFxeRky5P4Hyg8PiMahVTADz9TRwdI/Oh/jKg8AqqLXL
 cbJvaILMyBvwDt48E75dmBUm/cubKT311m3uVg4EOR7fWDNLRIQhyF3ZApmM+MhZRY
 zpzyXhKrA3HmLk+MJmN3JQCF6wUQkakcUJI2asNY1c2rkm7JNxW3XivdaPuaRqlcm+
 fhgF0Pylx49ilzVej+Y0tQRqXYHZjwQNGK2UG7WFGv2KmgSkdygGstBldJ4n49Gqnn
 CCV7T1RLSbc2A==
Message-ID: <sashiko-outbox-286409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/xe: Restore min_freq/max_freq to defaults on
 zero write
To: "Vinay Belgaumkar" <vinay.belgaumkar@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261223161748.1011450-2-vinay.belgaumkar@intel.com>
References: <20261223161748.1011450-2-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:31:40 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: user_requested_min/max cleared before GuC SLPC
  restore succeeds
- [Medium] drm/xe: stale default freq overrides not reset in
  pc_adjust_freq_bounds()
--

commit e432a17310906c479819372b2da6fc48b17c4397
Author: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

drm/xe: Restore min_freq/max_freq to defaults on zero write

This commit allows userspace to restore the GT min and max frequencies to
their post-load defaults by writing 0 to min_freq or max_freq in sysfs.  It
caches platform default overrides during pc_adjust_freq_bounds() and either
re-applies them or unsets the SLPC parameters on a zero write.

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 9637528a297ad..3c476ab69eeac 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c

[ ... ]

> @@ -636,6 +643,29 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc *pc, u32=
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
> +	if (pc->default_ignore_eff_freq_set)
> +		ret =3D pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
> +					  pc->default_ignore_eff_freq);
> +	else
> +		ret =3D pc_action_unset_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENC=
Y);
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

> @@ -715,6 +748,14 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_g=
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
> +
>  	ret =3D pc_set_max_freq(pc, freq);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Should pc->user_requested_min and pc->user_requested_max only be cleared
after the SLPC H2G calls succeed?

If a GuC H2G call fails (such as -EAGAIN from wait_for_pc_state()), GuC
keeps the previous user frequency while the cached user_requested_* value is
already zero.  A later GT reset or resume running pc_adjust_requested_freq()
will then silently drop the active user frequency limit.

Also, in pc_restore_default_min_freq_locked(), if updating
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY succeeds and updating
SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ fails, the first parameter is left
changed in GuC without rollback while the old min frequency stays active.

[ ... ]

> @@ -957,10 +998,18 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *=
pc)
>  		ret =3D pc_set_max_freq(pc, max_freq);
>  		if (ret)
>  			goto out;
> +
> +		pc->default_max_freq =3D max_freq;
>  	}
> =20
> -	if (min_freq !=3D pc_get_min_freq(pc))
> -		ret =3D pc_set_min_freq(pc, min_freq);
> +	if (min_freq !=3D pc_get_min_freq(pc)) {
> +		ret =3D pc_set_min_freq(pc, min_freq, &pc->default_ignore_eff_freq);
> +		if (ret)
> +			goto out;
> +
> +		pc->default_min_freq =3D min_freq;
> +		pc->default_ignore_eff_freq_set =3D true;
> +	}

[Severity: Medium]
Can pc->default_max_freq, pc->default_min_freq, pc->default_ignore_eff_freq,
and pc->default_ignore_eff_freq_set retain stale values across GT resets or
suspend/resume?

do_gt_restart() -> xe_uc_load_hw() -> xe_guc_pc_start() resets SLPC back to
fresh firmware defaults and re-runs pc_adjust_freq_bounds().  Because these
fields are only written inside the override branches, a later start where
min_freq or max_freq already matches GuC's default leaves old values behind.

For example, if RPe rises to at least BMG_MIN_FREQ before a reset, a later
zero write to min_freq will program the stale cached override instead of
unsetting the parameter back to GuC's current default.  Clearing these
fields at the start of pc_adjust_freq_bounds() would keep them in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223161748.1011=
450-2-vinay.belgaumkar@intel.com?part=3D1
