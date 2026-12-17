Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A906606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtFzoVMn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0E2911316F;
	Thu, 17 Dec 2026 15:15:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C290911317B;
 Thu, 17 Dec 2026 15:15:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6813A434FD;
 Thu, 17 Dec 2026 15:15:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBA01F000D9;
 Thu, 17 Dec 2026 15:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797520544;
 bh=oWoLu4m1P9QXxhJ6iW2HcvPI3eZ70eaniOcmAAmTwrY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mtFzoVMnJi6EofVh4qJDW1fOuPBImkjfS9R07/RpInL666XaHVBM2Nw1htvcfG5ms
 UivTciN+7glZuEyLW3ClUV7d2I9rzDoB1WbUfnZmCwwipFoo2V8SCrKkxUwFbPd9ti
 uAi8n5jeFN80LEvr9YYI8Czc5n9iw0Hnh9H27FfGZrhjFIIkUGwLT36kG1JFklcNfn
 LWHKHXy+0boapQzhfI6BP3AvyZr070ERceGymwzg37WJSCD1rbPlx3vVldscU+A0TH
 kxTKDvNQBk9SN0Z6CLJUcKVuxoIEoaSdxaDlpSYiQyats3qnTRC2TOv9dkmuECGjez
 /z5zpTV8+8dSg==
Message-ID: <sashiko-outbox-275535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] drm/i915/dp: Align DSC slice height with SU Y
 granularity
To: "Qianyou Wu" <qianywu@gmail.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217-i915-dp-dsc-slice-resend-1-1797493497@gmail.com>
References: <20261217-i915-dp-dsc-slice-resend-1-1797493497@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:15:43 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/dp: intel_dp_get_slice_height() misselects PR over
  PSR2 granularity
- [Medium] drm/i915/dp: unbounded slice_height overflows 16-bit
  scale_increment_interval
- [Low] drm/i915/dp: missing Fixes trailer for commit f1dc979b6088
- [Low] drm/i915/dp: commit message misstates 1080p/2160p slice height
  for gran 8
--

commit 529af666fde937f8f30f46a3021039b48c8682f5
Author: Qianyou Wu <qianywu@gmail.com>

> drm/i915/dp: Align DSC slice height with SU Y granularity
>
> Since commit b9a2b0944cf7 ("drm/i915/psr: Ensure panel granularity aligns
> with DSC slice height"), psr2_granularity_check() rejects PSR2 selective
> update under DSC whenever vdsc_cfg->slice_height % y_granularity !=3D 0.
> However, intel_dp_get_slice_height(), updated by commit f1dc979b6088
> ("drm/i915/dp: Increase slice_height for DP"), starts at 108 and steps
> by 2 without considering the sink's SU Y granularity.
>
> On panels such as 3120x2080 (for example, Xiaomi Book Pro 14 2026),
> this selects slice_height =3D 130 (130 % 4 =3D=3D 2, and 130 % 8 =3D=3D 2=
 with a
> Y granularity of 8), causing psr2_granularity_check() to fail and
> forcing fallback to PSR1 whenever DSC is active (such as in HDR mode).
>
> When the sink supports PSR2 or Panel Replay selective update and vactive
> is divisible by su_y_granularity, first search from roundup(108, step)
> in steps of lcm(2, su_y_granularity) for a divisor below vactive, before
> falling back to the existing search. On 3120x2080 this selects 160
> (13 slices, >=3D 108, divisible by both 4 and 8), while standard modes
> such as 1080p, 1440p, and 2160p remain unchanged (108, 120, and 108).

[Severity: Low]
Is the claim that 1080p and 2160p remain at 108 accurate when
su_y_granularity is 8?

For vactive =3D 1080 or 2160 with su_y_granularity =3D 8, roundup(108, 8)
starts at 112 and the loop returns 120 instead of 108.  Those modes only
stay at 108 when selective update is unsupported or su_y_granularity
divides 108 (such as 1, 2, or 4).

> Cc: Jouni H=C3=B6gander <jouni.hogander@intel.com>
> Cc: Jani Nikula <jani.nikula@linux.intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> Signed-off-by: Qianyou Wu <qianywu@gmail.com>

[Severity: Low]
This fixes a regression introduced by commit f1dc979b6088 ("drm/i915/dp:
Increase slice_height for DP"), which replaced the 4/8-line slice height
selection with a search from 108 in steps of 2.  Should this include:

  Fixes: f1dc979b6088 ("drm/i915/dp: Increase slice_height for DP")

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 0c7c57d9f3abf..ee37d2d0444d0 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1980,8 +1980,13 @@ static int intel_dp_sink_dsc_version_minor(const u=
8 dsc_dpcd[DP_DSC_RECEIVER_CAP
>  		DP_DSC_MINOR_SHIFT;
>  }
> =20
> -static int intel_dp_get_slice_height(int vactive)
> +static int intel_dp_get_slice_height(const struct intel_connector *conne=
ctor,
> +				     int vactive)
>  {
> +	int su_y_granularity =3D connector->dp.panel_replay_caps.su_support ?
> +		connector->dp.panel_replay_caps.su_y_granularity :
> +		(connector->dp.psr_caps.su_support ?
> +		 connector->dp.psr_caps.su_y_granularity : 0);

[Severity: Medium]
Can this pick the wrong Y granularity on panels that advertise both Panel
Replay SU and PSR2 SU with different granularities?

On ADL-P and MTL eDP panels, intel_psr_init() never enables Panel Replay,
so crtc_state->has_panel_replay is false (as on newer platforms when
Panel Replay DSC is unsupported).  psr2_granularity_check() then checks
psr_caps.su_y_granularity instead and can still reject PSR2 SU.

[ ... ]

> @@ -1989,7 +1994,21 @@ static int intel_dp_get_slice_height(int vactive)
>  	 * lines is an optimal slice height, but any size can be used as long as
>  	 * vertical active integer multiple and maximum vertical slice count
>  	 * requirements are met.
> +	 *
> +	 * When the sink supports PSR2 or Panel Replay selective update, prefer
> +	 * a slice height divisible by the sink's SU Y granularity so that
> +	 * psr2_granularity_check() does not reject selective update under DSC.
>  	 */
> +	if (su_y_granularity > 1 && vactive % su_y_granularity =3D=3D 0) {
> +		int step =3D (su_y_granularity & 1) ?
> +			su_y_granularity * 2 : su_y_granularity;
> +
> +		for (slice_height =3D roundup(108, step); slice_height < vactive;
> +		     slice_height +=3D step)
> +			if (vactive % slice_height =3D=3D 0)
> +				return slice_height;
> +	}

[Severity: Medium]
Could searching up to vactive - 1 without an upper bound on slice_height
overflow the 16-bit vdsc_cfg->scale_increment_interval?

For a valid 3840x4112 mode (vactive =3D 16 * 257) at 8 bpc / 8 bpp with
su_y_granularity =3D 8, this skips 514 and 1028 and picks slice_height =3D
2056.  In drm_dsc_compute_rc_parameters(), that shrinks nfl_bpg_offset
and slice_bpg_offset until scale_increment_interval reaches 66767.

Because scale_increment_interval is a u16, it silently truncates to 1231,
and intel_dsc_pps_configure() programs the corrupted value into
DSC_PPS5_SCALE_INC_INT without failing modeset.

This loop also runs on pre-ADL-P platforms where intel_psr2_config_valid()
disallows DSC with PSR2, so inflating slice_height there brings no SU
benefit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-i915-dp-ds=
c-slice-resend-1-1797493497@gmail.com?part=3D1
