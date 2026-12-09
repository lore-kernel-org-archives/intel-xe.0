Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DA6606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 03:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6WL35fy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D51010E037;
	Wed,  9 Dec 2026 03:03:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A97AC10E037
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 03:02:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6230544948;
 Wed,  9 Dec 2026 03:02:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318CC1F0092B;
 Wed,  9 Dec 2026 03:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796785374;
 bh=HtCScbN/rQCPoiCvEAbc7zSG1hXi4jWSIqqx2gYU/E8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=g6WL35fyliB0NMxZmBob+iJ4WTua1iv1IvOZtdR1cBaJawF1VOTrYSOZyNQ09u2Gz
 kGJW/Av5yszfC/tFqg4x3qqox/CFq3ajonVSFYTECNyUQlIyG3U2QmwRtjwWLDMrBu
 NsBQ7eHPXOFDthMMuWF5Gi80492gw56+TRutkKQDbE35z82D4Gx8txbb+IhgtMxYnA
 m8vJdtFsMt1f29IU7mPOcMaRshx9KWyWod3ffJNP+nJyaYKyY7tZlypk4mGtWD/nZN
 c9TAZ+eqn2UfPQQyzRRAPtttOvO6boadkxSgYb7Lw6bAwSEA7LSzBweBFM7iRREpqk
 YptPaj4+aR7oQ==
Message-ID: <sashiko-outbox-257947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] drm/xe: Add sysfs to disable RPe
To: "Vinay Belgaumkar" <vinay.belgaumkar@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209024923.3219499-4-vinay.belgaumkar@intel.com>
References: <20261209024923.3219499-3-vinay.belgaumkar@intel.com>
 <20261209024923.3219499-4-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:02:53 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/xe: xe_guc_pc_set_ignore_eff_freq() fails to re-enable RPe
- [High] drm/xe: xe_guc_pc_restore_stashed_freq() leaves RPe disabled on
  boot
- [Medium] drm/xe: pc_init_freqs() drops min_freq < RPe override on
  reset and resume
- [Medium] drm/xe: xe_guc_pc_set_min_freq_locked() mutates RPe before
  range check
- [Medium] drm/xe: xe_guc_pc_get_min_freq_locked() reports RPe over low
  user min
- [Low] drm/xe: ignore_eff_freq_show() reads pc->ignore_eff_freq
  unlocked directly
--

commit 35b069176a92657d5c206fe4b3fac582d90cfb37
Author: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

drm/xe: Add sysfs to disable RPe

This commit adds an ignore_eff_freq sysfs attribute under freq0 to toggle
GuC SLPC efficient frequency (RPe) usage while keeping the existing
min_freq < RPe override behavior.  It also disables RPe before stashing
min_freq in pc_set_mert_freq_cap() and restores the override state on
reset, resume, and MERT cap removal.

> diff --git a/drivers/gpu/drm/xe/xe_gt_freq.c b/drivers/gpu/drm/xe/xe_gt_f=
req.c
> index a40dd074106f3..fab47868c905b 100644
> --- a/drivers/gpu/drm/xe/xe_gt_freq.c
> +++ b/drivers/gpu/drm/xe/xe_gt_freq.c

[ ... ]

> @@ -242,6 +244,40 @@ static ssize_t power_profile_store(struct kobject *k=
obj,
>  }
>  static struct kobj_attribute attr_power_profile =3D __ATTR_RW(power_prof=
ile);
> =20
> +static ssize_t ignore_eff_freq_show(struct kobject *kobj,
> +				    struct kobj_attribute *attr,
> +				    char *buff)
> +{
> +	struct device *dev =3D kobj_to_dev(kobj);
> +	struct xe_guc_pc *pc =3D dev_to_pc(dev);
> +
> +	return sysfs_emit(buff, "%u\n", pc->ignore_eff_freq);
> +}

