Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8674D606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPy27XwV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4870510E2F5;
	Thu, 17 Dec 2026 00:34:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAD3810E2F5
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:34:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BC45660A78;
 Thu, 17 Dec 2026 00:34:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6185D1F00936;
 Thu, 17 Dec 2026 00:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797467644;
 bh=fx7q+qQI9rEhmE5N4rbqV6gCmQ1AnTDy5LyURx8AhBM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TPy27XwVX3S8F1AWUyfvHmhGcbXBZ+Pu80iY6yZDLl74UZj3UM5qlfDTdqH6c1zio
 otyt4hr539Q4JlzXIdm8TPbEMtE/alOijYnq32KtwOz3fUUQxJmD9+0iWuIcqe3mFs
 KMNSLCdEfkXUD7THzLd2cHJJXesDQCYfHX84y2hLJRPweEXRnbwJ7TViUsEByPakwR
 4r8PaA9hBlrgYMhB8n+9ZV2ARECFWVHLUYYVpN5qMwQTW23V/tU4TOjc6AFu5xYLV7
 5ApnovhjRMQ/CIzTQNhE8VCg2DViIW4ro/8OLlYFXXljeaLslprix4k5aRti/nzez/
 RoKllhbx0DIhg==
Message-ID: <sashiko-outbox-274263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] drm/xe/guc: Add configfs support for guc_log_level
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261217002505.916684-12-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-12-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:34:04 +0000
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
- [Low] drm/xe: missing lower-bound check in guc_log_level_store()
- [Low] drm/xe: unlocked read data race in guc_log_level_show()
--

commit 6e1a2a0e173db38ee31e0170ecb5390204e58093
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe/guc: Add configfs support for guc_log_level

This commit adds a guc_log_level attribute under the debug configfs
subdirectory to allow overriding the guc_log_level module parameter per
device before binding.

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.c b/drivers/gpu/drm/xe/=
xe_configfs_debug.c
> index 38c056296b64c..d3d5a7a746b7e 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug.c
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug.c

[ ... ]

> @@ -805,6 +828,64 @@ static ssize_t gt_types_allowed_store(struct config_=
item *item, const char *page

[ ... ]

> +static ssize_t guc_log_level_show(struct config_item *item, char *page)
> +{
> +	struct xe_config_device *dev =3D xe_configfs_subgroup_to_device(item);
> +
> +	return sprintf(page, "%d\n", dev->debug.guc_log_level);
> +}

[Severity: Low]
Can this plain read of dev->debug.guc_log_level race with
guc_log_level_store()?

Configfs takes frag->frag_sem in shared read mode for both show() and
store(), so separate file descriptors can run them concurrently.  Because
guc_log_level_store() writes dev->config.debug.guc_log_level under
dev->lock, this unlocked read is a data race.

Acquiring dev->lock here, as sibling show handlers like wa_bb_show() do,
would serialize the access.

> +
> +static ssize_t guc_log_level_store(struct config_item *item, const char =
*page, size_t len)
> +{
> +	struct xe_config_group_device *dev =3D xe_configfs_subgroup_to_group_de=
vice(item);
> +	int val;
> +	int ret;
> +
> +	ret =3D kstrtoint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	if (val > GUC_LOG_LEVEL_MAX)
> +		return -EINVAL;

[Severity: Low]
Should guc_log_level_store() also reject values below
XE_GUC_LOG_LEVEL_UNSET (-1)?

kstrtoint() accepts arbitrary negative integers, so values below -1 are
stored in dev->config.debug.guc_log_level instead of returning -EINVAL.

During probe, xe_configfs_check_device() compares dev->config against
xe_configfs_device_defaults, so dump_custom_dev_config() logs those
values as custom settings even though xe_configfs_get_guc_log_level()
ignores negative values and falls back to xe_modparam.guc_log_level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002505.9166=
84-9-stuart.summers@intel.com?part=3D3
