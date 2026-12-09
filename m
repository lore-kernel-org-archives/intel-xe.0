Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E700606A336
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3WbDXQs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2843B10E4EA;
	Wed,  9 Dec 2026 10:19:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00BD910E4EA
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:19:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C51ED44EDF;
 Wed,  9 Dec 2026 10:19:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95AE71F00A07;
 Wed,  9 Dec 2026 10:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796811554;
 bh=Fp3DffvBjYSdoFNLyY4IiLfd4DmZhYhQdkAv+C4Ffa4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=M3WbDXQsjvqYMMuKv+Kfq7dDAvXG7SoutnRfjx7q1Shs0spP4r8Kzq9/5wRoDcTPK
 CLDyNwUldSaoiqlj7Am7/m7BQVVvtb0AL4AK1xMmqbdg8Y+K0Qz0yaDOhAjLw4CI8q
 MURRQaJsrZTv33yb2dNy42c6PN8omjCKZh3cMuY6tfePVgWN69xRytsnRhUSKec111
 lZZUxs8hPzI/TIDVMAhXC1GFzQVg4jgnvQf01j615hBJjigVSV1lhQaZK6WU7Xw1mB
 pqlJx6Hq27pFfoCieqgMKkpvkUae0QE/vlo/gNzjdtv7lO5ZDkOWzv6BB0wQMQkfle
 Jf15Px5DUshPw==
Message-ID: <sashiko-outbox-258492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209100259.2440988-6-mallesh.koujalagi@intel.com>
References: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
 <20261209100259.2440988-6-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:19:14 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/xe/ras: handle_page_offline() escalates DB-ECC CPER and
  dmesg severity
- [Medium] drm/xe/ras: premature suppression drops reports on DB-ECC
  failure paths
- [Medium] drm/xe/ras: handle_page_offline() ignores disabled
  page-offline policy
- [Medium] drm/xe/ras: removing xe_info() leaves default RAS components
  unlogged
- [Low] drm/xe/ras: TOCTOU race on offlined_pages in
  xe_ras_process_errors()
--

commit 3173fcc98ee2dc231cc9792d3268a9282c5e1438
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/ras: Skip reports for repeated DB-ECC errors

This commit moves DB-ECC SIGID/CPER logging into handle_page_offline() to
skip logging for pages already tracked in state->offlined_pages, adds
is_page_hard_offlined() to suppress DRM-RAS events for those pages, and
removes the generic component xe_info() log from xe_ras_process_errors().

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 2b95446c2e9b7..be718d68df537 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -325,6 +326,12 @@ static int handle_page_offline(struct xe_device *xe,=
 u64 page_address, bool noti
>  		return -EINVAL;
>  	}
> =20
> +	/* Suppress reports for already hard-offlined pages */
> +	if (counter && !xa_load(&state->offlined_pages, page_address >> XE_PTE_=
SHIFT))
> +		xe_log_comp(xe, ras_sev_to_cper_sev(counter->common.severity), DEVICE_=
MEMORY,
> +			    counter, sizeof(*counter),
> +			    "Double-bit ECC error detected at sw address 0x%llx\n", page_addr=
ess);
> +

[Severity: Medium]
Does calling xe_log_comp() here escalate the severity of successfully handl=
ed
DB-ECC errors?

Previously, handle_device_memory_errors() ran handle_page_offline() first a=
nd
passed (ret ? cper_sev : CPER_SEV_INFORMATIONAL) to xe_log_comp().  Now
xe_log_comp() runs before page offlining and unconditionally passes
ras_sev_to_cper_sev(counter->common.severity), which evaluates to
CPER_SEV_RECOVERABLE for uncorrectable DB-ECC errors.  Every cleanly handled
DB-ECC error on a non-hard-offlined page is therefore escalated from
CPER_SEV_INFORMATIONAL to error severity in CPER records and switched from
pci_info() to pci_err() with *ERROR* and HW_ERR prefixes in dmesg.

