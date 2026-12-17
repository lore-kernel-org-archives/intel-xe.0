Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B17606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 02:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyMzqeY3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49E3710E48D;
	Thu, 17 Dec 2026 02:22:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4904D10E48D
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 02:22:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF01B44301;
 Thu, 17 Dec 2026 02:22:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8761F00936;
 Thu, 17 Dec 2026 02:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797474172;
 bh=kJvCfdKvwz6qt/37J1z3GYT4TF8zXDhsoFl4GNyPNK0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hyMzqeY3gLml6ZFLPG5m9O4RqCzzpRCHod11LCZ1QwvkKb4ZfhwVEDHqzjqNtMVhQ
 mppmHulc+N4dWSjiZzrIXjUToEpP54z4kC4K402g5YuijVq9N10s4QVfqFS/bJB4j/
 O4lZz2CUIoTQrNtVDeLseoAo8/ME1eG8njL5Mt19F3ogi1bd0jNe5uFHWOlRnndU6c
 wQaZ9RQ1Eo3Ryc6S//MuCK6XdJ2nCMOVM6sDtosdyCJoGlLsHGD7ttvmYAG6NQMITj
 580cuRLnRV+sdTGcyJjf0EPLfFBZaMF7Ut3XLX1CL4aaV8cK1jQ1UbTJNLo8yqffLI
 WByVPNU4MOU6Q==
Message-ID: <sashiko-outbox-274360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe: Restore min_freq/max_freq to defaults on zero
 write
To: "Vinay Belgaumkar" <vinay.belgaumkar@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217020640.215468-2-vinay.belgaumkar@intel.com>
References: <20261217020640.215468-2-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 02:22:49 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: user_requested_min/max cleared before GuC SLPC update
  succeeds
- [Medium] drm/xe: pc_set_min_freq() sets IGNORE_EFFICIENT_FREQUENCY
  before unset
- [Medium] drm/xe: pc_adjust_freq_bounds() caches dynamic RPe as
  default_min_freq
--

commit 9e7f9f43f493456462b323ce92ed90c945c49070
Author: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

drm/xe: Restore min_freq/max_freq to defaults on zero write

This commit caches the post-adjustment default minimum and maximum GT
frequencies in xe_guc_pc and restores them, along with the platform
default efficient frequency setting, when 0 is written to min_freq or
max_freq.

> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_p=
c.c
> index 9558d7196a51a..36e3763a17a83 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -646,6 +646,16 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_g=
uc_pc *pc, u32 freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
> =20
> +	if (!freq) {
> +		pc->user_requested_min =3D 0;
> +
> +		ret =3D pc_set_min_freq(pc, pc->default_min_freq);
> +		if (ret)
> +			return ret;
> +
> +		return pc_action_unset_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY=
);
> +	}
> +
>  	ret =3D pc_set_min_freq(pc, freq);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Does calling pc_set_min_freq() before unsetting
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY transiently disable efficient
frequency and risk leaving it forced on?

pc_set_min_freq() unconditionally sets
SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY to (freq < xe_guc_pc_get_rpe_freq(pc))
before updating SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ.  Whenever
default_min_freq is below the current RPe, a zero write sets
IGNORE_EFFICIENT_FREQUENCY to 1 immediately before unsetting it, and if
pc_action_unset_param() fails, GuC SLPC is left with the minimum frequency
updated and efficient frequency disabled.

Updating SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ directly (or unsetting
it when no platform override was applied) would avoid the contradictory
set/unset sequence.

[ ... ]

> @@ -715,6 +725,12 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_g=
uc_pc *pc, u32 freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
> =20
> +	if (!freq) {
> +		pc->user_requested_max =3D 0;
> +
> +		return pc_set_max_freq(pc, pc->default_max_freq);
> +	}
> +
>  	ret =3D pc_set_max_freq(pc, freq);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Should pc->user_requested_max (and pc->user_requested_min in
xe_guc_pc_set_min_freq_locked()) only be cleared after the GuC SLPC
update succeeds?

Clearing the cached request before pc_set_max_freq(), pc_set_min_freq(),
or pc_action_unset_param() returns means a failed zero write (for example
-EAGAIN from wait_for_pc_state()) leaves GuC SLPC at the previous limit
while the driver thinks no user limit is active.  On the next GT reset or
resume, pc_adjust_requested_freq() will then silently drop the user's
frequency limit.

[ ... ]

> @@ -955,8 +974,16 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *p=
c)
>  	 * we aren't expecting high power output across board
>  	 *
>  	 */
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
>  		ret =3D pc_set_min_freq(pc, BMG_MIN_FREQ);
> +		if (ret)
> +			goto out;
> +
> +		min_freq =3D BMG_MIN_FREQ;
> +	}
> +
> +	pc->default_min_freq =3D min_freq;
> +	pc->default_max_freq =3D max_freq;
> =20
>  out:
>  	return ret;

[Severity: Medium]
On platforms where pc_adjust_freq_bounds() does not override min_freq,
does saving pc_get_min_freq() into pc->default_min_freq pin the minimum
frequency to a stale boot-time RPe on a zero write?

After pc_action_reset(), SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ is
unset and GuC SLPC initializes task_state_data.freq to dynamic PCODE RPe.
Writing 0 to min_freq later calls pc_set_min_freq() with that cached
value, installing a host override that prevents GuC SLPC from following
downward PCODE RPe changes instead of unsetting
SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ.

In addition, if boot-time PCODE RPe is below fused pc->rpn_freq,
pc_set_min_freq() rejects pc->default_min_freq with -EINVAL when
restoring defaults.  Tracking whether a platform override was applied
would let the zero-write path unset the parameter when none was set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217020640.2154=
68-2-vinay.belgaumkar@intel.com?part=3D1