[Severity: Low]
Can ignore_eff_freq_show() race with xe_guc_pc_set_ignore_eff_freq() on
pc->ignore_eff_freq?  Every access in xe_guc_pc.c holds pc->freq_lock,
while this plain unlocked load has no lock or READ_ONCE()/WRITE_ONCE()
pairing, creating a data race.

This also reaches directly into struct xe_guc_pc from xe_gt_freq.c, unlike
every other sysfs callback here.  Adding a xe_guc_pc_get_ignore_eff_freq()
helper that takes pc->freq_lock (or pairs READ_ONCE/WRITE_ONCE) would
address both.

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 5efd5aa786c21..066dbea74a7d7 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c

[ ... ]

> @@ -615,7 +623,10 @@ static int xe_guc_pc_get_min_freq_locked(struct xe_g=
uc_pc *pc, u32 *freq)
> =20
>  	/* In the middle of a temporary freq cap, return stashed or min freq */
>  	if (pc->mert_freq_cap_active) {
> -		*freq =3D pc->user_requested_min ?: pc->stashed_min_freq;
> +		u32 min =3D pc->user_requested_min ?: pc->stashed_min_freq;
> +
> +		/* Return what GuC would report based on ignore_eff_freq */
> +		*freq =3D !pc->ignore_eff_freq ? max(min, xe_guc_pc_get_rpe_freq(pc)) =
: min;
>  		return 0;
>  	}

[Severity: Medium]
Does this report RPe instead of pc->user_requested_min while
mert_freq_cap_active is set?

When pc->ignore_eff_freq is false and userspace sets min_freq below RPe,
the auto-ignore policy disables RPe so GuC operates at user_requested_min
once the cap lifts.  Clamping to max(min, RPe) should only happen when
!pc->ignore_eff_freq && !pc->user_requested_min.

> @@ -660,8 +671,19 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_g=
uc_pc *pc, u32 freq)
>  		if (!pc_freq_in_range(pc, freq))
>  			return -EINVAL;
>  	} else {
> -		int ret =3D pc_set_min_freq(pc, freq);
> +		int ret;
> +
> +		/*
> +		 * GuC elevates min_freq to RPe whenever ignore_eff_freq is
> +		 * disabled, so auto-ignore when freq is below RPe. This keeps
> +		 * min_freq requests below RPe working on top of the knob.
> +		 */
> +		ret =3D pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq ||
> +					     freq < xe_guc_pc_get_rpe_freq(pc));
> +		if (ret)
> +			return ret;
> =20
> +		ret =3D pc_set_min_freq(pc, freq);
>  		if (ret)
>  			return ret;
>  	}

[Severity: Medium]
Will an out-of-range min_freq write mutate GuC's
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY state before returning -EINVAL?

pc_set_ignore_eff_freq() runs before pc_set_min_freq() checks
pc_freq_in_range(pc, freq), so writing 0 when ignore_eff_freq is false
drops GuC's active min_freq from RPe to RPn even though the write fails.

A CT send failure in pc_set_min_freq() similarly leaves the parameter
change unrolled back.  Checking pc_freq_in_range() before the
mert_freq_cap_active branch prevents rejected writes from touching GuC.

[ ... ]

