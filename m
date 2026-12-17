Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C76606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/PYjZHi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F000E112F1E;
	Thu, 17 Dec 2026 10:50:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9BC1112F1E;
 Thu, 17 Dec 2026 10:50:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D6DD40488;
 Thu, 17 Dec 2026 10:50:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C941F00936;
 Thu, 17 Dec 2026 10:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797504639;
 bh=weV8JG47PUFsga33cCM629MfG91YJG6WHtzdf+9gGl0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=K/PYjZHixdAeKSsQVS4V3Q5lDc4h7nth3KwrQhVw14U5q4QubU7NKBhchUWJHrYlv
 q4ffv2AP54zFEUUVXPsjDAESsCoxyZw3y48JGudtgug3ucsbMyoNa/qlwAKiD3jNXJ
 c++bJGlpijtRfiCoYIlegwoVIWFj4egm2tMhNlEXDhJm+Tohl/2sII9hyBJ9qLXrsN
 WNYKayZExGtEfHt++eSGhU65dXGOYZpVv3w5s/J8HjAoAc4YMhMjNCXJDv0psJAhtz
 /zKMXuFxRUst/317ME7nMh4U60NALH4FttpWLIaeK8uhaxqMGLY0PHMcef/7FO2p2Q
 M7gcaErid5LEg==
Message-ID: <sashiko-outbox-275077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/i915/dp_aux: Don't wait the whole software
 timeout for a missing AUX interrupt
To: "Eriksen Xie" <xiaolu.xie@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217103820.1390968-1-xiaolu.xie@intel.com>
References: <20261217103820.1390968-1-xiaolu.xie@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:50:38 +0000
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
- [High] drm/i915: __intel_dp_aux_wait_done() obeys task timer_slack_ns
- [Medium] drm/i915: 200 us wait loop in __intel_dp_aux_wait_done()
  defeats IRQ waits
- [Medium] drm/i915: __intel_dp_aux_wait_done() skips final status read
  after deadline
--

commit 06cea28a992e2e022a38012cea24d005e171a3d0
Author: Eriksen Xie <xiaolu.xie@intel.com>

drm/i915/dp_aux: Don't wait the whole software timeout for a missing AUX in=
terrupt

This commit replaces the single wait_event_timeout() call in
__intel_dp_aux_wait_done() with a loop of 200 us wait_event_hrtimeout()
slices so that a missing AUX completion interrupt is detected without waiti=
ng
for the full software timeout.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux.c b/drivers/gpu/dr=
m/i915/display/intel_dp_aux.c
> index 71bcb26240ffa..a2034aec8f310 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_aux.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_aux.c
> @@ -62,10 +62,26 @@ __intel_dp_aux_wait_done(struct intel_dp *intel_dp, u=
nsigned int timeout_ms,
>  	intel_reg_t ch_ctl =3D intel_dp->aux_ch_ctl_reg(intel_dp);
> =20
>  	if (intel_parent_irq_enabled(display)) {
> +		ktime_t end =3D ktime_add_ms(ktime_get(), timeout_ms);
> +
[ ... ]
>  #define C (((*status =3D intel_de_read(display, ch_ctl)) & DP_AUX_CH_CTL=
_SEND_BUSY) =3D=3D 0)
> -		return wait_event_timeout(display->gmbus.wait_queue, C,
> -					  msecs_to_jiffies_timeout(timeout_ms));
> +		do {
> +			if (wait_event_hrtimeout(display->gmbus.wait_queue, C,
> +						 us_to_ktime(200)) =3D=3D 0)
> +				return true;

[Severity: High]
Can wait_event_hrtimeout() turn a missed AUX interrupt into an unbounded
TASK_UNINTERRUPTIBLE sleep when the caller has a large timer_slack_ns?

Unlike wait_event_timeout(), __wait_event_hrtimeout() arms its hrtimer with
current->timer_slack_ns.  An unprivileged user can raise timer_slack_ns via
prctl(PR_SET_TIMERSLACK) and trigger an AUX transfer in task context by
reading /sys/class/backlight/*/actual_brightness on an eDP AUX backlight.

When an AUX interrupt is missed or stalls, a single slice can sleep
unkillably while holding intel_dp->aux.hw_mutex, display->pps.mutex,
intel_digital_port_lock, mode_config.connection_mutex, and pm_qos =3D 0,
wedging modesetting and suspend/resume and triggering hung-task warnings.

Also, the final iteration passes a fixed us_to_ktime(200) instead of clampi=
ng
the slice to the remaining time before end.

> +		} while (ktime_before(ktime_get(), end));

[Severity: Medium]
Does slicing every IRQ-enabled wait into fixed 200 us intervals defeat
interrupt-driven AUX waits on healthy hardware?

Every platform's hardware AUX timeout is longer than 200 us (400 us on
G4x-HSW, 600 us on BDW, 1.6 ms on SKL-GLK, and 4 ms on ICL+), and
intel_dp_aux_wait_done() waits up to 100 ms across its initial and recovery
calls during LTTPR stalls.

Each timed-out wait_event_hrtimeout() slice evaluates C four times via
intel_de_read() and takes display->gmbus.wait_queue.lock three times while
holding pm_qos =3D 0, without hoisting intel_dmc_wl_get()/put() as
intel_de_wait_ms() does or backing off.

On ICL+ a normal 4 ms hardware timeout now causes 20 wakeups and 80 MMIO
reads per retry, and a 100 ms LTTPR recovery stall produces up to 500
hrtimer wakeups and 2,000 unhoisted reads (with DMC wakelock work churn on
Xe2/Xe3_LPD+ DP A/B and dummy-write amplification on LNL).

>  #undef C
> +		return false;

[Severity: Medium]
Should this re-check C after the deadline before returning false?

If the task is preempted between the last intel_de_read() inside
wait_event_hrtimeout() and ktime_get(), the hardware can finish and clear
DP_AUX_CH_CTL_SEND_BUSY while ktime_get() passes end.

On the second call in intel_dp_aux_wait_done(), returning false with a stale
SEND_BUSY status logs a false 100 ms error, leaves W1C status bits uncleare=
d,
and causes intel_dp_aux_xfer() to set intel_dp->dp_aux.left_busy =3D true a=
nd
fail a completed transfer with -EBUSY.

Returning C before #undef C would guarantee a post-deadline status read,
matching intel_de_wait_for_register().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217103820.1390=
968-1-xiaolu.xie@intel.com?part=3D1
