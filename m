Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5DE606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GInLt7bE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7152B10E8F3;
	Sun,  6 Dec 2026 10:41:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2971810E8F3
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:41:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 08B866110C;
 Sun,  6 Dec 2026 10:41:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5C41F0093B;
 Sun,  6 Dec 2026 10:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796553680;
 bh=TWciIQeammIcoWErfaYYxwMvcB2Ux0McLp1KupT7hyM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GInLt7bEdoAjkDxwn/liL+IdKWWwgARkOdffMkRXziqBKNoCi2PQrMH55N0HSa2Xi
 wAGEvhT9pumARYyam61X0xiHfdeBTsMqh+pFKF5oFj/fAsb8/a1HyQPaMRgPLP8r7t
 H78U3oaXzcw8FYHbbxuTsyo+WIKDTGWIyurbzo4wOfzLgDc1kzaSbYJ8jIF/0rNRC3
 FBVr0NFtNjqTBJEpXtzeX3OHuGFVV3mZxzXS3n83lNwCRhJ7yVoJdnSywp87Y2e1kr
 rEawwpIpBHSf0hd1iL5jHYsuzsM3Rdt1LVnEvsZbGsjdo+nMBBZ98blKQTQwpPb3ec
 XR7RkHPHabMbg==
Message-ID: <sashiko-outbox-252365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 2/6] drm/xe/abi: Bump GuC Relay VF/PF ABI version to 1.1
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261206102648.274371-10-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-10-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:41:20 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/abi: missing Signed-off-by trailer in commit message
- [Medium] drm/xe: bumping GuC relay ABI to 1.1 advertises unsupported
  PF/VF actions
- [Low] drm/xe/abi: commit message lacks body explaining ABI 1.1 version
  bump
--

commit e1b79982d600c1a5d3d91862d6bcfdfcf6866121
Author: Lukasz Laguna <lukasz.laguna@intel.com>

> drm/xe/abi: Bump GuC Relay VF/PF ABI version to 1.1

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by the
Developer Certificate of Origin before it can be merged.

[Severity: Low]
Could the commit message explain why the VF/PF ABI version is being bumped
to 1.1, which actions belong to 1.1 (VF2PF_QUERY_BAD_PAGES,
PF2VF_OFFLINE_PAGE, VF2PF_PAGE_OFFLINE_DONE), and the compatibility
expectations?

> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu=
/drm/xe/abi/guc_relay_actions_abi.h
> index b7e9ea588d709..85be0ea3ceb66 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h

[ ... ]

> @@ -25,7 +25,7 @@
>  #define GUC_RELAY_VERSION_BASE_MINOR			0
> =20
>  #define GUC_RELAY_VERSION_LATEST_MAJOR			1
> -#define GUC_RELAY_VERSION_LATEST_MINOR			0
> +#define GUC_RELAY_VERSION_LATEST_MINOR			1

[Severity: Medium]
Does bumping GUC_RELAY_VERSION_LATEST_MINOR here cause both the VF and PF
drivers to negotiate ABI 1.1 before support for it is in place?

vf_handshake_with_pf() in xe_gt_sriov_vf.c requests
GUC_RELAY_VERSION_LATEST_MINOR directly, so the VF negotiates ABI 1.1
even though this series adds no VF-side ABI 1.1 handling and
relay_action_handler() in xe_guc_relay.c returns -EOPNOTSUPP on VFs.

When an ABI 1.1 PF sends PF2VF_OFFLINE_PAGE requests after seeing the
negotiated 1.1 version, the VF rejects them with -EOPNOTSUPP and fails to
retire bad LMEM pages.

On the PF side, xe_sriov_pf_service_init() advertises ABI 1.1 while
PF handlers still reject VF2PF_QUERY_BAD_PAGES and events with -EOPNOTSUPP
until commit "drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action" and
commit "drm/xe/pf: Notify VFs about new bad pages in their LMEM".

Bumping the PF advertised version should wait until PF ABI 1.1 handling is
complete, and the PF and VF versions should be decoupled so the VF does
not request ABI 1.1 before VF-side support is implemented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206102648.2743=
71-8-tejas.upadhyay@intel.com?part=3D2