> @@ -1151,16 +1196,29 @@ int xe_guc_pc_restore_stashed_freq(struct xe_guc_=
pc *pc)
>  	if (!pc->freq_ready || !pc->mert_freq_cap_active)
>  		goto done;
> =20
> +	min_freq =3D pc->user_requested_min ?: pc->stashed_min_freq;
> +
> +	/*
> +	 * Restore ignore_eff_freq before min, same as xe_guc_pc_set_min_freq(),
> +	 * so GuC doesn't elevate the restored min back up to RPe in between.
> +	 */
> +	ret =3D pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq ||
> +				     min_freq < xe_guc_pc_get_rpe_freq(pc));
> +	if (ret) {
> +		xe_gt_err_once(pc_to_gt(pc), "Failed to restore ignore_eff_freq overri=
de:%d", ret);
> +		goto done;
> +	}

[Severity: High]
Does xe_guc_pc_restore_stashed_freq() leave RPe disabled by default after
boot, GT reset, and resume on Wa_22019338487 GTs?

pc_set_mert_freq_cap() now disables RPe before stashing stashed_min_freq,
so stashed_min_freq holds RPn (< RPe) when user_requested_min is 0.  Here
min_freq falls back to stashed_min_freq, so min_freq < RPe sends
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY =3D 1 while ignore_eff_freq stays 0.

Only an explicit user request below RPe (pc->user_requested_min &&
pc->user_requested_min < xe_guc_pc_get_rpe_freq(pc)) should override
pc->ignore_eff_freq here.

[ ... ]

> @@ -1200,6 +1258,11 @@ static int pc_init_freqs(struct xe_guc_pc *pc)
> =20
>  	pc_init_pcode_freq(pc);
> =20
> +	/* Restore ignore_eff_freq */
> +	ret =3D pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq);
> +	if (ret)
> +		goto out;
> +

[Severity: Medium]
Does pc_init_freqs() drop a user's min_freq < RPe override across GT reset
or D3Cold/system resume?

pc_set_min_freq() no longer sets SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY, so
after pc_adjust_requested_freq() restores pc->user_requested_min, this
call sends pc->ignore_eff_freq (false) and GuC raises min_freq back to RPe
on GTs without Wa_22019338487.

Passing pc->ignore_eff_freq || (pc->user_requested_min &&
pc->user_requested_min < xe_guc_pc_get_rpe_freq(pc)) would preserve the
override.

[ ... ]

> @@ -1222,6 +1285,48 @@ static int pc_action_set_strategy(struct xe_guc_pc=
 *pc, u32 val)
>  	return ret;
>  }
> =20
> +/**
> + * xe_guc_pc_set_ignore_eff_freq - Toggle use of efficient freq
> + * @pc: The GuC PC
> + * @val: 0 or 1
> + *
> + * Returns: 0 on success,
> + *          error code on failure
> + */
> +int xe_guc_pc_set_ignore_eff_freq(struct xe_guc_pc *pc, u32 val)
> +{
> +	int ret =3D 0;
> +
> +	guard(mutex)(&pc->freq_lock);
> +
> +	/* Might be in the middle of a gt reset */
> +	if (!pc->freq_ready)
> +		return -EAGAIN;
> +
> +	if (!pc->mert_freq_cap_active) {
> +		u32 min_freq;
> +
> +		ret =3D pc_action_query_task_state(pc);
> +		if (ret)
> +			return ret;
> +
> +		min_freq =3D pc_get_min_freq(pc);
> +
> +		/*
> +		 * GuC elevates min_freq to RPe when ignore_eff_freq is
> +		 * set to 0. Skip doing that if current min_freq is already below
> +		 * RPe. It will get restored when min_freq is restored back
> +		 * to something above RPe.
> +		 */
> +		ret =3D pc_set_ignore_eff_freq(pc, val || min_freq < xe_guc_pc_get_rpe=
_freq(pc));
> +	}
> +
> +	if (!ret)
> +		pc->ignore_eff_freq =3D val;
> +
> +	return ret;
> +}

[Severity: High]
Can toggling ignore_eff_freq from 1 back to 0 ever re-enable RPe when no
user min_freq >=3D RPe is set?

Writing 1 causes GuC to lower its active min_freq to RPn.  When 0 is later
written, pc_get_min_freq(pc) reads RPn (< RPe), so val || min_freq < RPe
sends 1 back to GuC while pc->ignore_eff_freq is cleared to false, leaving
GuC stuck at RPn while sysfs reports 0.

Checking pc->user_requested_min && pc->user_requested_min <
xe_guc_pc_get_rpe_freq(pc) instead of querying GuC's live min_freq would
keep the 0 -> 1 -> 0 toggle working and avoid the blocking
pc_action_query_task_state() call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209024923.3219=
499-3-vinay.belgaumkar@intel.com?part=3D2
