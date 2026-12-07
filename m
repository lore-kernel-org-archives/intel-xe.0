Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B2F606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw+EAJj7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A5B810E17E;
	Mon,  7 Dec 2026 09:37:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B66510EAA6
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:37:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2BE0E419D4;
 Mon,  7 Dec 2026 09:37:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C4F1F00A12;
 Mon,  7 Dec 2026 09:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796636227;
 bh=obkvpQZCrN1ZCx0AW0Qe3x9iKvYCt0gLdGuHNx9a4qY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hw+EAJj7D3Cuxn3wgKk0zkJIhvx6kXqo8oSnjFgk9DhHcW3sbmhWSDMjYVevTJ0WW
 bKISftDENivtuHl1lcOUan5yRlQ62b9IKcpiRFvFryY3dHcpE26CMksG+FuwhhiES5
 aOAIn4j3XR/NbPplPia2+HUq3r7l3w3d2nHv9odcpPne/heo9XhsulC0IOY0VCoIIg
 8/QMz3ep6xOmQyDHm6F2XlpReWeTGpW85eUB9w9FI4yPLjCfGNhz0ae48KYvZlF09W
 KPhEZIY+NWgULnHHNPPItsMvdd+Flv0PEKYI2SiRJQI1wrpmBVzeJAfEfphT76Dzhz
 goB1z2iUhstBA==
Message-ID: <sashiko-outbox-253704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207091620.2425242-10-mallesh.koujalagi@intel.com>
References: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
 <20261207091620.2425242-10-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:37:06 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/ras: xe_ras_process_errors() prematurely drops DRM-RAS
  error events
- [Medium] drm/xe/ras: removing xe_info() leaves default RAS components
  unlogged
- [Low] drm/xe: TOCTOU race on offlined_pages in xe_ras_process_errors()
--

commit 6dfc73f0ae84bb795edab09088149a8fba3701a8
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/ras: Skip reports for repeated DB-ECC errors

This commit suppresses dmesg logs, CPER records, and DRM-RAS events for
repeated double-bit ECC errors on VRAM pages that are already
hard-offlined, while continuing to report failures.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 9c3768af9317b..292b470c1ecfa 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -899,11 +918,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(st=
ruct xe_device *xe)
>  			if (!ras_counter_is_valid(xe, &arr->counter))
>  				continue;
> =20
> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> -				sev_to_str(severity));

[Severity: Medium]
Does removing this xe_info() drop the only kernel log for
XE_RAS_COMP_PCIE and XE_RAS_COMP_RESERVED errors?

ras_counter_is_valid() accepts both components, and the default branch
of the switch below returns XE_RAS_RECOVERY_ACTION_RESET without
logging anything else, so a reset can be requested with no dmesg record
of which component or severity caused it.  The commit message also does
not mention removing this log across all components.

> -
>  			/* Send event once per component */
> -			if (!(sent & BIT(component))) {
> +			if (!(sent & BIT(component)) && !is_page_hard_offline(xe, arr)) {
>  				sent |=3D BIT(component);
>  				ras_send_error_event(xe, severity, component);
>  			}

[Severity: Medium]
As reported by Rodrigo Vivi on v1 [1], can skipping ras_send_error_event()
here drop DRM-RAS events on failures that wedge the device?

If send_page_offline_cmd() fails in handle_page_offline(), *quiet is
cleared and handle_device_memory_errors() logs the CPER record and calls
xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET), while userspace
never receives the DRM-RAS event.

is_page_hard_offline() also only checks state->offlined_pages, which
process_offline_pages() populates even when enable_vram_page_offline is
false or probe-time soft-offlining fails, so events can be dropped while
logs and CPER are still emitted.

Sending the event based on the quiet outcome from handle_page_offline(),
before xe_wedge_declare() causes drm_ras_counter_get() to return
-ECANCELED, would keep reporting consistent.

[Severity: Low]
Can concurrent xe_ras_process_errors() calls race on
state->offlined_pages between is_page_hard_offline() and
handle_page_offline()?

For non-internal non-fatal PCIe AER errors, xe_pci_error_detected() does
not disable hw_error_work, so xe_pci_error_mmio_enabled() and
hw_error_work() can run xe_ras_process_errors() concurrently:

CPU0 (hw_error_work)              CPU1 (xe_pci_error_mmio_enabled)
xe_ras_process_errors()           xe_ras_process_errors()
  is_page_hard_offline() -> false
  ras_send_error_event()
                                    handle_page_offline()
                                      send_page_offline_cmd()
                                        xa_store(&offlined_pages, ...)
  handle_page_offline()
    page_is_hard_offlined() -> true
    *quiet =3D true  <-- suppresses xe_log_comp() after event was sent

This splits DRM-RAS event delivery from log and CPER reporting, or sends
duplicate XE_RAS_PAGE_ACTION_OFFLINE commands if both pass
page_is_hard_offlined() before xa_store().  Serializing
xe_ras_process_errors() with a mutex would close the race.

[1] https://lore.kernel.org/r/axBhw3UHcIu4IdFb@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091620.2425=
242-6-mallesh.koujalagi@intel.com?part=3D4
