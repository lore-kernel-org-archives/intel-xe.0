Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EA9606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjJJs3tz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCEC510E2F5;
	Thu, 17 Dec 2026 00:38:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 302CA10E2F5
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:38:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1028C440F3;
 Thu, 17 Dec 2026 00:38:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5CF31F00936;
 Thu, 17 Dec 2026 00:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797467912;
 bh=tuGZBInJLWk6PmMkaNPQoZDPHvVwg9SBFaiV3lZsIio=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IjJJs3tzrh0+VkUClFsHEC7jQN69HE69IzwNTWTGbd99MQhTj4wZJKGHrB63KLifz
 zp0xUNRtRLkHS+RQnmawOOh6ZU6aTS/jvHR0cnUid1Bczs65xZzNwTOfZZuBqIlrxm
 yrLG/cAfntnzooulERs8mHKYlZyjRV0Q1xqH1yhDDS+xpg8GxJ0u4+J2VPPJh/8h8R
 FwStXRxYGutDepohxucoa5nDNSfZnc4Zak9TGDRm9D2sXuV0qNsNGPP7L2PL4HHT+J
 5zyKtHU6xkojKJu6gc5AVwJKP7Xa9iblyjQ9sN7He4T0exXATeig0rMT+SlubZI2f5
 d7hiHVH1XQSHw==
Message-ID: <sashiko-outbox-274274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] drm/xe: Migrate existing debug configfs entries to
 params infrastructure
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261217002505.916684-15-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-15-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:38:32 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: double or invalid kfree() in
  xe_configfs_debug_release_config()
- [Low] drm/xe: dump_custom_dev_config() logs debug.params prefix for
  debug params
- [Low] drm/xe: unprefixed global attr_<name> symbols from debug params
  macro
- [Low] drm/xe: unlocked debug.params read in generated configfs show
  handlers
--

commit a8ee025e17cd31093f9981ce16b58242797eb7ae
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Migrate existing debug configfs entries to params infrastructure

This patch migrates six existing debug configfs entries into the
XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH() macro table and replaces their
hand-written show/store handlers and getter bodies with the generic
parameter helpers.

> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_con=
figfs.c
> index 55d9c46d90d08..47774a3559e51 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c

[ ... ]

