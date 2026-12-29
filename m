Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4F3606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 07:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwIwecFA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5EB110F0A1;
	Tue, 29 Dec 2026 07:34:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A66E010F095;
 Tue, 29 Dec 2026 07:34:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29EF561421;
 Tue, 29 Dec 2026 07:34:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7701F000D9;
 Tue, 29 Dec 2026 07:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798529660;
 bh=PuhbEVFv2+8fte3XAqiSS0YoMoOrMoGXDKut+3sLLJE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mwIwecFAfbvyGXj48ur77x5+fuqku2zMdO4nagC+yE40CXBTD8CqZjb8QaXe8l9MQ
 mWuXOk91JGeek4by5sxOdpzKF1fn/HxL/8E+1L1TswET9sMM/5OO//Aoa77cHQquWX
 MoAEtJq9MGlutBhx67zGuMfneXK2y4okLQtNxBjr1yiwAjpU13MUtvqrTIXjoUyddc
 R6ayS93jYq5ZT00z8PsXirO+y9XG5yxslPjbovedQ0UOL3T+B0B/3M7oZJ/G90QT7X
 0N6wk/cixthkp+HiiN9bRJvMfuaZSc+CktJ4iz5qd9RvBoqoFH3MRqhSF/QH/TNzg3
 NFDT3TU2FvEIw==
Message-ID: <sashiko-outbox-291253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/tc: Disconnect the PHY synchronously only
 if the sink is gone
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261229072231.4265-1-suraj.kandpal@intel.com>
References: <20261223054718.1890970-1-suraj.kandpal@intel.com>
 <20261229072231.4265-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:34:20 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/tc: inaccurate sink recovery claim in
  intel_tc_port_put_link()
--

commit 8c1000be89cd0d9918c301356404dbf4e2a5884f
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/tc: Disconnect the PHY synchronously only if the sink is gone

This commit changes intel_tc_port_put_link() to flush the PHY disconnect
work synchronously only when the link refcount reaches zero and the
TypeC port needs a reset, leaving connected sinks to the delayed
disconnect path.

> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i9=
15/display/intel_tc.c
> index f878494bcb388..1b0377c33e73a 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c

[ ... ]

> @@ -1967,8 +1969,14 @@ void intel_tc_port_put_link(struct intel_digital_p=
ort *dig_port)
>  	 * that are active in DP-alt mode with their sink disconnected, until
>  	 * this port is disabled and its PHY gets disconnected. Make sure this
>  	 * happens in a timely manner by disconnecting the PHY synchronously.
> +	 *
> +	 * A port whose sink is still connected doesn't block anything, so
> +	 * leave its PHY to the delayed disconnect. A modeset enabling the port
> +	 * again right away then keeps the PHY connected, instead of resetting
> +	 * the TypeC mode, which some sinks take a long time to recover from.
>  	 */

[Severity: Low]
As reported by Imre Deak on v1 [1], is the claim that some sinks take a
long time to recover from resetting the TypeC mode still accurate?

The v2 commit message dropped that claim and the Fixes tag after the
observed AUX timeout turned out not to be caused by the quick PHY
reconnect.  Dropping the last clause here would keep the comment accurate
and avoid misleading future readers about why synchronous disconnect is
skipped.

[1] https://lore.kernel.org/r/ayuhiDJUbN_yplKC@ideak-desk.lan

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229072231.4265=
-1-suraj.kandpal@intel.com?part=3D1
