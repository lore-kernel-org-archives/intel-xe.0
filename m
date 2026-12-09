Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299E5606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 21:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iikPIswE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E088F10E268;
	Wed,  9 Dec 2026 21:07:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5810510E268
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 21:07:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1188C40022;
 Wed,  9 Dec 2026 21:07:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E7F1F0092B;
 Wed,  9 Dec 2026 21:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796850450;
 bh=83iD3aeaDpCm2N5pMPnDIOVu79SXgIB2QbjNFZ+xuhE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iikPIswE27CMlVH+I6SrWiLF+dARq5bszcxrwVMe5A461CzU24Ptw9rgauwN3XeAw
 fbKqgNrswTrI7Q66GB1S2ZNtDXNkktT6czkXpzaltzWE9eNgaM7jBYzAVzw2vVLXcI
 zTv8SsJnd+ekxCmJ7ix4npqULN+/Heo4HYQkR3uVZacuSnI14curVmPdDQUhFvhzwQ
 gk7hSuIV4ZdfKXzUZSRwiQcEbM4hksrJOLq23qQmwsg7e/31L0RPQf/dFvHUvXbVEs
 2I3eUknotmMadO3YKkyDecEEPOIxse5u+ty9wiJ7PBo0Xchwhyspm5rfEjboPgyuWu
 1ABACSqQbD7rQ==
Message-ID: <sashiko-outbox-259690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209205008.2664910-5-soham.purkait@intel.com>
References: <20261209205008.2664910-4-soham.purkait@intel.com>
 <20261209205008.2664910-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:07:30 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/ras: xe_log_err() with DEVICE_MEMORY emits duplicate
  SIGID, drops CPER
- [Medium] drm/xe/ras: eager xe_wedge_declare() in batch suppresses
  higher wedge method
- [Medium] drm/xe/ras: process_offline_pages() discards
  handle_page_offline() -ENOSPC
--

commit c622de059064533307f18293124bd871cac2faed
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

This commit handles -ENOSPC from handle_page_offline() in
handle_device_memory_errors() by logging an error, wedging the device
with recovery method 0 (unknown), and returning
XE_RAS_RECOVERY_ACTION_DISCONNECT.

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
Should this use xe_err() instead of xe_log_err() with DEVICE_MEMORY?

The xe_log_comp() call just above already logs XE_SIGID_DEVICE_MEMORY for
this double-bit ECC error, so calling xe_log_err() with the DEVICE_MEMORY
hardware component emits a duplicate hardware SIGID line in dmesg,
undoing commit 08c6051626d7 ("drm/xe/ras: Drop SIGID logging in page
offline flow").

Because xe_log_err() passes ERR_PTR(ret) as data and DEVICE_MEMORY is a
hardware SIGID, neither branch in xe_cper_emit() matches (hardware CPER
requires !IS_ERR_OR_NULL(data), and software CPER requires
is_sw_sigid(sigid)), so no CPER record is emitted either.  If a software
CPER record is intended, this would need a software component tag;
otherwise plain xe_err() matches the rest of the page offline flow.

> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}

[Severity: Medium]
Can calling xe_wedge_declare() here latch the wrong wedge recovery method
when multiple RAS errors arrive in the same batch?

xe_ras_process_errors() iterates through all errors in a batch and tracks
the highest recovery action in final_action, but xe_wedge_declare()
latches xe->wedged.method on the first call via
atomic_xchg(&xe->wedged.perm, 1) and ignores later calls.

If an earlier error in the same batch fails with a non-ENOSPC error and
calls xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET), the subsequent
xe_wedge_declare(xe, 0) here is a no-op, so userspace receives a bus-reset
uevent instead of unknown.  Conversely, calling xe_wedge_declare(xe, 0)
early can suppress a later cold-reset or runtime survivability wedge in
the same batch.  Should wedging be deferred until xe_ras_process_errors()
computes the final recovery action for the batch?

[Severity: Medium]
Does process_offline_pages() also need to handle -ENOSPC from
handle_page_offline()?

get_offline_queue() calls process_offline_pages() with notify_fw set to
true during xe_ras_init(), and process_offline_pages() discards the return
value of handle_page_offline().  If draining the offline queue encounters
a repeated bad page address (causing xe_ttm_vram_reserve_page_at_addr() to
return -EEXIST and handle_page_offline() to send
XE_RAS_PAGE_ACTION_OFFLINE) when firmware's flash offline list fills up,
the -ENOSPC from send_page_offline_cmd() is silently dropped.

Probe then completes without wedging or failing, leaving the device
running with a full offline list and an unpersisted bad VRAM page.  Should
process_offline_pages() propagate -ENOSPC through get_offline_queue() to
xe_ras_init()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209205008.2664=
910-4-soham.purkait@intel.com?part=3D1
