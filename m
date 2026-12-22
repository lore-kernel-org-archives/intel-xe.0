Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292CA606A33D
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 05:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhlqfdEV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDF2B10E004;
	Tue, 22 Dec 2026 05:16:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8658710E004
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 05:16:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0A37C416F1;
 Tue, 22 Dec 2026 05:16:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE31F1F000D9;
 Tue, 22 Dec 2026 05:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797916580;
 bh=W4OshsRYghO2rESSn9Rvp10NVQyi8df0lGnckrw9gFw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RhlqfdEVKUz+yysTY0apy9rm08AYwAlep4obtfTItDmKp6z4alJDKoUZVeQme8ZtQ
 YZ6/NQMv9eZt9/zLDXvIHxfBrkzv53gIRgRN/Frx4vXnUywEM7L/35PVjZ+A/yxJHG
 wI4WDEaEULkykXozolve3pd9A3DVd6QYP3MHsbIIXx23A8nYSfMPREhio3LPUhGj1k
 6LA2fzxym7s5vCUC/lesqjnhouLF0QnDcMlA8h1fmPd8FPescQltn5C+y9CaXKTbF5
 yOVEtGbpRNMsoWPJKusHS5Mo6ZiThpcnLPF2WJO2eH5XHuBt5uEOKOgjhFgXvnqDCL
 D/IBS5eaH5oow==
Message-ID: <sashiko-outbox-283795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/drm_client: Protect against wedged device
To: "Raag Jadav" <raag.jadav@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222050203.2640017-1-raag.jadav@intel.com>
References: <20261222050203.2640017-1-raag.jadav@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:16:20 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: TOCTOU in xe_drm_client_fdinfo() allows wedged HW
  access
- [Medium] drm/xe: show_run_ticks() wait_var_event() deadlocks unbind on
  no-reset wedge
--

commit f8197639c3c32be3e87aeb20c7ff1bd9abc61fc3
Author: Raag Jadav <raag.jadav@intel.com>

drm/xe/drm_client: Protect against wedged device

This commit adds an early xe_wedged() check in xe_drm_client_fdinfo() to
skip printing memory and runtime statistics when the device is wedged.

> diff --git a/drivers/gpu/drm/xe/xe_drm_client.c b/drivers/gpu/drm/xe/xe_d=
rm_client.c
> index 4c424d1c6721f..67d20b6d3eeca 100644
> --- a/drivers/gpu/drm/xe/xe_drm_client.c
> +++ b/drivers/gpu/drm/xe/xe_drm_client.c

[ ... ]

> @@ -404,6 +405,11 @@ static void show_run_ticks(struct drm_printer *p, st=
ruct drm_file *file)
>   */
>  void xe_drm_client_fdinfo(struct drm_printer *p, struct drm_file *file)
>  {
> +	struct xe_file *xef =3D file->driver_priv;
> +
> +	if (xe_wedged(xef->xe))
> +		return;
> +
>  	show_meminfo(p, file);
>  	show_run_ticks(p, file);
>  }

[Severity: Medium]
Can an in-flight fdinfo reader still touch wedged or PCI-disabled hardware
after passing this check?

show_meminfo() can sleep on contended xe_bo_lock() calls, and
show_run_ticks() sleeps in wait_var_event() for destroying exec queues.
Neither xe_wedge_declare() nor xe_wedge_get() drains active fdinfo
readers, as drm_dev_enter() SRCU only synchronizes with device unplug.

CPU0                              CPU1
xe_drm_client_fdinfo()
  if (xe_wedged(xef->xe))  /* false */
  show_meminfo()
    xe_bo_lock(bo, false)  /* sleeps */
                                  prepare_device_for_reset()
                                    xe_wedge_get(xe)
                                    ...
                                    pci_disable_device(pdev)
  show_run_ticks()
    scoped_guard(xe_pm_runtime, xe)
      force_wake_get_any_engine()  <-- MMIO on disabled/wedged device
      xe_hw_engine_read_timestamp()

Because show_run_ticks() does not re-check xe_wedged(xe) after sleeping,
it can resume runtime PM, issue forcewake MMIO writes and timeouts, read
LRC memory, and read RING_TIMESTAMP on a wedged GPU or during PCI reset.

[Severity: Medium]
Does checking xe_wedged() only at entry leave show_run_ticks() able to
deadlock driver unbind when xe.wedged=3D2 is set?

drm_show_fdinfo() holds drm_unplug_srcu across xe_drm_client_fdinfo().
If a reader passes this check and blocks in wait_var_event() on
pending_removal while a GPU hang wedges the device in no-reset mode,
xe_guc_submit_wedge() takes an extra reference on registered queues.

CPU0                              CPU1
drm_show_fdinfo()
  drm_dev_enter()  /* holds SRCU */
  xe_drm_client_fdinfo()
    if (xe_wedged(xef->xe))  /* false */
    show_run_ticks()
      wait_var_event(pending_removal)
                                  xe_wedge_declare()
                                    xe_guc_submit_wedge()
                                      xe_exec_queue_get_unless_zero(q)
                                  xe_pci_remove()
                                    xe_device_remove()
                                      drm_dev_unplug()  <-- waits for SRCU

The extra queue reference is only dropped by guc_submit_fini() via devm
after xe_pci_remove() returns, so xe_exec_queue_fini() never runs to
wake wait_var_event() and drm_dev_unplug() blocks permanently.  Waking
wait_var_event() on wedge and checking xe_wedged(xe) would break this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222050203.2640=
017-1-raag.jadav@intel.com?part=3D1
