Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B673606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4efk0H/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE29B10F250;
	Mon,  7 Dec 2026 11:06:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C43F410F23C
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:06:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E88B660CFB;
 Mon,  7 Dec 2026 11:06:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9304A1F0093B;
 Mon,  7 Dec 2026 11:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796641599;
 bh=pRZwPrT6ZksXYOm43V9xH7RbR5TxOkWOH1gUaU3tdiY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Q4efk0H/pFfhOkl64WILWOqmmV4ujt4OFEjeV5sKQv4RrVQt5kSE7ql+8zaQox2Xb
 bCDCaL4/rwNKUXbg6JGKamArxWD2UrT2UoZ52ukNzVn7FJL67FxNRGFTZtRB8auNYh
 P4VYBlpurTMIrcMajs0MFel6gshP+XYOYo7w88qHcJ405vfzQXP3okIKU/IDofiElh
 WvkrhyGgv//6HKkjsNsfTWWU/GInBtRDezOP7DaHXRR5sn982NuTbS7hieO9vTWTmw
 z2ECAxN+nxKq7cdD0wn01Qre4xlSpX3ZHKxx9PhSJYJMj0wpzgR960g0Qy6+Ixitvm
 FXIcQqvj5StQg==
Message-ID: <sashiko-outbox-253851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 03/12] drm/xe/pf: Add new provisioning mode
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207104626.649886-4-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
 <20261207104626.649886-4-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:06:39 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/pf: stale auto-mode kernel-doc on
  xe_sriov_pf_reprovision_default()
--

commit 019f5287f9e31bd27e9d80169bd9cf2dbeb08e24
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Add new provisioning mode

This commit adds the profile SR-IOV provisioning mode and updates the
unprovisioning and default reprovisioning paths to run in both auto and
profile modes.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm=
/xe/xe_sriov_pf_provision.c
> index 0ad1b51142f6b..1d03b2c89694c 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c

[ ... ]

> @@ -148,7 +157,7 @@ int xe_sriov_pf_reprovision_default(struct xe_device =
*xe)
> =20
>  	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> =20
> -	if (!pf_auto_provisioning_mode(xe))
> +	if (pf_custom_provisioning_mode(xe))
>  		return 0;
> =20
>  	return pf_reprovision_default(xe);

[Severity: Low]
Should the kernel-doc summary for xe_sriov_pf_reprovision_default() also be
updated?  It still says "Reprovision default PF in auto-mode.", while the
function now runs in both auto and profile modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104626.6498=
86-1-piotr.piorkowski@intel.com?part=3D3
