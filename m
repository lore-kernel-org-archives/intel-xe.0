Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDFE606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 00:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6jR0rG6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFF7710E0EC;
	Wed, 30 Dec 2026 00:26:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 032A510E0EC
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 00:26:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9B6860CDD;
 Wed, 30 Dec 2026 00:26:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF531F000DA;
 Wed, 30 Dec 2026 00:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798590370;
 bh=kDGetzhOuG0M18FZJRvOKUzacJhGbmVnUOHPadMp48Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Q6jR0rG6u+F1EfzZhdlCsu9c+kCPkYWMg3phd61JnF/+bVOxCa7Y1q9Qagn/r/6Gl
 WZfhZczOBEwR4LRpHwmMJ6jzHgqRfiRYrVchoWxTKVFK3GnSz9T5M5A7VvkCwVsa3N
 B1/6lKHyp7/6d/rEffek7aWzv90XVYCi9tnHqyp4H9VJekIgMXCXojQrBwb7vKb5FF
 rYMcmS7wzTTF1pSIMXCOW/w+v9MHC1j1BP+alpgse7J6CHQh4gdwbaLTdM7kTAmEU3
 tPVmEwLxjSlaE10D+d900SCJeAt49gOEb+dtDFKn2MQ4yaQrzLBp/P2Azj7uFe2b7j
 iQXYZMMnfzMng==
Message-ID: <sashiko-outbox-292193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe: Add GuC FW path configfs overrides
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261230001654.1221665-2-daniele.ceraolospurio@intel.com>
References: <20261230001654.1221665-2-daniele.ceraolospurio@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 00:26:10 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: UAF of drmm_kstrdup() GuC path in ct->dead.worker on
  teardown
- [Low] drm/xe: __guc_override_show() sentinel breaks configfs
  round-trip
--

commit 772c678ccab0ef43c01ebcc2a98c6224f47fd9cb
Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

drm/xe: Add GuC FW path configfs overrides

This patch adds per-GT configfs attributes (guc_override_primary_gt and
guc_override_media_gt) to override the GuC firmware path independently for
the primary and media GTs, storing a drmm-managed copy of the override stri=
ng
during firmware selection.

> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_con=
figfs.c
> index 3a05e1cd9ddad..930f27941c1b7 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c

[ ... ]

> @@ -939,6 +971,135 @@ static ssize_t gt_types_allowed_store(struct config=
_item *item, const char *page
>  	return len;
>  }
> =20
> +static ssize_t __guc_override_show(struct xe_config_group_device *dev,
> +				   char **override, char *page)
> +{
> +	guard(mutex)(&dev->lock);
> +
> +	return sprintf(page, "%s\n", *override ? *override : "no override");
> +}
> +
> +static ssize_t __guc_override_store(struct xe_config_group_device *dev,
> +				    char **override, const char *page, size_t len)
> +{

[ ... ]

> +	/* An empty string disables the override. */
> +	if (!path_len) {
> +		kfree(*override);
> +		*override =3D NULL;
> +	} else {
> +		path =3D krealloc(*override, path_len + 1, GFP_KERNEL);
> +		if (!path)
> +			return -ENOMEM;
> +
> +		memcpy(path, page, path_len);
> +
> +		path[path_len] =3D '\0';
> +
> +		*override =3D path;
> +
> +		add_taint(TAINT_TEST, LOCKDEP_STILL_OK);
> +	}

[Severity: Low]
Does emitting "no override" in __guc_override_show() break read-write
round-trip symmetry for these attributes?

__guc_override_store() only clears the override when path_len is 0, so a te=
st
harness that saves and restores the attribute value will write "no override=
\n"
back.  That stores "no override" as a literal firmware path, taints the ker=
nel
with TAINT_TEST, and causes the next probe to fail with -ENOENT.

Other attributes in xe_configfs.c accept on store any sentinel they emit on
show (for example "unlimited" in sriov_max_vfs_store()), so either returning
empty output when *override is NULL or handling "no override" in
__guc_override_store() would keep round-trips working.

[ ... ]

> +const char *xe_configfs_get_guc_override(struct pci_dev *pdev, enum xe_g=
t_type gt_type)
> +{

[ ... ]

> +		if (override) {
> +			path =3D drmm_kstrdup(drm, override, GFP_KERNEL);
> +			if (!path) {
> +				drm_err(drm, "Failed to allocate memory for guc override path\n");
> +				path =3D ERR_PTR(-ENOMEM);
> +			}
> +		}

[Severity: Medium]
Can this drmm_kstrdup() allocation be freed while ct->dead.worker still
references guc->fw.path?

xe_guc_ct_init_noalloc() registers guc_ct_fini() via
drmm_add_action_or_reset() during xe_gt_init_early(), before xe_gt_init() ->
xe_uc_fw_init() -> uc_fw_override() calls xe_configfs_get_guc_override().
Because drm_managed_release() runs in reverse registration order, the
drmm_kstrdup() buffer is freed before guc_ct_fini() calls ct_dead_fini() ->
cancel_work_sync(&ct->dead.worker).

Under CONFIG_DRM_XE_DEBUG, process_ct_dead() captures a log snapshot via
xe_guc_log_snapshot_capture(), which stores the raw pointer
snapshot->path =3D guc->fw.path without copying it, and queues ct->dead.wor=
ker
(for instance after CT_DEAD(ct, NULL, SETUP) during a failing probe):

CPU0                               kworker
drm_managed_release()
  kfree(path) [drmm_kstrdup]
                                   ct_dead_worker_func()
                                     ct_dead_print()
                                       xe_guc_log_snapshot_print()
                                         drm_printf(..., snapshot->path)
                                           <-- use-after-free
  guc_ct_fini()
    ct_dead_fini()
      cancel_work_sync(&ct->dead.worker)

Duplicating snapshot->path in xe_guc_log_snapshot_capture() (and freeing it
in xe_guc_log_snapshot_free()) or cancelling ct->dead.worker before
drmm_kstrdup() resources are released would avoid the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230001654.1221=
665-2-daniele.ceraolospurio@intel.com?part=3D1
