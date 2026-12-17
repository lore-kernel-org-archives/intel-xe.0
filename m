Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B4C606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTl2baGj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CAE010E2F5;
	Thu, 17 Dec 2026 00:36:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0480010E2F5
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:35:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F2E04110D;
 Thu, 17 Dec 2026 00:35:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7581F00936;
 Thu, 17 Dec 2026 00:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797467754;
 bh=kGFdp2o6SKlVDnll1PB4Q5KAkdnF/rBJj7hbjWleNp8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fTl2baGjAa2avr8Ek6691zIhjr0sjZKNghs7o4/8YtQVdGttGZwAjuvKliYfu7a65
 ZYRmnMilcqZ9FJMJXhtU0hodkTMo0S8Fonlm3QZpVH6IqHbwAx7VFr5Hj4zfx6FnUO
 mGL9oEpvYC3YkPvbxxsybf9A2i0C4686lhRdmSJPpUI9CHKzXWQOqCYJhYA8zYZN+m
 Iub0tKKg8cLm8dtV92cvoq0KLIyWIJmzIZr/p4NVDw8v9A5dHelxQZjFjrpN2unQmj
 MkssDPrXEI+yI91lvpto6tgkwF4Tw6ZAHzhHUUrt+xE77dv4yqeWcmHPf+mFnG/2Fi
 tBwaQ3DSxgR2A==
Message-ID: <sashiko-outbox-274269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] drm/xe: Add infrastructure for debug configfs
 parameters
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261217002505.916684-14-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-14-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:35:53 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/xe: unprefixed global attr_<name> symbols in debug configfs
  params
- [Low] drm/xe: duplicated show/store ops and format strings in debug
  params
- [Low] drm/xe: unlocked read of dev->debug.params in generated show
  handlers
--

commit f478b2658b56140af36685d35d93aee4787a20db
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Add infrastructure for debug configfs parameters

This commit adds X-macro infrastructure in xe_configfs_debug_params.h and
xe_configfs_debug_params.c to generate debug configfs parameter struct
fields, default initializers, show/store handlers, and configfs_attribute
objects from a single list.

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.c b/drivers/gpu/=
drm/xe/xe_configfs_debug_params.c
> new file mode 100644
> index 0000000000000..e8f935316372f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> @@ -0,0 +1,112 @@

[ ... ]

> +#define _XE_PARAM_DEFINE_OPS_NUMERIC(_T, _name, _kstrto, _fmt, _validato=
r) \
> +static ssize_t _name##_show(struct config_item *item, char *page) \
> +{ \
> +	struct xe_config_device *dev =3D xe_configfs_subgroup_to_device(item); \
> +	return sprintf(page, _fmt "\n", dev->debug.params._name); \
> +} \
> +static ssize_t _name##_store(struct config_item *item, const char *page,=
 size_t len) \
> +{ \
> +	struct xe_config_group_device *dev =3D xe_configfs_subgroup_to_group_de=
vice(item); \
> +	XE_PARAM_TYPE_##_T val; \
> +	int ret =3D _kstrto(page, 0, &val); \
> +	if (ret) \
> +		return ret; \
> +	ret =3D _validator(val); \
> +	if (ret) \
> +		return ret; \
> +	guard(mutex)(&dev->lock); \
> +	if (xe_configfs_is_bound(dev)) \
> +		return -EBUSY; \
> +	dev->config.debug.params._name =3D val; \
> +	return len; \
> +}

[Severity: Low]
Can _name##_show() race with _name##_store() when reading
dev->debug.params._name?

Configfs uses a per-file buffer->mutex and takes only a shared
down_read(&frag->frag_sem) in fill_read_buffer() and flush_write_buffer(),
so show() and store() on separate open file descriptors run concurrently.

Unlike _name##_store() and XE_CONFIGFS_DEBUG_PARAM_GET(), _name##_show()
(in both _XE_PARAM_DEFINE_OPS_NUMERIC and _XE_PARAM_DEFINE_OPS_bool) reads
the field without dev->lock, causing a data race and potentially torn
reads for u64 parameters on 32-bit builds.

Taking guard(mutex)(&dev->lock) via xe_configfs_subgroup_to_group_device()
in _name##_show() would avoid the race.

> +
> +#define _XE_PARAM_DEFINE_OPS_int(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(int, _name, kstrtoint, "%d", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u8(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u8,  _name, kstrtou8,  "%u", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u16(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u16, _name, kstrtou16, "%u", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u32(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u32, _name, kstrtou32, "%u", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u64(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u64, _name, kstrtou64, "%llu", _validator)
> +#define _XE_PARAM_DEFINE_OPS_bool(_name, _validator) \
> +static ssize_t _name##_show(struct config_item *item, char *page) \
> +{ \
> +	struct xe_config_device *dev =3D xe_configfs_subgroup_to_device(item); \
> +	return sprintf(page, "%d\n", dev->debug.params._name); \
> +} \
> +static ssize_t _name##_store(struct config_item *item, const char *page,=
 size_t len) \
> +{ \
> +	struct xe_config_group_device *dev =3D xe_configfs_subgroup_to_group_de=
vice(item); \
> +	bool val; \
> +	int ret =3D kstrtobool(page, &val); \
> +	if (ret) \
> +		return ret; \
> +	ret =3D _validator(val); \
> +	if (ret) \
> +		return ret; \
> +	guard(mutex)(&dev->lock); \
> +	if (xe_configfs_is_bound(dev)) \
> +		return -EBUSY; \
> +	dev->config.debug.params._name =3D val; \
> +	return len; \
> +}

[Severity: Low]
Can _XE_PARAM_DEFINE_OPS_NUMERIC and _XE_PARAM_DEFINE_OPS_bool share a
single template and reuse XE_PARAM_FMT_##_T from
xe_configfs_debug_params.h?

Both macros duplicate the show/store logic except for the parse call and
re-hardcode "%d", "%u", and "%llu".  Parameterizing the parse call and
using XE_PARAM_FMT_##_T would avoid keeping two templates and two sets of
format strings in sync.

[ ... ]

> +#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis) \
> +struct configfs_attribute attr_##_name =3D {                            =
  \
> +	.ca_name	=3D __stringify(_name),                           \
> +	.ca_owner	=3D THIS_MODULE,                                  \
> +	.ca_mode	=3D 0644,                                         \
> +	.show		=3D _name##_show,                                 \
> +	.store		=3D _name##_store,                                \
> +};

[Severity: Low]
Should these non-static configfs_attribute symbols carry a driver prefix
instead of attr_##_name?

Standard CONFIGFS_ATTR() keeps attr_<name> static, whereas
_XE_PARAM_DEFINE_ATTR (paired with extern declarations in
xe_configfs_debug_params.h) exports unprefixed global attr_<name> symbols.

With CONFIG_DRM_XE=3Dy and CONFIG_DRM_XE_DEBUG=3Dy, each parameter enters t=
he
vmlinux namespace and risks link collisions with other built-in drivers or
local CONFIGFS_ATTR() definitions.  Using a driver prefix such as
xe_configfs_debug_attr_##_name would avoid polluting the global namespace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002505.9166=
84-9-stuart.summers@intel.com?part=3D5
