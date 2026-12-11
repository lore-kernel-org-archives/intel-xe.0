Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9632606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 09:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dC94N1mj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E4E010E147;
	Fri, 11 Dec 2026 09:11:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61E5E10E926
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 09:11:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 89A66609E0;
 Fri, 11 Dec 2026 09:11:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D30D1F00A04;
 Fri, 11 Dec 2026 09:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796980286;
 bh=uP4WfoMWI/Kfvfz2mpzEuOXKkb3w+MLlLiAygxKVdzA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dC94N1mj/3veAZAKOXKfsx/AM1vQwmR9So9DmGCNXd4e8dcsXd+XeeEYTkZKkUh4l
 UP6wR3hYsKEwEg7umqAWsPYhhT4HtjjvqW7fMnVULj7p75FAT0RzpMgQFkR/0qUzQF
 K9q7Q24MVIz97ZE5206ktJQLeC6SRnSsZIQAtpDshQW/Dt8Ni9AkwLwp/NfHG789qa
 yNrWVst1UkaxJTYwxZanBBZ9NbyJj3mZpScvl6KESJu7JduigzaWd3daczQvbv3RjT
 azpCcZkegXarlFnw3iFYjd0DqjgmJyir35v94PkbyLrv2Gh42ZclK0Tl8ESjDS6HHq
 6pF9Fcbew/7SA==
Message-ID: <sashiko-outbox-262965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211085131.2869788-5-soham.purkait@intel.com>
References: <20261211085131.2869788-4-soham.purkait@intel.com>
 <20261211085131.2869788-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:11:25 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/ras: eager xe_wedge_declare() suppresses higher wedge
  method in batch
--

commit d57cc00819d8856578642f9802d913d568e1e0ef
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

When handle_page_offline() returns -ENOSPC for a double-bit ECC error,
this commit logs that the page offline list is full, declares the device
wedged with method 0, and returns XE_RAS_RECOVERY_ACTION_DISCONNECT.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 1f41481274f81..372bbc3ec08f2 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct xe_devi=
ce *xe, struct xe_ras_error_
>  			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>  			    "Double-bit ECC error detected at sw address 0x%llx\n",
>  			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list f=
ull.
> +		 */
> +		if (ret =3D=3D -ENOSPC) {
> +			xe_log_err(xe, SYSCTRL, ret, "page offline list is full\n");
> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>  		/*
>  		 * Wedge the device with a bus reset for errors that require SBR to re=
cover.
>  		 * TODO: Trigger SBR using pci_reset_bus

[Severity: Medium]
Can calling xe_wedge_declare() inside handle_device_memory_errors() report
the wrong recovery method when a batch contains multiple errors?

xe_ras_process_errors() processes all errors in a batch and escalates
final_action, but xe_wedge_declare() is a one-shot latch using
atomic_xchg(&xe->wedged.perm, 1) so only the first call sets
xe->wedged.method.

If an earlier double-bit ECC error fails with -EIO and latches
DRM_WEDGE_RECOVERY_BUS_RESET, a later -ENOSPC error is ignored by
xe_wedge_declare(xe, 0).  Userspace then gets a bus-reset uevent instead
of unknown, prompting automated reset when manual intervention is needed.

Conversely, an -ENOSPC error before a PUNIT or CSC error in the same batch
suppresses their cold-reset or vendor recovery methods.  Tracking the
highest-priority wedge method in xe_ras_process_errors() and calling
xe_wedge_declare() once at the end would keep it aligned with final_action.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085131.2869=
788-4-soham.purkait@intel.com?part=3D1
