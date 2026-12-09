Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4899B606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fegdwgIP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3F6410E647;
	Wed,  9 Dec 2026 10:40:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDC9110E647
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796812796; x=1828348796;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fHatqqdtmtMTQiJUbuaObabS4FhuqbRiwW9IYjyVECo=;
 b=fegdwgIPgoJxQ76UnG6y7Jrj9YxTfQvlABgOMXeC9WzVHydhD6mJ5Qk3
 XVMhEDMKFBqroWxIHTWjEZxF1He0jXgFHQhZeeysBhAPx8PtQGAvSnIRC
 b89e6hrgkVPNL+LJC9mH2FvhaavFNN3wu3G4p1xeI5vz0Nzv0n5OZ2TRT
 C5R892ihHi8HIUrzsYbH+C5k1dZWgCRPj1KOja/kStEvB2I9nQVEybiJ9
 OTojPm5h+s0bZbkqDNM7rSN4hGx6y0Y4WrmKDt6W/y/qzC58KFFGdrlk7
 diJY9Llg4rEMoCq8A8/0ZdeQemXqPJ0OSM9meWusBPmIiH2yWm5nE8eIM w==;
X-CSE-ConnectionGUID: F8y+sXaxRXi6mEo7xzt8og==
X-CSE-MsgGUID: BKA/Sb9+Q8CUNfUUvNDJcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5790256"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5790256"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:39:56 -0800
X-CSE-ConnectionGUID: u0Ko/eySTje4Cr9FFPauxg==
X-CSE-MsgGUID: B/L/X3PmTAqXyJbqv56uOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15012650"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO [10.245.245.60])
 ([10.245.245.60])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:39:53 -0800
Message-ID: <f621e49660fe099bf93a63979f2eb82ec112675f.camel@linux.intel.com>
Subject: Re: [PATCH 2/2] drm/xe: Work around media 52-bit limitation on CRI
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com, 
 matthew.brost@intel.com, umesh.nerlige.ramappa@intel.com, 
 gustavo.sousa@intel.com, matthew.d.roper@intel.com, 
 daniele.ceraolospurio@intel.com, shuicheng.lin@intel.com
Date: Wed, 09 Dec 2026 11:39:51 +0100
In-Reply-To: <20261208203850.236315-6-stuart.summers@intel.com>
References: <20261208203850.236315-4-stuart.summers@intel.com>
 <20261208203850.236315-6-stuart.summers@intel.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-08 at 20:38 +0000, Stuart Summers wrote:
> CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
> above 46 bits this shows up as ATS translation errors and a media
> GuC load failure.
>=20
> The workaround for this is broken into a couple of parts:
> 1) Media is now disabled by default on CRI.
> 2) When media is enabled, implement certain workarounds to
> =C2=A0=C2=A0 ensure compute performance remains optimal and media accesse=
s
> =C2=A0=C2=A0 do not result in the above mentioned translation errors.
>=20
> The first part of the workaround means for the customers who are
> not interested in using media, they can retain the full 52-bit GPA
> range for a broader PCIe installation without worrying about any
> specific limitation to support the media workloads on this device.
>=20
> Additionally, to ensure power is not consumed by media in this
> configuration, a new interface is added between the KMD and the GFSP
> firmware to bring media down into a low power state.
>=20
> The second part of the workaround again is broken down into a few
> parts:
> 1) The whole device is restricted to 46-bit GPA.
> 2) Disable address translation in the media block alone to allow
> =C2=A0=C2=A0 faster translation for compute workloads with PCIe level add=
ress
> =C2=A0=C2=A0 translation enabled while ensuring host accesses beyond 46-b=
its
> =C2=A0=C2=A0 (e.g. coming from another 52-bit supporting device) are stil=
l
> =C2=A0=C2=A0 limited to 46-bits for the CRI media.
>=20
> Media needs every device DMA address to stay within 46 bits. With the
> IOMMU translating device DMA that is guaranteed by the IOVA allocator
> honoring the clamped mask. Without it, DMA addresses are host
> physical
> addresses, so media stays enabled only when the end of the host
> physical address space (iomem_resource.end) fits in 46 bits. This is
> the CPU physical address width rather than the extent of RAM, since
> MMIO and hot-added memory can sit above it. Host memory encryption
> (SME) adds the C-bit above that width to DMA addresses, so disable
> media in that case too.
>=20
> In order to disable address translation for media, a certain register
> programming which is not accessible from the host must be engaged. To
> facilitate this, an additional new interface is added between the KMD
> and the GFSP firmware to do this programming.
>=20
> Media disable persists across power loss but not a bus reset. The
> driver cannot tell an FLR from a bus reset, so it is sent again after
> any PCI reset. Address translation disable is lost on power loss, so
> it is sent again on resume from D3cold and system suspend.
>=20
> HSDES: 14028632488
>=20
> Fixes: 5e0de2dfbc1b ("drm/xe/cri: Add CRI platform definition")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
> =C2=A0drivers/gpu/drm/xe/xe_device.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 10 +
> =C2=A0drivers/gpu/drm/xe/xe_device_wa_oob.rules=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 1 +
> =C2=A0drivers/gpu/drm/xe/xe_pci.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 65 +++++-
> =C2=A0drivers/gpu/drm/xe/xe_pm.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 |=C2=A0=C2=A0 7 +-
> =C2=A0drivers/gpu/drm/xe/xe_sysctrl.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 193
> ++++++++++++++++++
> =C2=A0drivers/gpu/drm/xe/xe_sysctrl.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 2 +
> =C2=A0drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |=C2=A0 35 ++++
> =C2=A0drivers/gpu/drm/xe/xe_sysctrl_types.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 6 +
> =C2=A08 files changed, 316 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_device.c
> b/drivers/gpu/drm/xe/xe_device.c
> index db68ccaad9a1..fc84e7453a82 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1017,6 +1017,12 @@ int xe_device_probe(struct xe_device *xe)
> =C2=A0	if (err)
> =C2=A0		return err;
> =C2=A0
> +	/*
> +	 * Let the System Controller know how media is configured as
> early as
> +	 * the mailbox allows, before any media GT is brought up.
> +	 */
> +	xe_sysctrl_media_probe(xe);
> +
> =C2=A0	err =3D xe_ras_init(xe);
> =C2=A0	if (err)
> =C2=A0		return err;
> @@ -1561,6 +1567,10 @@ int xe_device_resume(struct xe_device *xe,
> bool flr)
> =C2=A0
> =C2=A0	xe_sysctrl_pm_resume(xe);
> =C2=A0
> +	err =3D xe_sysctrl_media_resume(xe, flr);
> +	if (err)
> +		return err;
> +
> =C2=A0	xe_irq_resume(xe);
> =C2=A0
> =C2=A0	for_each_gt(gt, xe, id) {
> diff --git a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> index 300207596893..14308f90938e 100644
> --- a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> +++ b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> @@ -8,3 +8,4 @@
> =C2=A014026779378	PLATFORM(CRESCENTISLAND)
> =C2=A014028586678	PLATFORM(CRESCENTISLAND)
> =C2=A014028434957	PLATFORM(CRESCENTISLAND)
> +14028632488	PLATFORM(CRESCENTISLAND)
> diff --git a/drivers/gpu/drm/xe/xe_pci.c
> b/drivers/gpu/drm/xe/xe_pci.c
> index 339c8af8571c..5ccc1a508636 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -6,7 +6,10 @@
> =C2=A0#include "xe_pci.h"
> =C2=A0
> =C2=A0#include <kunit/static_stub.h>
> +#include <linux/cc_platform.h>
> =C2=A0#include <linux/device/driver.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/iommu.h>
> =C2=A0#include <linux/module.h>
> =C2=A0#include <linux/pci.h>
> =C2=A0#include <linux/pm_runtime.h>
> @@ -804,6 +807,55 @@ static int xe_probe_info_early(struct xe_device
> *xe,
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> +/*
> + * Number of address bits media is able to reach on CRI, where it
> has no
> + * address translation of its own.
> + */
> +#define XE_CRI_MEDIA_ADDR_BITS	46
> +
> +static bool device_iommu_iova_backed(struct device *dev)
> +{
> +	struct iommu_domain *domain =3D iommu_get_domain_for_dev(dev);
> +
> +	return domain && domain->type !=3D IOMMU_DOMAIN_IDENTITY;
> +}
> +
> +/*
> + * Decide whether media can be used on CRI.=C2=A0 Media there cannot
> translate
> + * addresses, so it is only usable if device DMA is guaranteed to
> stay within
> + * XE_CRI_MEDIA_ADDR_BITS.=C2=A0 The IOMMU guarantees that by allocating
> IOVAs
> + * below the device dma mask.=C2=A0 Without it, DMA addresses are host
> physical
> + * addresses, so media is only usable when the host cannot produce
> an address
> + * wider than media can reach.
> + */
> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	u64 host_max_addr =3D iomem_resource.end;
> +
> +	if (device_iommu_iova_backed(xe->drm.dev))
> +		return true;
> +
> +	/*
> +	 * With SME, DMA addresses carry the encryption bit, which
> sits above
> +	 * the CPU physical address width.
> +	 */
> +	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
> +		drm_info(&xe->drm,
> +			 "IOMMU is not translating device DMA and
> host memory encryption is active, media is limited to %u bits\n",
> +			 XE_CRI_MEDIA_ADDR_BITS);
> +		return false;
> +	}
> +
> +	if (host_max_addr <=3D DMA_BIT_MASK(XE_CRI_MEDIA_ADDR_BITS))
> +		return true;
> +
> +	drm_info(&xe->drm,
> +		 "IOMMU is not translating device DMA and the host
> can produce %u bit physical addresses, media is limited to %u\n",
> +		 fls64(host_max_addr), XE_CRI_MEDIA_ADDR_BITS);
> +
> +	return false;
> +}
> +
> =C2=A0/*
> =C2=A0 * Whether the user wants media at all.=C2=A0 The default (-1) leav=
es the
> decision
> =C2=A0 * to the driver.
> @@ -811,7 +863,7 @@ static int xe_probe_info_early(struct xe_device
> *xe,
> =C2=A0static bool media_wanted(struct xe_device *xe)
> =C2=A0{
> =C2=A0	if (xe_modparam.enable_media < 0)
> -		return true;
> +		return !XE_DEVICE_WA(xe, 14028632488);
> =C2=A0
> =C2=A0	return xe_modparam.enable_media;
> =C2=A0}
> @@ -843,9 +895,18 @@ static int xe_info_init_early(struct xe_device
> *xe,
> =C2=A0	xe_wa_process_device_oob(xe);
> =C2=A0
> =C2=A0	xe->info.media_allowed =3D media_wanted(xe) &&
> -		xe_configfs_media_gt_allowed(to_pci_dev(xe-
> >drm.dev));
> +		xe_configfs_media_gt_allowed(to_pci_dev(xe-
> >drm.dev)) &&
> +		(!XE_DEVICE_WA(xe, 14028632488) ||
> cri_media_addressable(xe));
> =C2=A0
> =C2=A0	xe->info.dma_mask_size =3D desc->dma_mask_size;
> +	/*
> +	 * Some device media blocks cannot address beyond 46 bits.
> Clamp the
> +	 * dma_mask_size to reflect this.
> +	 */
> +	if (XE_DEVICE_WA(xe, 14028632488) &&
> xe_device_media_allowed(xe))
> +		xe->info.dma_mask_size =3D min_t(u8, xe-
> >info.dma_mask_size,
> +					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> XE_CRI_MEDIA_ADDR_BITS);
> +
> =C2=A0	xe->info.va_bits =3D desc->va_bits;
> =C2=A0	xe->info.vm_max_level =3D desc->vm_max_level;
> =C2=A0	xe->info.vram_flags =3D desc->vram_flags;
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 19a46f3907fa..678618640076 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -663,9 +663,14 @@ int xe_pm_runtime_resume(struct xe_device *xe)
> =C2=A0
> =C2=A0	xe_i2c_pm_resume(xe, xe->d3cold.allowed);
> =C2=A0
> -	if (xe->d3cold.allowed)
> +	if (xe->d3cold.allowed) {
> =C2=A0		xe_sysctrl_pm_resume(xe);
> =C2=A0
> +		err =3D xe_sysctrl_media_resume(xe, false);
> +		if (err)
> +			goto out;
> +	}
> +
> =C2=A0	xe_display_pm_runtime_resume_early(xe);
> =C2=A0
> =C2=A0	xe_irq_resume(xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c
> b/drivers/gpu/drm/xe/xe_sysctrl.c
> index d362e8156fca..bd2e15efcc4c 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
> @@ -5,9 +5,12 @@
> =C2=A0
> =C2=A0#include <linux/device.h>
> =C2=A0#include <linux/mutex.h>
> +#include <linux/pci.h>
> =C2=A0
> =C2=A0#include <drm/drm_managed.h>
> =C2=A0
> +#include <generated/xe_device_wa_oob.h>
> +
> =C2=A0#include "regs/xe_irq_regs.h"
> =C2=A0#include "regs/xe_sysctrl_regs.h"
> =C2=A0#include "xe_device.h"
> @@ -19,6 +22,7 @@
> =C2=A0#include "xe_sysctrl_mailbox.h"
> =C2=A0#include "xe_sysctrl_mailbox_types.h"
> =C2=A0#include "xe_sysctrl_types.h"
> +#include "xe_wa.h"
> =C2=A0
> =C2=A0/**
> =C2=A0 * DOC: System Controller (sysctrl)
> @@ -37,6 +41,9 @@
> =C2=A0#define XE_SYSCTRL_APP_RESP_BOOTED		BIT(1)
> =C2=A0#define XE_SYSCTRL_APP_RESP_INITIALIZED	BIT(2)
> =C2=A0
> +/* Status flags reported in xe_sysctrl_media_defeature_resp.flags */
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER	0x2
> +
> =C2=A0/*
> =C2=A0 * Known System Controller application identifiers, keyed by
> firmware
> =C2=A0 * application ID.
> @@ -103,6 +110,7 @@ int xe_sysctrl_init(struct xe_device *xe)
> =C2=A0
> =C2=A0	xe->soc_remapper.set_sysctrl_region(xe,
> SYSCTRL_MAILBOX_INDEX);
> =C2=A0	INIT_WORK(&sc->work, xe_sysctrl_work);
> +	sc->has_media_feature_disable =3D true;
> =C2=A0
> =C2=A0	return devm_add_action_or_reset(xe->drm.dev, sysctrl_fini,
> xe);
> =C2=A0}
> @@ -249,3 +257,188 @@ int xe_sysctrl_sdk_api_version(struct xe_device
> *xe, u16 *version)
> =C2=A0
> =C2=A0	return 0;
> =C2=A0}
> +
> +static int sysctrl_media_defeature(struct xe_device *xe, u8 feature)
> +{
> +	struct xe_sysctrl_media_defeature_req req =3D { .feature =3D
> feature };
> +	struct xe_sysctrl_media_defeature_resp resp =3D {};
> +	struct xe_sysctrl_mailbox_command cmd =3D {};
> +	size_t out_len =3D 0;
> +	int ret;
> +
> +	xe_sysctrl_create_command(&cmd, XE_SYSCTRL_GROUP_RUNTIME,
> +				=C2=A0 XE_SYSCTRL_CMD_MEDIA_DEFEATURE,
> +				=C2=A0 &req, sizeof(req), &resp,
> sizeof(resp));
> +
> +	ret =3D xe_sysctrl_send_command(&xe->sc, &cmd, &out_len);
> +	if (ret)
> +		return ret;
> +
> +	if (out_len !=3D sizeof(resp)) {
> +		xe_err(xe, "sysctrl: unexpected media defeature
> response length %zu (expected %zu)\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 out_len, sizeof(resp));
> +		return -EPROTO;
> +	}
> +
> +	if (resp.flags &
> XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER) {
> +		xe_err(xe, "sysctrl: media defeature 0x%02x rejected
> as invalid\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 feature);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/* Check whether the ATS Enable bit is set in the PCI ATS Control
> register */
> +static bool sysctrl_ats_enabled(struct xe_device *xe)
> +{
> +	struct pci_dev *pdev =3D to_pci_dev(xe->drm.dev);
> +	int ats_cap;
> +	u16 ctrl;
> +
> +	ats_cap =3D pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_ATS);
> +	if (!ats_cap)
> +		return false;
> +
> +	if (pci_read_config_word(pdev, ats_cap + PCI_ATS_CTRL,
> &ctrl))
> +		return false;
> +
> +	return ctrl & PCI_ATS_CTRL_ENABLE;
> +}
> +
> +/* Send the media defeature command, logging any failure */
> +static int sysctrl_media_defeature_send(struct xe_device *xe, u8
> feature)
> +{
> +	int ret;
> +
> +	ret =3D sysctrl_media_defeature(xe, feature);
> +	if (ret)
> +		xe_err(xe, "sysctrl: failed to defeature media
> (0x%02x): %pe\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 feature, ERR_PTR(ret));
> +	else
> +		xe_dbg(xe, "sysctrl: media defeature 0x%02x done\n",
> feature);
> +
> +	return ret;
> +}
> +
> +/* Whether this platform needs the media defeature workaround at all
> */
> +static bool sysctrl_media_defeature_needed(struct xe_device *xe)
> +{
> +	return XE_DEVICE_WA(xe, 14028632488) &&
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xe->info.has_soc_remapper_sysctrl =
&&
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xe->info.has_sysctrl &&
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xe->sc.has_media_feature_disable;
> +}
> +
> +/**
> + * xe_sysctrl_media_resume() - Restore the media defeature after
> power loss or reset
> + * @xe: xe device instance
> + * @reset: resuming from a PCI reset
> + *
> + * The media address translation defeature does not survive a power
> loss, so
> + * it must be requested again on resume from D3cold or system
> suspend whenever
> + * media is in use and ATS is enabled.
> + *
> + * The media defeature sent at probe when media is not in use
> survives power
> + * loss but not a secondary bus reset.=C2=A0 A PCI reset with the driver
> bound can
> + * be a secondary bus reset, depending on the reset method, so it is
> requested
> + * again after any PCI reset.
> + *
> + * Return: 0 on success, error code on failure
> + */
> +int xe_sysctrl_media_resume(struct xe_device *xe, bool reset)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return 0;
> +
> +	if (!xe_device_media_allowed(xe)) {
> +		/* Failure only costs power, so don't fail the reset
> over it */
> +		if (reset)
> +			sysctrl_media_defeature_send(xe,
> XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE);
> +		return 0;
> +	}
> +
> +	if (!xe->info.media_verx100 || !sysctrl_ats_enabled(xe))
> +		return 0;
> +
> +	return sysctrl_media_defeature_send(xe,
> XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> +}
> +
> +/*
> + * Drop media from the device.=C2=A0 Only safe during probe, before the
> media GT is
> + * fully brought up.=C2=A0 The dma_mask_size cap derived from the early
> media
> + * decision is left in place, which is harmless since it is only
> more
> + * restrictive than needed.
> + */
> +static void sysctrl_media_drop(struct xe_device *xe)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	xe->info.media_allowed =3D false;
> +
> +	for_each_tile(tile, xe, id) {
> +		if (!tile->media_gt)
> +			continue;
> +
> +		tile->media_gt =3D NULL;
> +		xe->info.gt_count--;
> +	}
> +}
> +
> +/**
> + * xe_sysctrl_media_probe() - Configure media with the System
> Controller at probe
> + * @xe: xe device instance
> + *
> + * The driver and the System Controller must agree on the media
> configuration
> + * before media is used.=C2=A0 When media is in use and ATS is enabled,
> address
> + * translation for media is not supported and must be defeatured.=C2=A0
> When media
> + * has been disabled, via either the enable_media modparam or the
> + * gt_types_allowed configfs attribute, media itself is defeatured
> so it does
> + * not consume power.
> + *
> + * Media cannot be used while the System Controller does not know
> how it is
> + * configured, so if address translation cannot be defeatured, media
> is
> + * defeatured and dropped instead and probe continues without it.=C2=A0
> If that
> + * fails too, the System Controller is assumed not to support these
> requests
> + * and none are sent again.
> + *
> + * This is restricted to platforms that need this workaround and
> must be called
> + * before any media GT is brought up.
> + */
> +void xe_sysctrl_media_probe(struct xe_device *xe)
> +{
> +	bool media_allowed =3D xe_device_media_allowed(xe);
> +	int ret;
> +
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	/*
> +	 * The media GMD_ID is not read when media is not allowed,
> so
> +	 * media_verx100 only tells whether media is fused off when
> it is.
> +	 */
> +	if (media_allowed && !xe->info.media_verx100)
> +		return;
> +
> +	if (media_allowed) {
> +		if (!sysctrl_ats_enabled(xe))
> +			return;
> +
> +		if (!sysctrl_media_defeature_send(xe,
> XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE)) {
> +			xe_dbg(xe, "sysctrl: media address
> translation defeatured\n");
> +			return;
> +		}
> +	}
> +
> +	ret =3D sysctrl_media_defeature_send(xe,
> XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE);
> +	if (ret)
> +		xe->sc.has_media_feature_disable =3D false;
> +	else
> +		xe_dbg(xe, "sysctrl: media defeatured\n");
> +
> +	if (media_allowed) {
> +		sysctrl_media_drop(xe);
> +		xe_err(xe, "sysctrl: media configuration failed,
> continuing without media\n");

Comment from review-prompts/Claude:


 it runs after =C2=A0xe_gt_init_early()=C2=A0 and         =20
xe_tile_init_noalloc()=C2=A0 have already run on the media GT. So the
"before any media GT is brought up" comment is inaccurate.
=C2=A0media_verx100=C2=A0and media_name=C2=A0 stay set, and =C2=A0has_sem64=
=C2=A0 on the primary
GT may already have been cleared.

Also another comment from review-prompts/Claude:
Resume: a failed ATS=E2=80=91disable request at probe drops media, but the =
same
failure on resume fails the whole device resume, including the primary
GT and display.

Thanks,
Thomas



> +	}
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h
> b/drivers/gpu/drm/xe/xe_sysctrl.h
> index c0b6d4330c88..9effa196a41d 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.h
> @@ -18,6 +18,8 @@ static inline struct xe_device *sc_to_xe(struct
> xe_sysctrl *sc)
> =C2=A0
> =C2=A0void xe_sysctrl_event(struct xe_sysctrl *sc);
> =C2=A0int xe_sysctrl_init(struct xe_device *xe);
> +void xe_sysctrl_media_probe(struct xe_device *xe);
> +int xe_sysctrl_media_resume(struct xe_device *xe, bool reset);
> =C2=A0void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
> =C2=A0void xe_sysctrl_pm_resume(struct xe_device *xe);
> =C2=A0bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> index 50b1d9abaf1f..78a2499bcda6 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> @@ -15,11 +15,13 @@
> =C2=A0 *
> =C2=A0 * @XE_SYSCTRL_GROUP_GFSP: GFSP group
> =C2=A0 * @XE_SYSCTRL_GROUP_DIAG: Diag group
> + * @XE_SYSCTRL_GROUP_RUNTIME: Runtime group
> =C2=A0 * @XE_SYSCTRL_GROUP_CORE: Core group
> =C2=A0 */
> =C2=A0enum xe_sysctrl_group {
> =C2=A0	XE_SYSCTRL_GROUP_GFSP			=3D 0x01,
> =C2=A0	XE_SYSCTRL_GROUP_DIAG			=3D 0x02,
> +	XE_SYSCTRL_GROUP_RUNTIME		=3D 0x31,
> =C2=A0	XE_SYSCTRL_GROUP_CORE			=3D 0xFF,
> =C2=A0};
> =C2=A0
> @@ -96,6 +98,39 @@ struct xe_sysctrl_diag_ras_err_inj_req {
> =C2=A0	u32 params;
> =C2=A0} __packed;
> =C2=A0
> +/**
> + * enum xe_sysctrl_runtime_cmd - Commands supported by Runtime group
> + *
> + * @XE_SYSCTRL_CMD_MEDIA_DEFEATURE: Disable feature in media
> + */
> +enum xe_sysctrl_runtime_cmd {
> +	XE_SYSCTRL_CMD_MEDIA_DEFEATURE		=3D 0x11,
> +};
> +
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE	0x01
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE	0x02
> +
> +/**
> + * struct xe_sysctrl_media_defeature_req - Media defeature request
> + *
> + * @feature: Media feature to defeature, one of
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE or
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE
> + */
> +struct xe_sysctrl_media_defeature_req {
> +	u8 feature;
> +} __packed;
> +
> +/**
> + * struct xe_sysctrl_media_defeature_resp - Media defeature response
> + *
> + * @flags: Firmware status flags, 0x2 (INVALID_PARAMETER) if
> @feature in the
> + *	request was not recognized
> + */
> +struct xe_sysctrl_media_defeature_resp {
> +	u32 flags;
> +} __packed;
> +
> =C2=A0/**
> =C2=A0 * struct xe_sysctrl_app_status_req - Get application status reques=
t
> =C2=A0 *
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_types.h
> b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> index 605bdc62e0bf..1b44308b18b7 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> @@ -75,6 +75,12 @@ struct xe_sysctrl {
> =C2=A0	/** @event_lock: Mutex protecting pending events */
> =C2=A0	struct mutex event_lock;
> =C2=A0
> +	/**
> +	 * @has_media_feature_disable: The System Controller accepts
> media
> +	 * defeature requests. Cleared only if they all fail at
> probe.
> +	 */
> +	bool has_media_feature_disable;
> +
> =C2=A0	/** @debugfs: Debugfs entries */
> =C2=A0	struct {
> =C2=A0		/** @debugfs.root: Root debugfs directory */
