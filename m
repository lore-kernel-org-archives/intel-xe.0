Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7119606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkhZ9wBn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C99510EB8F;
	Wed, 16 Dec 2026 13:46:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73B4110EB8F
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:46:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 43ECA45A6D;
 Wed, 16 Dec 2026 13:46:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129501F0156B;
 Wed, 16 Dec 2026 13:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428776;
 bh=+sUomGsvbYq3sPS5U6Le/DHaO05WBZ0i7XEu6qLe+m0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kkhZ9wBnW82zbBEqjFKkvigSCV1R8fN2FtOtDfbYdSFOzBR5E5G+NhY51H1GWZ1b6
 uUtqGu++hoEAKQfWibu0cnE+BfB9VqHQWmQowBNqSzds7PZKNk0/ytAjonCysRBlhH
 jD/8P5MpbXY2nlEAGNiO0KvxZh2qQMGeRcvrS76nO2G2Rn6W8R9z3DYAba0VkGrf+L
 rkwFDVom1IfC5Pn9AM2BgS4JWecO/FfzquiTJp5v7VJnVRB61rVUoCcxMPmuQs5SdW
 +Y5ZvuZk70YvIpRS372pVQd5CqLUAYtP8AmFTbOOwcT5dmNx5a1kQ5sJkvqzAtpJoE
 WOQfCNLNP2TRQ==
Message-ID: <sashiko-outbox-273104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 09/15] drm/xe/pf: Add sysfs controls for VF debug error
 capture
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-26-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-26-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:46:13 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/xe/pf: sysfs ABI doc contradicts error_capture name,
  default, and release
- [Medium] drm/xe/pf: error_capture sysfs parses u32 instead of
  documented bool
- [Medium] drm/xe/pf: pf_release_vf_config() fails to clear
  debug_error_capture
- [Medium] drm/xe/pf: vf_debug_log exposed on PF and returns 0 on old
  GuC
- [Medium] drm/xe/pf: missing PFID and GuC version visibility checks for
  error_capture
- [Medium] drm/xe/pf: error_capture sysfs uses kstrtou32() instead of
  kstrtobool()
- [Low] drm/xe/pf: wrong %d format specifier for unsigned vfid in
  error_capture
--

commit 13aa916092bf658cc0e1e2d6dd6839677f8b440d
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/pf: Add sysfs controls for VF debug error capture

This commit adds per-VF and bulk sriov_admin sysfs attributes to enable or
disable GuC debug error state capture, along with the corresponding PF
provisioning and GT configuration helpers and ABI documentation.

> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Docu=
mentation/ABI/testing/sysfs-driver-intel-xe-sriov
> index db23f00d49499..b81979e648529 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> @@ -187,6 +187,29 @@ Description:
>  		are not rolled back. Releasing the VF configuration disables
>  		log access.
> =20
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_er=
ror_capture
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_er=
ror_capture
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		These attributes control whether a VF can access its own GuC debug
> +		state capture. They are available when all GTs run GuC 70.85.0 or
> +		later. Capture is enabled by default. Changing capture does not change
> +		GuC log access.
> +
> +		profile/vf_debug_error_capture: (RW) bool
> +			Enable or disable capture for this VF. Reads return 0 or 1,
> +			or fail with -EUCLEAN if the GTs disagree. This attribute is
> +			not available for the PF.
> +
> +		.bulk_profile/vf_debug_error_capture: (WO) bool
> +			Enable or disable capture for all VFs.
> +
> +		If a write fails, changes already applied to other GTs or VFs
> +                are not rolled back. Releasing the VF configuration disa=
bles
> +                log access.

[Severity: Medium]
Does this ABI entry match the implementation in xe_sriov_pf_sysfs.c?  The
documentation names the attributes vf_debug_error_capture, while the driver
registers them as error_capture, so userspace following the documented paths
will get -ENOENT.

The description also says capture is enabled by default, whereas
GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE in abi/guc_klvs_abi.h is disabled
by default and config->debug_error_capture is zero-initialized in
pf_alloc_metadata(), leaving it disabled before auto-provisioning and in
custom provisioning mode.

