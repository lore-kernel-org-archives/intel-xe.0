Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE087606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkGh32c9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1E6910E050;
	Wed, 16 Dec 2026 13:43:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B260710E050
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:43:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 617FC44164;
 Wed, 16 Dec 2026 13:43:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327EA1F01562;
 Wed, 16 Dec 2026 13:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428588;
 bh=HA98xuDLgUvAqQ0pReI+FT1KMnNczC5MF4yfECpEPaE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MkGh32c9Pf1yuZ+1Y94y6qNlYkt308O1HV73986Ojs6kR4VWc2Mt227UBVzhKNuJl
 LrkQOG9jDy8LQRz7/mmABJrzppE4k2aDSVgGtXtwJPrruHGZN8biWLJsyYDUVntOYE
 mv0hYudnA9BGVnXZtM6zjOaHYrmNC0JuLaca6IJ7lGY9D4GzwsC6tRzQjxs0FhZTo6
 QkZyEOlXdG9Gpv5RZFhJ0RKbJ/ZdK0637bQhOckSkhgNJWbbFpKzHTvIWTV5y28Wxy
 vuSdUL3xnGs658dDkrga6/UcRzzQgwQUZU0Bkj4RatO725Vn7ifg4z5qA5gMIZYNz6
 W63cvm9W+skEQ==
Message-ID: <sashiko-outbox-273085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 04/15] drm/xe/pf: Helper to get the VF debug log support
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-21-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-21-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:43:07 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/pf: xe_gt_sriov_pf_debug_log_supported() misses
  GRAPHICS_VER >=3D 35
--

commit c5cc2856fe264fe0070788d1c74e069733cf36d4
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/pf: Helper to get the VF debug log support

This commit adds xe_gt_sriov_pf_debug_log_supported() to gate VF debug
logging on GuC firmware version 70.85.0 or newer.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h b/drivers/gpu/dr=
m/xe/xe_gt_sriov_pf_helpers.h
> index 6af219d93c3b5..5e181c8475ee6 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h

[ ... ]

> @@ -32,4 +33,9 @@ static inline struct mutex *xe_gt_sriov_pf_master_mutex=
(struct xe_gt *gt)
>  	return xe_sriov_pf_master_mutex(gt_to_xe(gt));
>  }
> =20
> +static inline bool xe_gt_sriov_pf_debug_log_supported(struct xe_gt *gt)
> +{
> +	return GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 85, 0);
> +}

[Severity: Medium]
Should xe_gt_sriov_pf_debug_log_supported() also require
GRAPHICS_VER(gt_to_xe(gt)) >=3D 35?

Pre-Xe3p platforms also load GuC 70.x firmware, so this returns true on
GRAPHICS_VER < 35 platforms with GuC 70.85.0 or newer.  However, commit
"drm/xe/pf: Allow VF access to GuC timestamp registers" only added
GUC_PMTIMESTAMP_LO and GUC_PMTIMESTAMP_HI to ver_35_runtime_regs.

On GRAPHICS_VER < 35, xe_guc_log_snapshot_capture() reads GUC_PMTIMESTAMP_LO
via xe_gt_sriov_vf_read32(), which fails the lookup, leaves snapshot->stamp
as 0, and triggers xe_gt_WARN() on CONFIG_DRM_XE_DEBUG builds.

If VF debug logging is intended for earlier platforms as well, the timestamp
registers would need to be added to their runtime register tables instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D4
