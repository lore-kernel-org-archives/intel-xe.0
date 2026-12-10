Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165CF606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=au2XpFeo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFFAE1129D5;
	Thu, 10 Dec 2026 10:26:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B8D21129D5
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:25:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 49A2A6209B;
 Thu, 10 Dec 2026 10:25:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B861F00936;
 Thu, 10 Dec 2026 10:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796898354;
 bh=aAcq9gMnphJFcQau8DF2/Nhk2HP4dte15oyJcEovZbU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=au2XpFeo3eHAw1y1kxxI6YQO2Zp4IPhrkpSct4+oxCmAAVDku0AiHfPn6U2BQUki7
 BKXvNomZG9ZjNqm+qpy80B6t36HIK/h0vDH2FXf18p/eEBf+hw4M3rzpx+f0lS59Sv
 etGDB3LTeA9Th2iNGCQ11CnI/D+AA5Hp/BLEVm5XopumNHJ/jZH7Ii5UHXg7ye4VPn
 14ggg3uw679WsVn1W6qG16DB8TYX/+tDCX58YdAgTjz0znOZWwampJBlqSYVxHvRXh
 eQzmOXHKdOWwPmMtLxMeaIV3N4OOTO0yQNDpzW1zqZyXj5FuUGqdhfgzbRI9ov1YJA
 5w07I+6ko28dw==
Message-ID: <sashiko-outbox-260804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] drm/xe/cper: Add gfp argument to xe_cper_emit()
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210100520.2552419-9-mallesh.koujalagi@intel.com>
References: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
 <20261210100520.2552419-9-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:25:53 +0000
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
- [High] drm/xe/cper: GFP_KERNEL allocation in log_emit_cper() breaks
  atomic callers
- [High] drm/xe/cper: GFP_KERNEL in log_emit_cper() inverts fs_reclaim
  and ct->lock
--

commit 6c658af4fedc8ca5db2dd1411c4e1b79d759a6af
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/cper: Add gfp argument to xe_cper_emit()

This commit adds a gfp_t parameter to xe_cper_emit() and
xe_cper_emit_counter() so sleepable callers can allocate CPER records with
GFP_KERNEL while atomic callers use GFP_ATOMIC.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_log.c b/drivers/gpu/drm/xe/xe_log.c
> index 78c114754daa2..be15dd47e7c20 100644
> --- a/drivers/gpu/drm/xe/xe_log.c
> +++ b/drivers/gpu/drm/xe/xe_log.c
> @@ -22,7 +22,7 @@ static void log_emit_cper(struct pci_dev *pdev, int cpe=
r_sev, enum xe_sigid sigi
>  				   component, location, data, len, vaf);
> =20
>  	xe_cper_emit(xe_any_to_xe(pdev), cper_sev, sigid,
> -		     component, location, data, len, vaf);
> +		     component, location, data, len, vaf, GFP_KERNEL);
>  }

[Severity: High]
Can passing GFP_KERNEL here sleep in atomic context for callers that still
use xe_log_err() or xe_log_err_fatal()?

On platforms with has_driver_cper enabled, cper_emit_sw_err() now forwards
gfp to kvasprintf() and cper_record_emit() -> kzalloc().  xe_wedge_declare()
is documented as atomic-safe and calls xe_log_err_fatal(xe, WEDGED, ...),
which is reached in hardirq context via dg1_irq_handler() ->
xe_mert_irq_handler() -> mert_handle_cat_error() -> xe_wedge_declare().

Similarly, pcode_mailbox_status() calls xe_log_err(tile, PCODE, ...) while
preemption is disabled from xe_pcode_request() via pcode_try_request() with
atomic set to true.

At this commit, xe_pagefault_queue_add() and the ct->fast_lock callers in
xe_guc_ct.c also hit GFP_KERNEL allocations in atomic context before commit
"drm/xe/pagefault: Use xe_log_err_atomic() for queue full errors" and commit
"drm/xe/guc_ct: Use atomic logging under ct->fast_lock" convert them,
breaking bisectability; xe_wedge_declare() and pcode_mailbox_status() remain
unconverted through the end of the series.

Hitting any of these paths triggers sleeping-in-atomic warnings and risks
deadlocks under memory pressure.  Converting all atomic callers before
switching log_emit_cper() to GFP_KERNEL would avoid this regression.

[Severity: High]
Does passing GFP_KERNEL here also invert the fs_reclaim and ct->lock lock
order for GuC CT error logging?

CPU0                              CPU1
----                              ----
lock(fs_reclaim)
                                  lock(&ct->lock)
lock(&ct->lock)
                                  lock(fs_reclaim)

 *** DEADLOCK ***

CPU0: reclaim / eviction -> ct->lock (primed by primelockdep())
CPU1: guc_ct_send_locked() -> xe_log_err() -> cper_emit_sw_err()

primelockdep() in xe_guc_ct.c establishes fs_reclaim -> ct->lock, and
ct->g2h_wq is created with WQ_MEM_RECLAIM.  Several error paths that hold
ct->lock (such as guc_ct_send_locked() and dequeue_one_g2h() ->
process_g2h_msg() -> xe_guc_exec_queue_reset_failure_handler()) as well as
receive_g2h() on ct->g2h_wq still call xe_log_err() through the end of the
series.

Entering GFP_KERNEL direct reclaim in these paths triggers lockdep inversion
warnings and can deadlock if reclaim waits on GuC CT communication or G2H
progress.  These call sites need non-reclaim logging via
xe_log_err_atomic().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100520.2552=
419-7-mallesh.koujalagi@intel.com?part=3D2
