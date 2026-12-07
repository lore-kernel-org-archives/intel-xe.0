Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1AA606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 07:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahvG6pVQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F99C10E24A;
	Mon,  7 Dec 2026 07:55:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 709CF10E24A
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 07:55:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7E6EF61D73;
 Mon,  7 Dec 2026 07:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246011F00936;
 Mon,  7 Dec 2026 07:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796630145;
 bh=I43Hv0hgyLJe+aduEhyHzPZKZrf9rZj5lsvS+tZgm3c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ahvG6pVQqdsDCGdqv5KWghJVCi7q+BIre6Gw0q23Jl7TyO2nFFqh1CT03tBdynrtX
 N9ho1Exku6rigXt3mySBRARxfYTrzkB7H248pH2cQmsq6+J8dIsb8N0vgdgVaovNTc
 VVPepq9X6e3jjG2AIzoxTnkoKBxaAeRUPlf58TEyS4F7HmURkLo5sgCEkJ8+wc7PC7
 5onkA08VxgKnpx/cdNTgIUfxGbufExs+xbH0IqCYVMGOEw56tPX9aKftJm3IfWOXXd
 50YdpboeLIDJJIZdSD2hKYBY54/ZQBEKGLpt5Pm4RSUAxFRBdlVzGyC5LvQU04nALC
 ds9D9FyXGy4KA==
Message-ID: <sashiko-outbox-253519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] drm/xe: Drop unused wedge initialization helper
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207073956.2420635-2-mallesh.koujalagi@intel.com>
References: <20261207073956.2420635-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:55:44 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: removing active xe_device_wedged_init() breaks build
--

commit 585cf2c30da2e1b7e99ab047360690eaaaf79af1
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe: Drop unused wedge initialization helper

This commit removes xe_device_wedged_init() and updates the comment in
xe_device_probe() to reference xe_wedge_fini().

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index 7f655f824db54..8bcf1051f2670 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -690,16 +690,6 @@ static int xe_device_vram_alloc(struct xe_device *xe)
>  	return 0;
>  }
> =20
> -static void wedged_work(struct work_struct *work);
> -static void xe_device_wedged_fini(struct drm_device *drm, void *arg);
> -
> -static int xe_device_wedged_init(struct xe_device *xe)
> -{
> -	INIT_WORK(&xe->wedged.work, wedged_work);
> -
> -	return drmm_add_action_or_reset(&xe->drm, xe_device_wedged_fini, xe);
> -}
> -
>  /**
>   * xe_device_probe_early: Device early probe
>   * @xe: xe device instance
> @@ -1107,7 +1097,7 @@ int xe_device_probe(struct xe_device *xe)
>  	/*
>  	 * Process and log any errors detected by hardware. Possible results can
>  	 * include declaring the device as wedged, which must be done only after
> -	 * xe_device_wedged_fini() is registered.
> +	 * xe_wedge_fini() is registered.
>  	 */
>  	xe_ras_process_errors(xe);

[Severity: High]
Does removing xe_device_wedged_init() break the build?
xe_device_probe_early() still calls xe_device_wedged_init(xe), so deleting =
it
causes a compilation failure.

Both wedged_work() and xe_device_wedged_fini() are defined in xe_device.c, =
so
removing their only reference leaves them as unused static functions and dr=
ops
the only INIT_WORK() for xe->wedged.work while xe_device_declare_wedged()
still schedules it.

Neither xe_wedge_init() nor xe_wedge_fini() exists in this tree, so the
updated comment in xe_device_probe() also references a nonexistent symbol.
Does this patch depend on an unmerged prerequisite series?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207073956.2420=
635-2-mallesh.koujalagi@intel.com?part=3D1
