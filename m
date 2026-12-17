Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEE0606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQgZNt9e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87D5810E2F5;
	Thu, 17 Dec 2026 00:36:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F369510E2F5
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:36:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DCCAF45A5F;
 Thu, 17 Dec 2026 00:36:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABB4F1F00936;
 Thu, 17 Dec 2026 00:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797467795;
 bh=zul707/SczfImAGgZBo8KNVh0rxJQzcy67OzFo1jWY8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UQgZNt9euoVvOT6G8i4IIHEz9/DzgoLydEZllgKTdaDiZr5wvPRwBxTX+3yFVlLrd
 ld13tY4/CueG1CwEiAI5LPv3lpM/QFPDA4sGIuwCo4vkvQB6eKYZBqjQLFZUIuaDwQ
 9M9tqgnU7y/6PBojIr3KuJ1UsLpQS+qEN9OCn4KGa/MJG8BbtzxO3RMI/dsYjIXl3e
 L+/7bQ2QOwg+GI2+Nw//48iVJSyVrSLQ5BTfnk8HtJklfOZ0yGREP71nJXsUVl3YCN
 wgh6QEj36R0FBnhtpICCLYQcYisdSL+p9OI4VbpKQ5gHYENbvgTtcOKbXw/qS1w1og
 bT26D9lr7pP1g==
Message-ID: <sashiko-outbox-274271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] drm/xe/guc: Add support for NPK as a GuC log target
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261217002505.916684-13-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-13-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:36:35 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe: guc_ctl_debug_flags() ignores guc_log_target for
  non-verbose log level
- [Low] drm/xe: unlocked read of guc_log_target in guc_log_target_show()
--

commit 2f99b91e2a87b1b7a1d8b745bb707554fd7e51eb
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe/guc: Add support for NPK as a GuC log target

This commit adds a guc_log_target debug configfs attribute to select between
memory, NPK, or both as the GuC log destination, and passes the configured
target in guc_ctl_debug_flags().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.c b/drivers/gpu/drm/xe/=
xe_configfs_debug.c
> index d3d5a7a746b7e..6da6c3454be05 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug.c
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug.c

[ ... ]

> +static ssize_t guc_log_target_show(struct config_item *item, char *page)
> +{
> +	struct xe_config_device *dev =3D xe_configfs_subgroup_to_device(item);
> +
> +	return sprintf(page, "%u\n", dev->debug.guc_log_target);
> +}
> +
> +static ssize_t guc_log_target_store(struct config_item *item, const char=
 *page, size_t len)
> +{
> +	struct xe_config_group_device *dev =3D xe_configfs_subgroup_to_group_de=
vice(item);
> +	u8 guc_log_target;
> +	int ret;
> +
> +	ret =3D kstrtou8(page, 0, &guc_log_target);
> +	if (ret)
> +		return ret;
> +
> +	if (guc_log_target > GUC_LOG_TARGET_MAX)
> +		return -EINVAL;
> +
> +	guard(mutex)(&dev->lock);
> +	if (xe_configfs_is_bound(dev))
> +		return -EBUSY;
> +
> +	dev->config.debug.guc_log_target =3D guc_log_target;
> +
> +	return len;
> +}

[Severity: Low]
Can guc_log_target_show() race with guc_log_target_store()?

guc_log_target_store() writes dev->config.debug.guc_log_target under
dev->lock, while guc_log_target_show() reads it unlocked.  Configfs only
holds a per-fd buffer->mutex and shared frag_sem, so concurrent read() and
write() on separate file descriptors trigger a KCSAN data race.

Taking dev->lock here, as xe_configfs_get_guc_log_target() does, would
serialize the read.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index e775b55526c37..613547a1b1aed 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -80,13 +80,18 @@ static u32 guc_bo_ggtt_addr(struct xe_guc *guc,
> =20
>  static u32 guc_ctl_debug_flags(struct xe_guc *guc)
>  {
> +	struct pci_dev *pdev =3D to_pci_dev(guc_to_xe(guc)->drm.dev);
>  	u32 level =3D xe_guc_log_get_level(&guc->log);
>  	u32 flags =3D 0;
> =20
> -	if (!GUC_LOG_LEVEL_IS_VERBOSE(level))
> +	if (!GUC_LOG_LEVEL_IS_VERBOSE(level)) {
>  		flags |=3D GUC_LOG_DISABLED;
> -	else
> -		flags |=3D FIELD_PREP(GUC_LOG_VERBOSITY, GUC_LOG_LEVEL_TO_VERBOSITY(le=
vel));
> +	} else {
> +		flags |=3D FIELD_PREP(GUC_LOG_VERBOSITY,
> +				    GUC_LOG_LEVEL_TO_VERBOSITY(level));
> +		flags |=3D FIELD_PREP(GUC_LOG_DESTINATION,
> +				    xe_configfs_get_guc_log_target(pdev));
> +	}
> =20
>  	return flags;
>  }

[Severity: Low]
Should GUC_LOG_DESTINATION also be set when level is
GUC_LOG_LEVEL_NON_VERBOSE?

In drivers/gpu/drm/xe/xe_guc_log.h, level 1 (GUC_LOG_LEVEL_NON_VERBOSE) is
enabled (GUC_LOG_LEVEL_IS_ENABLED(level) is true), whereas
GUC_LOG_LEVEL_IS_VERBOSE(level) only matches level 2 and above.

Placing GUC_LOG_DESTINATION in the verbose else branch leaves it at 0
(GUC_LOG_TARGET_MEM) when guc_log_level=3D1 is paired with guc_log_target=
=3D1 or
2, silently ignoring NPK.  Gating it on GUC_LOG_LEVEL_IS_ENABLED(level)
instead would cover non-verbose logging too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002505.9166=
84-9-stuart.summers@intel.com?part=3D4