>  	/* User policy set to disable page offlining */
>  	if (!xe_ras_get_enable_vram_page_offline(xe)) {
>  		action =3D XE_RAS_PAGE_ACTION_REMOVE;

[Severity: Medium]
Should the xe_log_comp() suppression check above also respect
xe_ras_get_enable_vram_page_offline(xe), as is_page_hard_offlined() does?

During probe, process_offline_pages() stores firmware's permanent offline
list into state->offlined_pages even when enable_vram_page_offline is
disabled and TTM never offlined those pages.  When a DB-ECC error later hits
one of those still-active VRAM pages in logging-only mode, DRM-RAS events a=
re
still emitted, but handle_page_offline() suppresses the SIGID dmesg log and
CPER record.

[ ... ]

> @@ -565,6 +572,17 @@ static void ras_send_error_event(struct xe_device *x=
e, u8 severity, u8 component
>  	xe_drm_ras_event(xe, drm_component, drm_severity, value);
>  }
> =20
> +static bool is_page_hard_offlined(struct xe_device *xe, const struct xe_=
ras_error_array *arr)
> +{
> +	const struct xe_ras_memory_error *info =3D (const void *)arr->details;
> +
> +	return arr->counter.common.component =3D=3D XE_RAS_COMP_DEVICE_MEMORY &&
> +	       info->category =3D=3D XE_RAS_MEMORY_DB_ECC &&
> +	       IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
> +	       xe_ras_get_enable_vram_page_offline(xe) &&
> +	       xa_load(&xe->ras.state.offlined_pages, info->sw_address >> XE_PT=
E_SHIFT);
> +}

[Severity: Low]
Can concurrent xe_ras_process_errors() calls race on state->offlined_pages
between is_page_hard_offlined(), handle_page_offline(), and
send_page_offline_cmd()?

For non-internal non-fatal PCIe AER errors, xe_pci_error_detected() does not
disable hw_error_work, so hw_error_work() and xe_pci_error_mmio_enabled() c=
an
run xe_ras_process_errors() concurrently without a shared lock across the
check-and-store sequence:

CPU0 (hw_error_work)               CPU1 (xe_pci_error_mmio_enabled)
xe_ras_process_errors()            xe_ras_process_errors()
  is_page_hard_offlined() -> false   is_page_hard_offlined() -> false
  ras_send_error_event()             ras_send_error_event()
  handle_page_offline()
    xa_load() -> NULL
    xe_log_comp()
    send_page_offline_cmd()
      xa_store(..., OFFLINED)
                                     handle_page_offline()
                                       xa_load() -> OFFLINED
                                         <-- SIGID/CPER log skipped

This can emit an orphan DRM-RAS event without the matching SIGID/CPER log, =
or
let both CPUs pass handle_page_offline() before xa_store() and send duplica=
te
reports and XE_RAS_PAGE_ACTION_OFFLINE mailbox commands for the same page.

[ ... ]

> @@ -895,11 +909,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(st=
ruct xe_device *xe)
>  			if (!ras_counter_is_valid(xe, &arr->counter))
>  				continue;
> =20
> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> -				sev_to_str(severity));
> -

[Severity: Medium]
Does removing this xe_info() leave valid RAS components that fall into the
default switch branch without any kernel log?

ras_counter_is_valid() accepts XE_RAS_COMP_PCIE and XE_RAS_COMP_RESERVED,
both of which enter the default branch and return
XE_RAS_RECOVERY_ACTION_RESET with no dmesg or CPER output (and for
XE_RAS_COMP_RESERVED, xe_to_drm_ras_component() returns
DRM_XE_RAS_ERR_COMP_MAX so the DRM-RAS event is dropped as well).  Removing
this log is also not mentioned in the commit message body.

>  			/* Send event once per component */
> -			if (!(sent & BIT(component))) {
> +			if (!is_page_hard_offlined(xe, arr) && !(sent & BIT(component))) {
>  				sent |=3D BIT(component);
>  				ras_send_error_event(xe, severity, component);
>  			}

[Severity: Medium]
As reported by Rodrigo Vivi on v1 [1], can suppressing reports before
handle_page_offline() runs drop both DRM-RAS events and SIGID/CPER logs when
error handling fails?

Both is_page_hard_offlined() here and the xa_load() check in
handle_page_offline() run before xe_ttm_vram_handle_addr_fault() and
send_page_offline_cmd() execute.  If handling a page in state->offlined_pag=
es
fails (for example, send_page_offline_cmd() returns a mailbox error),
handle_device_memory_errors() declares DRM_WEDGE_RECOVERY_BUS_RESET and
requests a reset even though both the DRM-RAS event and the SIGID/CPER log
were already suppressed.

Moving xe_log_comp() after the IS_ALIGNED() check in handle_page_offline()
similarly drops the SIGID/CPER log when firmware reports an unaligned
sw_address, even though handle_device_memory_errors() still wedges the
device.

Because drm_ras_counter_get() rejects events once xe_wedged(xe) is set,
deciding suppression and emitting xe_log_comp() and ras_send_error_event()
needs to happen after handle_page_offline() returns and before
xe_wedge_declare() runs.

[1] https://lore.kernel.org/r/axBhw3UHcIu4IdFb@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209100259.2440=
988-4-mallesh.koujalagi@intel.com?part=3D2
