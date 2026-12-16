Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E1D606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDRbpFmP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A2B510EB8F;
	Wed, 16 Dec 2026 13:46:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02B94112900
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:46:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7C74761F2B;
 Wed, 16 Dec 2026 13:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FC681F00936;
 Wed, 16 Dec 2026 13:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428812;
 bh=gysxeo/nDWUuI2U6EvRbz1WOxFn1Bh27fzK3xHB9v5Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QDRbpFmP77JbpFMbrLoS+gjW1MrZlO6Ez4Wxn3buR1SuzEHR+hselM+2cd+uETev2
 a7gj8BIqmlRB1ZH6QVf/eeqgbYVe6p9QhK2WebAVyI7/Iqk8r5Yz/dGDcEUoDngqDP
 cwuvbWnigDcCMS+WKDWmd7reXwNXRT3Gu7YifmHSc00meE0KPDAZkQEe1UeuS1DOmm
 e1qbsZjFlbu3rcTWznentgFucya5ke/4yxns/Gd8watClhKyaCNW+hQihWUhrg0nEx
 xhm6c+ZZ+2FTUCsJO5ibyfq+n+XVQOVmevDp5vhynQLx1kfyIMPy8eSP8lpo+0T6kc
 ehe7fuQpjArtQ==
Message-ID: <sashiko-outbox-273106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 05/15] drm/xe/pf: Add sysfs controls for VF GuC log access
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-22-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-22-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:46:51 +0000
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
- [High] drm/xe/pf: pf_release_vf_config() sends blocking GuC H2Gs
  during teardown
- [Medium] drm/xe/pf: missing PFID and GuC version gating for
  vf_debug_log sysfs
- [Medium] drm/xe/pf: vf_debug_log sysfs uses kstrtou32() instead of
  kstrtobool()
- [Low] drm/xe/pf: signed %d format used for unsigned vfid in debug log
  messages
--

commit d899ad7c3e688015388f63ebfb60408f146f384e
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/pf: Add sysfs controls for VF GuC log access

This commit adds PF sysfs attributes under sriov_admin to enable or
disable VF GuC log access per VF or in bulk across all VFs, along with
the backing GT configuration and ABI documentation.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm=
/xe/xe_gt_sriov_pf_config.c
> index 2a432e52ae5e9..5058b22f38731 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -2879,6 +2879,59 @@ int xe_gt_sriov_pf_config_set_fair_sched_locked(st=
ruct xe_gt *gt, unsigned int n

[ ... ]

> +int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigne=
d int vfid, bool enable)
> +{

[ ... ]

> +	if (!err) {
> +		config->debug_log =3D enable;
> +		xe_gt_notice(gt, "VF%d: debug guc log feature %s\n", vfid,
> +			     enable ? "enabled" : "disabled");
> +	} else {
> +		xe_gt_err(gt, "VF%d:  Error in %s debug guc log feature\n", vfid,
> +			  enable ? "enabling" : "disabling");
> +	}

[Severity: Low]
vfid is unsigned int, so both log messages should use VF%u instead of VF%d
(matching the other VF logs in this file).  The error message also has a
stray double space after "VF%d:".

[ ... ]

> +static int pf_release_debug_log(struct xe_gt *gt, unsigned int vfid)
> +{
> +	int err;
> +
> +	err =3D xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, false);
> +	pf_pick_vf_config(gt, vfid)->debug_log =3D 0;
> +
> +	return err;
> +}

[ ... ]

> @@ -2986,6 +3039,7 @@ static void pf_release_vf_config(struct xe_gt *gt, =
unsigned int vfid)
>  	pf_release_config_dbs(gt, config);
>  	pf_reset_config_sched(gt, config);
>  	pf_reset_config_thresholds(gt, config);
> +	pf_release_debug_log(gt, vfid);
>  }

[Severity: High]
Can pf_release_vf_config() safely send blocking GuC H2G commands here?

During driver unload, xe_pci_remove() runs xe_device_remove() and
xe_pm_fini() before devres teardown calls fini_config() ->
pf_release_vf_config() for every VF on every GT.

Sending pf_push_vf_cfg_u32() there runs without runtime PM or forcewake,
hitting xe_device_assert_mem_access(), risking an async GT reset on
-EDEADLK, or stalling teardown in wait_event_timeout(..., HZ) for up to one
second per VF per GT while holding xe_sriov_pf_master_mutex.

In xe_gt_sriov_pf_config_release_locked(), pf_send_vf_cfg_reset() has
already reset all VF KLVs in GuC, so this also adds a second blocking
timeout on force=3Dtrue after a failed reset.  pf_release_vf_config() should
only clear config->debug_log =3D false, matching pf_reset_config_sched().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/=
xe_sriov_pf_sysfs.c
> index ffc3447fc8d71..1a93a9b95779c 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c

[ ... ]

> @@ -136,6 +138,7 @@ static XE_SRIOV_DEV_ATTR_WO(NAME)
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u=
32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt=
, u32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
> +DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_lo=
g, u32);

[Severity: Medium]
Should vf_debug_log parse input with kstrtobool() rather than kstrtou32()?

Using u32 here and in DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR() below
expands to kstrtou32(buf, 0, &value), which disagrees with the bool ABI
documented in Documentation/ABI/testing/sysfs-driver-intel-xe-sriov.

Standard boolean inputs like y, n, true, and false fail with -EINVAL, while
invalid integers like 2 or 42 are accepted and coerced to true in
pf_apply_vf_debug_log(), silently enabling VF GuC log access.

[ ... ]

> @@ -186,6 +189,7 @@ static struct attribute *bulk_profile_dev_attrs[] =3D=
 {
>  	&xe_sriov_dev_attr_preempt_timeout_us.attr,
>  	&xe_sriov_dev_attr_sched_priority.attr,
>  	&xe_sriov_dev_attr_vram_quota.attr,
> +	&xe_sriov_dev_attr_vf_debug_log.attr,
>  	NULL
>  };

[ ... ]

> @@ -294,6 +299,7 @@ static struct attribute *profile_vf_attrs[] =3D {
>  	&xe_sriov_vf_attr_preempt_timeout_us.attr,
>  	&xe_sriov_vf_attr_sched_priority.attr,
>  	&xe_sriov_vf_attr_vram_quota.attr,
> +	&xe_sriov_vf_attr_vf_debug_log.attr,
>  	NULL
>  };

[Severity: Medium]
Should profile_vf_attr_is_visible() and profile_dev_attr_is_visible() hide
vf_debug_log for the PF and when GuC lacks support?

Because profile_vf_attr_is_visible() does not return 0 for
vkobj->vfid =3D=3D PFID and the provision helpers do not reject PFID,
sriov_admin/pf/profile/vf_debug_log is exposed as RW and writes send the
VF-only GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY KLV with VFID 0 to GuC.

Neither visibility callback checks xe_gt_sriov_pf_debug_log_supported(gt)
across all GTs, so both attributes stay visible on GuC < 70.85.0 where
xe_gt_sriov_pf_config_set_debug_log_locked() returns 0 as a no-op (or leaves
mixed-version GTs inconsistent so subsequent reads fail with -EUCLEAN).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D5
