Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8E5606A339
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwGwYlBy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C94711129D6;
	Thu, 10 Dec 2026 11:05:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 380081129D6
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:05:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E800141876;
 Thu, 10 Dec 2026 11:05:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8DE31F0092B;
 Thu, 10 Dec 2026 11:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796900733;
 bh=tjrji5Sm4aUCoi9HBrpEQS+IR1+fUN9PCct3f2UumOs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lwGwYlBymIgmU+TbWKCWfFWOjgYqmD8J56eYctHWKqwmVWRW7nzZrIjgnCfBVSgIf
 ccOyIhqgNHTEj+lxSXunK9Ek7DL0i0+0HhY5qCt5X4ODNTHV1GMekzGVQnFigWzF+s
 1lpLHKF93qDCZewhmuShx97EaaaZ7Kynx2OxsIhXYLhWJ12g81DW6DN4s2os/oxEzX
 QnZ73S63J1MHFBO+ctnygXohrv1FknqKdPKWTKFVAXoQI3mtg9ENn0ZDDvoQ67AxtK
 129mIZAa3R81GEdof8H2KfYFt3TWukZ8TJpPv8m+O9I3B5WvOVJ4ze1XSvRcdFO0Mk
 Z4rvjPxFnowaA==
Message-ID: <sashiko-outbox-260873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210104933.2728172-5-soham.purkait@intel.com>
References: <20261210104933.2728172-4-soham.purkait@intel.com>
 <20261210104933.2728172-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:05:33 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/ras: eager xe_wedge_declare() in batch suppresses
  higher wedge method
- [Medium] drm/xe/ras: passing hardware tag DEVICE_MEMORY to
  xe_log_err()
--

commit 563bdb05db652eaccc7896c589c5825737d5d684
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

This commit updates handle_device_memory_errors() to log an error, declare
the device wedged with an unknown recovery method, and return
XE_RAS_RECOVERY_ACTION_DISCONNECT when handle_page_offline() returns
-ENOSPC.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 1f41481274f81..6c93b757a3c25 100644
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
> +			xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");

[Severity: Medium]
Should this use xe_log_err() with the hardware component tag DEVICE_MEMORY?

handle_device_memory_errors() already logs SIGID=3D202 (DEVICE_MEMORY) and a
hardware CPER record for this double-bit ECC fault right above.  Calling
xe_log_err(xe, DEVICE_MEMORY, ret, ...) emits a second SIGID=3D202 hardware
error line to dmesg for the same fault, and xe_cper_emit() drops CPER
generation because data is ERR_PTR(-ENOSPC) while is_sw_sigid() is false.

Commit 08c6051626d7 ("drm/xe/ras: Drop SIGID logging in page offline flow")
previously removed xe_log_err(xe, DEVICE_MEMORY, ...) from the page offline
flow for this reason.  Using xe_err() here, or a software component tag if a
software CPER record is intended, would avoid the duplicate SIGID and keep
the SIGID-to-CPER contract intact.

> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}

[Severity: Medium]
Can calling xe_wedge_declare() directly here advertise the wrong wedged
recovery method when xe_ras_process_errors() processes a batch of errors?

xe_ras_process_errors() iterates through all errors in a batch and escalates
final_action to the highest-priority recovery action, whereas
xe_wedge_declare() latches on the first call via
atomic_xchg(&xe->wedged.perm, 1) and ignores all subsequent calls.  If an
earlier double-bit ECC error in the same batch fails handle_page_offline()
with another error (such as -EIO), xe_wedge_declare(xe,
DRM_WEDGE_RECOVERY_BUS_RESET) latches first and this xe_wedge_declare(xe, 0)
is ignored, leaving userspace with a bus-reset uevent instead of unknown.
Likewise, an -ENOSPC error earlier in the batch suppresses a later
cold-reset or vendor-survivability wedge from handle_soc_internal_errors().

Tracking the highest-priority wedge method across the batch and calling
xe_wedge_declare() once after draining all errors in xe_ras_process_errors()
would keep the wedged recovery uevent consistent with final_action.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210104933.2728=
172-4-soham.purkait@intel.com?part=3D1