Finally, the last sentence was copy-pasted from vf_debug_log with space
indentation and says releasing the VF configuration disables "log access"
instead of error capture.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm=
/xe/xe_gt_sriov_pf_config.c
> index 7b32cd01430da..b4ac5b145465c 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -2927,6 +2927,54 @@ bool xe_gt_sriov_pf_config_get_debug_log_locked(st=
ruct xe_gt *gt, unsigned int v
>  	return pf_pick_vf_config(gt, vfid)->debug_log;
>  }
> =20
> +int xe_gt_sriov_pf_config_set_error_capture_locked(struct xe_gt *gt,
> +						   unsigned int vfid, bool enable)
> +{
> +	struct xe_gt_sriov_config *config =3D pf_pick_vf_config(gt, vfid);
> +	int err;
> +
> +	xe_gt_assert(gt, vfid !=3D PFID);
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return -EOPNOTSUPP;
> +
> +	err =3D pf_push_vf_cfg_u32(gt, vfid,
> +				 GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY,
> +				 enable);
> +	if (!err) {
> +		config->debug_error_capture =3D enable;
> +		xe_gt_notice(gt, "VF%d: error state capture %s\n", vfid,
> +			     enable ? "enabled" : "disabled");
> +	} else {
> +		xe_gt_err(gt, "VF%d:  Error in %s error state capture\n", vfid,
> +			  enable ? "enabling" : "disabling");
> +	}

[Severity: Low]
vfid is unsigned int, so both messages should use VF%u rather than VF%d,
and the error message has a stray double space after "VF%d:".

> +	return err;
> +}
> +
> +bool xe_gt_sriov_pf_config_get_error_capture_locked(struct xe_gt *gt, un=
signed int vfid)
> +{
> +	return pf_pick_vf_config(gt, vfid)->debug_error_capture;
> +}
> +
>  static int pf_release_debug_log(struct xe_gt *gt, unsigned int vfid)
>  {
>  	int err;

[Severity: Medium]
Should pf_release_vf_config() also clear config->debug_error_capture (and
disable it in GuC on forced release), mirroring pf_release_debug_log()?

When xe_gt_sriov_pf_config_release_locked() or xe_gt_sriov_pf_config_restor=
e()
calls pf_send_vf_cfg_reset() followed by pf_release_vf_config(), GuC resets
the VF KLVs while config->debug_error_capture stays true in host memory.
Subsequent sysfs reads then falsely report 1, and host state remains out of
sync with GuC.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm=
/xe/xe_sriov_pf_provision.c
> index 22e808d61abc0..1dafa2988f0e8 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c

[ ... ]

> +int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe,
> +						 unsigned int vfid, u32 enable)
> +{
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	return pf_apply_vf_error_capture(xe, vfid, enable);
> +}

[Severity: Medium]
Why do xe_sriov_pf_provision_apply_vf_error_capture() and
xe_sriov_pf_provision_bulk_apply_error_capture() take u32 enable and narrow
it implicitly to bool in pf_apply_vf_error_capture()?

Because the sysfs store handlers parse input with kstrtou32() instead of
kstrtobool(), invalid integers like 2 are silently accepted as true rather
than returning -EINVAL, while standard boolean values such as y, n, true,
or false are rejected.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/=
xe_sriov_pf_sysfs.c
> index 1a93a9b95779c..ad4a67cdabc5d 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c

[ ... ]

> @@ -139,6 +141,7 @@ DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exe=
c_quantum_ms, eq, u32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt=
, u32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_lo=
g, u32);
> +DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(error_capture, error_c=
apture, u32);

[Severity: Medium]
Should both the bulk and per-VF error_capture attributes use kstrtobool()
instead of kstrtou32()?  Both macros pass u32, which expands to kstrtou32()
and contradicts the documented bool ABI type by rejecting standard boolean
strings with -EINVAL while accepting arbitrary non-zero integers.

> @@ -190,6 +193,7 @@ static struct attribute *bulk_profile_dev_attrs[] =3D=
 {
>  	&xe_sriov_dev_attr_sched_priority.attr,
>  	&xe_sriov_dev_attr_vram_quota.attr,
>  	&xe_sriov_dev_attr_vf_debug_log.attr,
> +	&xe_sriov_dev_attr_error_capture.attr,
>  	NULL
>  };

[Severity: Medium]
Is vf_debug_log from earlier commit "drm/xe/pf: Add sysfs controls for VF
GuC log access" also missing visibility and PFID checks?

Neither profile_dev_attr_is_visible() nor profile_vf_attr_is_visible() hides
vf_debug_log for PFID or GuC < 70.85.0.  Writing to
sriov_admin/pf/profile/vf_debug_log calls
xe_gt_sriov_pf_config_set_debug_log_locked(gt, PFID, enable), which lacks a
vfid !=3D PFID check and pushes the VF-only GUC_KLV_VF_CFG_GUC_LOG_ENABLE_K=
EY
for PFID 0, while writes on GuC < 70.85.0 silently return 0 without updating
config->debug_log or GuC.

[ ... ]

> @@ -300,6 +305,7 @@ static struct attribute *profile_vf_attrs[] =3D {
>  	&xe_sriov_vf_attr_sched_priority.attr,
>  	&xe_sriov_vf_attr_vram_quota.attr,
>  	&xe_sriov_vf_attr_vf_debug_log.attr,
> +	&xe_sriov_vf_attr_error_capture.attr,
>  	NULL
>  };

[Severity: Medium]
Are profile_vf_attr_is_visible() and profile_dev_attr_is_visible() missing
visibility checks for error_capture?

pf_setup_tree() attaches profile_vf_attr_group to sriov_admin/pf with
vkobj->vfid =3D=3D PFID.  Without hiding error_capture for PFID, writing
sriov_admin/pf/profile/error_capture hits xe_gt_assert(gt, vfid !=3D PFID) =
in
xe_gt_sriov_pf_config_set_error_capture_locked() on debug builds, and on
non-debug builds pushes the VF-only
GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY KLV with PFID 0 to GuC.

Both visibility callbacks also omit a check for GuC >=3D 70.85.0 across all
GTs, leaving the attributes exposed on unsupported firmware where writes
fail with -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D9
