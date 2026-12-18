Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533B8606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 16:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SrC9Htd/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A3FB10E739;
	Fri, 18 Dec 2026 16:37:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8C9510E739
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797611871; x=1829147871;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=mqy0w9n07CtJqSQ+TOd1gr6VemPsTj2fjoQo6OJAU/s=;
 b=SrC9Htd/u/IOmU4a2/Im9ehVcRe8vIL+2wN4OYdefoNUbfI5r3Zv+JkA
 C+34zIzjjaO32NgQ8eVVsBcCsRftxAnSHsn6pTNhysfWEx571jeJ8bdmP
 kOcDBxeRO74zUlf+Cuwp9nRG0yArL34FSGj9qSeL6ssbK+Osc9gBIg7rq
 v2+HqUsb3EWx8w5+ZHg1+mvuHm14hWVD5K1RpwbSaoeQdXLwWAY67OBDU
 psLc3L8gFFmByVxvQ77kW3bm/mjyWPk8A3UqsBRknun14EWPKeMsrlSl1
 6NgryMwMcjLqcERRYEbXRD+kgOekZxZ3fsZb0wo+jibgFmqYyNOCOegGF g==;
X-CSE-ConnectionGUID: 2R+lgZYaRhiz99B+9kaBog==
X-CSE-MsgGUID: s8kS1ib4Q52qw6KHzVF/bw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6697784"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6697784"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:37:51 -0800
X-CSE-ConnectionGUID: 7RyHRNVnQB+vfJVLvkQOeQ==
X-CSE-MsgGUID: HvDeHlIBSEqyCGpQEk4bwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19767874"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:37:49 -0800
Message-ID: <8795be2c-16f6-4256-af3d-6bdf11abd183@linux.intel.com>
Date: Fri, 18 Dec 2026 17:37:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] Add support for VGPU profiles
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on BMG, with the series applied on top of drm-tip
(7.4.0-rc7):

  - profiles_import: append, replace (O_TRUNC) and delete-all, with
    valid blobs and blobs with every kind of malformed or invalid
    content, checking that errors are reported by close() and that
    nothing is imported on failure
  - profiles_info and provisioning_mode: listing, selecting a profile,
    switching back to auto/custom, the EBUSY cases while VFs from a
    profile are enabled, and replacing/deleting profiles in use
  - enabling and disabling VFs using a profile, checking that the
    provisioned values match the profile and that the mode returns to
    auto after VFs are disabled

Tested-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

On 12/8/2026 11:07 AM, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
>
> The VGPU profile is a predefined configuration of the PF and VFs,
> which declares how the SR-IOV capable device can be partitioned to
> meet the expected performance of the specific workloads. Instead of
> tweaking each VF resource and scheduling parameter separately, the
> administrator can just select the profile, and the PF driver will
> provision the PF and VFs using the profile and enable as many VFs
> as the profile defines.
>
> The profiles are not hardcoded in the driver. They are imported from
> a binary blob, encoded as KLVs, as almost all parameters are already
> defined as GuC VF config KLVs. The blob format is versioned and a
> single blob can describe profiles for many devices. For now, the blob
> can be imported using the debugfs:
>
> 	# cat profiles.bin > /sys/kernel/debug/dri/0000:03:00.0/sriov/profiles_import
>
> The available profiles are listed, and can be selected, using the new
> provisioning_mode debugfs file, together with the existing auto and
> custom provisioning modes:
>
> 	# cat /sys/kernel/debug/dri/0000:03:00.0/sriov/provisioning_mode
> 	[auto] custom VGPU_1 VGPU_2
> 	# echo VGPU_2 > /sys/kernel/debug/dri/0000:03:00.0/sriov/provisioning_mode
>
> Selecting the profile disables any enabled VFs, unless any of them is
> assigned, provisions the PF and VFs using the profile and enables the
> VFs. Once the VFs are disabled, the mode changes back to auto.
>
> The blob format and the profile import are documented in the new
> Documentation/gpu/xe/xe_sriov_profiles.rst, and the import is covered
> by the KUnit tests.
>
> A follow-up series will allow to provide the profiles using configfs
> and to select them using sysfs, so it will also work on production
> systems without debugfs.
>
> v1 -> v2:
>   - update kernel-doc of xe_sriov_pf_unprovision_vfs() and
>     xe_sriov_pf_reprovision_default() to mention the profile mode (Sashiko)
>   - set the profile mode only after successful provisioning and always
>     fall back to the auto mode on failure (Sashiko)
>   - don't allow switching to the auto mode while VFs are being enabled,
>     as it would release just provisioned VFs resources (Sashiko)
>   - don't mix goto with scoped_guard() in xe_pci_sriov_reconfigure() (Sashiko)
>   - comment that the locking is the same as in sriov_numvfs_store() (Sashiko)
>   - validate the profile also when it is skipped due to the max_vfs
>     limit (Sashiko)
>   - don't import anything if any write fails (Sashiko)
>   - don't import on release if the file was never flushed, like after
>     a failed open() (Sashiko)
>   - check that profiles over the max_vfs limit are still validated, and
>     that too long description is rejected (Sashiko)
>
> Michal Wajdeczko (11):
>    drm/xe/pf: Introduce VGPU Profile
>    drm/xe/pf: Show VGPU profiles details in debugfs
>    drm/xe/pf: Add new provisioning mode
>    drm/xe/pf: Enumerate provisioning modes
>    drm/xe/pf: Provision VFs using VGPU profile
>    drm/xe/pf: Reconfigure VFs using VGPU profile
>    drm/xe/pf: Define VGPU profile KLVs
>    drm/xe/guc: Update KLV helpers with driver KLVs
>    drm/xe/pf: Prepare to import VGPU Profiles
>    drm/xe/pf: Import VGPU profiles using debugfs
>    drm/xe/pf: Allow to select VGPU profile using debugfs
>
> Piotr Piórkowski (1):
>    drm/xe/kunit: Test VGPU profiles import
>
>   Documentation/gpu/xe/index.rst                |   1 +
>   Documentation/gpu/xe/xe_sriov_profiles.rst    |  26 +
>   drivers/gpu/drm/xe/Makefile                   |   1 +
>   drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h   |  48 +-
>   .../drm/xe/tests/xe_guc_klv_helpers_kunit.c   |  19 +
>   .../drm/xe/tests/xe_sriov_pf_profiles_kunit.c | 968 ++++++++++++++++++
>   drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |  90 +-
>   drivers/gpu/drm/xe/xe_pci_sriov.c             | 102 ++
>   drivers/gpu/drm/xe/xe_pci_sriov.h             |   8 +
>   drivers/gpu/drm/xe/xe_sriov_pf.c              |   5 +
>   drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c      | 308 ++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_helpers.h      |  14 +
>   drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     | 916 +++++++++++++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |  34 +
>   .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |  76 ++
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 299 +++++-
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |   2 +
>   .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |   8 +
>   drivers/gpu/drm/xe/xe_sriov_pf_types.h        |   4 +
>   19 files changed, 2893 insertions(+), 36 deletions(-)
>   create mode 100644 Documentation/gpu/xe/xe_sriov_profiles.rst
>   create mode 100644 drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
>   create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
>   create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
>   create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
>
