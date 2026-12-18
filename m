Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F49606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=imwAKUqX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 191E310E0B1;
	Fri, 18 Dec 2026 16:10:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06C9F10E64A
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797610201; x=1829146201;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=7yo1ySrJlVUN3IUBFXQQD9VmiogxzNX0EPmrs7Q0nuY=;
 b=imwAKUqXq96+BOy+cdOS9h0Vdrr6Vo0adjzHHnqXofcHV5MEIEqIMbL8
 9nv7ZXY9Bk2mNQ/PZHzo9/77ua6ON52SSVGYdRzjutbS5bSmeBGZpNCFp
 dlSO9FnA7SQ4+QNwZlQBTH/ibTqF+psikUSoeSRICKSKoEO/AIw1hZieP
 yk31wUyJak0pqdvZ6YKomtVjWCLVHCvCRayMfi+bI9A/W0cbcVU8VcV/a
 w40ILGgjsEEEatnu18Cw7SwiY1Y7SbL5lUftUZvr72fonhLj3Rm4sviBQ
 FffzEHmtdcBdUxIAAe4HKeLZu7QFEXE9P4UEeGDXYdKW/Qq0fkmtaL+JM g==;
X-CSE-ConnectionGUID: PmYCmswYQGqXcyQCX0kRgg==
X-CSE-MsgGUID: qQZbsfchSNiXjJiqqbCySA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6780178"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6780178"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:10:00 -0800
X-CSE-ConnectionGUID: 0rGbdHVLQ/eP06JAZVPOzg==
X-CSE-MsgGUID: kQCDUYjOTVSpOK0VJgFUBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17962241"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:09:57 -0800
Message-ID: <4da2a5ea-6125-458c-b4b0-74ce019f8aa2@linux.intel.com>
Date: Fri, 18 Dec 2026 17:09:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/12] drm/xe/pf: Define VGPU profile KLVs
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-8-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-8-piotr.piorkowski@intel.com>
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

LGTM,

Reviewed-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

On 12/8/2026 11:07 AM, Piórkowski, Piotr wrote:
> From: Michal Wajdeczko <michal.wajdeczko@intel.com>
>
> The VGPU profile defines set of configuration settings for the PF
> and VFs. We want to store those settings as the stream of KLVs as
> most of these settings are already defined as GuC VF config KLVs.
>
> Since the VGPU profiles blob is an ABI between the driver and the
> tools generating it, define also a blob format version, to be able
> to detect incompatible changes, and a list of the PF PCI device IDs
> for which a profile is applicable, so a single blob can describe
> profiles for a whole family of devices.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h | 48 ++++++++++++++++++++-
>   1 file changed, 47 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h b/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
> index 3b557e56892a5..c58ebb700f24d 100644
> --- a/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
> +++ b/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
> @@ -11,12 +11,40 @@
>   /**
>    * DOC: Xe Driver KLVs
>    *
> - * The Xe driver uses the following keys from the `GuC Reserved KLVs`_ range:
> + * The Xe driver uses the following keys from the GuC Reserved KLVs range,
> + * starting from GUC_KLV_RESERVED_RANGE_START:
>    *
>    * _`MIGRATION_KLV_DEVICE_DEVID_KEY` :
>    *      PCI device ID of the migrated VF.
>    * _`MIGRATION_KLV_DEVICE_REVID_KEY` :
>    *      PCI device revision ID of the migrated VF.
> + *
> + * _`XE_KLV_VGPU_PROFILE_KEY` :
> + *      Device VGPU profile KLV group key.
> + * _`XE_KLV_VGPU_NAME_ID_KEY` :
> + *      Device VGPU profile identifier string KLV key.
> + *      The name identifier shall be sequence of up to 15 digits, underscores,
> + *      lowercase and uppercase Latin letters (without the spaces).
> + * _`XE_KLV_VGPU_NUM_VFS_KEY` :
> + *      Number of VFs supported by the VGPU profile (at least 1), but not more
> + *      than the number of VFs supported by the device.
> + * _`XE_KLV_VGPU_DESCRIPTION_KEY` :
> + *      Device VGPU profile description string KLV key.
> + *      The description shall be up to 255 printable ASCII characters.
> + * _`XE_KLV_VGPU_PF_CONFIG_KEY` :
> + *      Physical Function (PF) VGPU configuration KLV group key.
> + * _`XE_KLV_VGPU_VF_CONFIG_KEY` :
> + *      Virtual Functions (VF) VGPU configuration KLV group key.
> + *      It contains the GuC VF configuration KLVs, where GUC_KLV_VF_CFG_GGTT_SIZE
> + *      is the GGTT size on each tile and GUC_KLV_VF_CFG_LMEM_SIZE is the total
> + *      VRAM size, split evenly between tiles.
> + * _`XE_KLV_VGPU_BLOB_VERSION_KEY` :
> + *      Version of the VGPU profiles blob format, with the major version in
> + *      bits 31:16 and the minor version in bits 15:0.
> + * _`XE_KLV_VGPU_DEVIDS_KEY` :
> + *      PCI device IDs of the PF for which the VGPU profile is applicable,
> + *      one per dword (1 to 64), with the device ID in bits 15:0 and bits
> + *      31:16 reserved (must be zero).
>    */
>   
>   #define MIGRATION_KLV_DEVICE_DEVID_KEY		0xf001u
> @@ -24,4 +52,22 @@
>   #define MIGRATION_KLV_DEVICE_REVID_KEY		0xf002u
>   #define MIGRATION_KLV_DEVICE_REVID_LEN		1u
>   
> +#define XE_KLV_VGPU_PROFILE_KEY			0xf0c0u
> +#define XE_KLV_VGPU_NAME_ID_KEY			0xf0c1u
> +#define XE_KLV_VGPU_NAME_ID_MAX_LEN		4u /* 4 dwords = max 15 chars + \0 */
> +#define XE_KLV_VGPU_NUM_VFS_KEY			0xf0c2u
> +#define XE_KLV_VGPU_NUM_VFS_LEN			1u
> +#define XE_KLV_VGPU_DESCRIPTION_KEY		0xf0c3u
> +#define XE_KLV_VGPU_DESCRIPTION_MAX_LEN		64u /* 64 dwords = max 255 chars + \0 */
> +#define XE_KLV_VGPU_PF_CONFIG_KEY		0xf0c4u
> +#define XE_KLV_VGPU_VF_CONFIG_KEY		0xf0c5u
> +#define XE_KLV_VGPU_BLOB_VERSION_KEY		0xf0c6u
> +#define XE_KLV_VGPU_BLOB_VERSION_LEN		1u
> +#define   XE_KLV_VGPU_BLOB_VERSION_MAJOR	(0xffffu << 16)
> +#define   XE_KLV_VGPU_BLOB_VERSION_MINOR	(0xffffu << 0)
> +#define XE_KLV_VGPU_DEVIDS_KEY			0xf0c7u
> +#define XE_KLV_VGPU_DEVIDS_MAX_LEN		64u
> +#define   XE_KLV_VGPU_DEVIDS_DEVID		(0xffffu << 0)
> +#define   XE_KLV_VGPU_DEVIDS_MBZ		(0xffffu << 16)
> +
>   #endif