> @@ -587,13 +584,11 @@ static void dump_custom_dev_config(struct pci_dev *=
pdev,
>  #if IS_ENABLED(CONFIG_DRM_XE_DEBUG)
>  	PRI_CUSTOM_ATTR("%llx", debug.engines_allowed);
>  	PRI_CUSTOM_ATTR("%llx", debug.gt_types_allowed);
> -	PRI_CUSTOM_ATTR("%d", debug.guc_log_level);
> -	PRI_CUSTOM_ATTR("%u", debug.migrate_ulls_period_ms);
> -	PRI_CUSTOM_ATTR("%u", debug.guc_log_target);
> -	PRI_CUSTOM_ATTR("%d", debug.enable_multi_queue);
> -	PRI_CUSTOM_ATTR("%d", debug.enable_psmi);
>  	PRI_CUSTOM_ATTR("%d", debug.enable_vram_page_offline);
> -	PRI_CUSTOM_ATTR("%d", debug.force_ocode_load);
> +#define _XE_PARAM_DUMP(_T, _name, _def, _val, _vis) \
> +	PRI_CUSTOM_ATTR(XE_PARAM_FMT_##_T, debug.params._name);
> +	XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DUMP)
> +#undef _XE_PARAM_DUMP
>  #endif
>  	PRI_CUSTOM_ATTR("%u", sriov.admin_only_pf);

[Severity: Low]
Should dump_custom_dev_config() still log debug.<name> rather than
debug.params.<name>?

PRI_CUSTOM_ATTR() stringifies its second argument directly, so passing
debug.params._name changes the pci_info() output for the six migrated
entries to configfs: debug.params.<name>.  That exposes the internal
struct layout and no longer matches the sibling debug attributes or the
/sys/kernel/config/xe/<bdf>/debug/<name> path.

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.c b/drivers/gpu/drm/xe/=
xe_configfs_debug.c
> index 6da6c3454be05..45e7d4c7f616d 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug.c
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug.c

[ ... ]

>  static struct configfs_attribute *xe_configfs_debug_attrs[] =3D {
>  	&attr_ctx_restore_mid_bb,
>  	&attr_ctx_restore_post_bb,

[ ... ]

>  static struct configfs_group_operations xe_configfs_debug_group_ops =3D {
>  	.is_visible	=3D xe_configfs_debug_is_visible,
>  };

[Severity: High]
Does xe_configfs_debug_release_config() double free or pass an invalid
interior pointer to kfree()?

This regression was introduced earlier in the series by commit
"drm/xe: Move debug configfs entries to xe_configfs_debug.c":

drivers/gpu/drm/xe/xe_configfs_debug.c:xe_configfs_debug_release_config() {
	for (i =3D 0; i < XE_ENGINE_CLASS_MAX; i++) {
		kfree(config->debug.ctx_restore_mid_bb[i].cs);
		kfree(config->debug.ctx_restore_post_bb[i].cs);
	}
}

wa_bb_store() allocates a single contiguous buffer rooted at wa_bb[0].cs
and points every engine class entry into that same allocation.  Removing
a configured configfs device group invokes xe_config_device_release() ->
xe_configfs_debug_release_config(), where iteration 0 frees the buffer
and subsequent iterations pass either the already-freed base pointer or
an interior offset to kfree(), causing slab corruption.  Only index 0
should be freed.

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.c b/drivers/gpu/=
drm/xe/xe_configfs_debug_params.c
> index e8f935316372f..d5ac814a7988e 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> @@ -35,6 +35,7 @@
> =20
>  #include "xe_configfs_debug_params.h"
>  #include "xe_configfs.h"
> +#include "xe_configfs_debug.h"
> =20
>  #define _XE_PARAM_DEFINE_OPS_NUMERIC(_T, _name, _kstrto, _fmt, _validato=
r) \
>  static ssize_t _name##_show(struct config_item *item, char *page) \

[Severity: Low]
Can _name##_show() race with _name##_store() on debug.params._name?

Both _XE_PARAM_DEFINE_OPS_NUMERIC and _XE_PARAM_DEFINE_OPS_bool read
dev->debug.params._name without taking dev->lock, while _name##_store()
writes it under dev->lock.  Because configfs uses a per-open-fd mutex
and only holds down_read(&frag->frag_sem), concurrent reads and writes
on separate file descriptors can run at the same time:

CPU0 (read fd1)                  CPU1 (write fd2)
fill_read_buffer()               flush_write_buffer()
  down_read(&frag->frag_sem)       down_read(&frag->frag_sem)
  _name##_show()                   _name##_store()
    read params._name                guard(mutex)(&dev->lock)
      <-- data race                  params._name =3D val

This triggers a KCSAN data race for the migrated parameters and can
cause torn reads on 32-bit architectures for any u64 parameter added
later.  Acquiring dev->lock in _name##_show(), matching
sriov_admin_only_pf_show(), would close the race.

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.h b/drivers/gpu/=
drm/xe/xe_configfs_debug_params.h
> index e118d4f85a991..cdc6d78fb2b62 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug_params.h
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.h

[ ... ]

> @@ -83,7 +93,12 @@
>   * at runtime if needed.
>   */
>  #define XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(param) \
> -	/* No parameters yet - add entries above this line. */
> +	param(int,  guc_log_level,          XE_GUC_LOG_LEVEL_UNSET,    XE_PARAM=
_VALIDATE_GUC_LOG_LEVEL,  XE_PARAM_VISIBLE_ALWAYS) \
> +	param(u32,  migrate_ulls_period_ms, 5,                         XE_PARAM=
_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \
> +	param(u8,   guc_log_target,         XE_DEFAULT_GUC_LOG_TARGET, XE_PARAM=
_VALIDATE_GUC_LOG_TARGET, XE_PARAM_VISIBLE_ALWAYS) \
> +	param(bool, enable_multi_queue,     true,                      XE_PARAM=
_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \
> +	param(bool, enable_psmi,            false,                     XE_PARAM=
_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \
> +	param(bool, force_ocode_load,       false,                     XE_PARAM=
_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS)

[Severity: Low]
Should the generated configfs_attribute symbols use an xe_ prefix
instead of bare attr_<name>?

Populating XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH() causes
_XE_PARAM_DEFINE_ATTR in xe_configfs_debug_params.c to define six
non-static global symbols (attr_guc_log_level, etc.) with external
linkage, and _XE_PARAM_DECLARE_ATTR exposes their extern declarations
through xe_configfs_types.h to every caller including xe_configfs.h.
In a built-in CONFIG_DRM_XE=3Dy build, unprefixed global attr_<name>
names pollute the vmlinux symbol namespace and risk link or header
collisions as more debug parameters are added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002505.9166=
84-9-stuart.summers@intel.com?part=3D6
