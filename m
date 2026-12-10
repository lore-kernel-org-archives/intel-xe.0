Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43088606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiFXh4Tl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6B5A10E2DA;
	Thu, 10 Dec 2026 09:52:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E61C810E2D4;
 Thu, 10 Dec 2026 09:52:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 71F85449DA;
 Thu, 10 Dec 2026 09:52:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D6861F0092B;
 Thu, 10 Dec 2026 09:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796896335;
 bh=eKJqxOvOvydp5K6C/jgTCL3RD0D7dvFNlbbFRr1ukWE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GiFXh4TlE8wFBL/jH5EPmkc/StI/JKSGUqJPctYnTz6REREdUqNit1suNoOiCcVRD
 20NOEQ7SHXoA9FTDi0OYKnqE+ZFCInNbLDtTYe4d5l3ny9HAEfvnkxBJEI8aeDXMmj
 1K0d3+nVmqeOzsGxw/3wg+9g/Ruou7S5KVeGKIuQrPj5GhOvEzJqHMkFGbVjufvrLK
 DSe1rvyNbt9tfHeksgA4e3vnW5xT3w4RZNo8vMIDy7/KLgIZSav8rnDtXdVlEHcv/E
 DPKNDmypZ0DzC/ZZugUIM+t0ivPiM1uufaZCjCvwnJjfz6Qc9R4zK+HqjkQE71hoDX
 MxcyAUi7hTA1w==
Message-ID: <sashiko-outbox-260728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 6/8] drm/i915/color: Mark plane color for update when
 the plane turns on
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210091340.1257377-7-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-7-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:52:14 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915: intel_plane_atomic_calc_changes() leaks
  color_mgmt_changed on joiner
--

commit 922d216a23ea183cc813f272c499ca4644b00c33
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/color: Mark plane color for update when the plane turns on

This commit sets new_plane_state->uapi.color_mgmt_changed in
intel_plane_atomic_calc_changes() when a plane transitions from invisible to
visible.

> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm=
/i915/display/intel_plane.c
> index 7ac0146fd0f6e..7f29e45f511a7 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -839,6 +839,9 @@ static int intel_plane_atomic_calc_changes(const stru=
ct intel_crtc_state *old_cr
>  	turn_off =3D was_visible && (!visible || mode_changed);
>  	turn_on =3D visible && (!was_visible || mode_changed);
> =20
> +	if (visible && !was_visible)
> +		new_plane_state->uapi.color_mgmt_changed =3D true;

[Severity: Low]
Does mutating new_plane_state->uapi.color_mgmt_changed in place leak the fl=
ag
to joiner secondary planes?

intel_plane_atomic_check() iterates planes in ascending drm_plane.index ord=
er,
calling plane_atomic_check() -> intel_plane_atomic_check_with_state() ->
intel_plane_atomic_calc_changes().  Inside plane_atomic_check(), a joiner
secondary plane copies new_primary_crtc_plane_state->uapi.color_mgmt_change=
d.

When a plane becomes visible on the joiner primary pipe, it sets
uapi.color_mgmt_changed to true before higher-indexed secondary planes run.
Secondary planes then copy the mutated flag even when userspace did not tou=
ch
color properties and the secondary plane is already visible.

On discrete GPUs, reorder_pipe() swaps PIPE_B and PIPE_C registration order,
making this behavior order-dependent.

Once consumed by commit "drm/i915/color: Skip plane color pipeline programm=
ing
when unchanged", the leaked flag expands the secondary pipe's commit DSB
buffer via need_plane_color_dsb_space and redundantly reprograms plane color
registers.

Tracking the driver-computed update flag separately from
uapi.color_mgmt_changed, or copying the uapi flag across joiner planes befo=
re
per-plane checks, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091340.1257=
377-1-chaitanya.kumar.borah@intel.com?part=3D6
