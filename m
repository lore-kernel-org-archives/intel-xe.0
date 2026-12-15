Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA13606A33D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 21:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mTHTuPmK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05744112352;
	Tue, 15 Dec 2026 21:59:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEB59112352
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 21:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797371979; x=1828907979;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=xJYY/2nWGh+ri1Q/LL/sH05ozouVEy7XgjEgZr7A/LM=;
 b=mTHTuPmK9Hyends/8SSeloMiRgzjDXteT7WBW9Cg6SS7CyZFt0QXJSbR
 vRKaVQskPx2wSmV7Ccl/kGJqv4RM69vTvke7At+bWknyel0pgRrWWPFS1
 D6rEww+Ai2ZND62WniDyU/I0kgVfB+aoeOMaKG5BTuchn+l/aw2tboCKC
 OeHDdWRYiBKy/LSriArurDhwQqtj+zQRayEgZT+T0d3rjvpsdpSdJmDND
 5TmQAy5o0C7jcHHotm+qSMDfKr1rmc8GlllZ4GOG2TSYngDPbhcMsV2uM
 s8ZIBjYx8it1LX3Ra6KnfjQWmV6x9qjw8BFZkryAy4jfrErPnw55Usz3m w==;
X-CSE-ConnectionGUID: ylzndb/zSrWUYEskYyaY6A==
X-CSE-MsgGUID: nWFUZhseQwy9nhK4KHu2pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6483443"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6483443"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:59:38 -0800
X-CSE-ConnectionGUID: pDY+aJ9VQG2oVjtPjQHQlQ==
X-CSE-MsgGUID: zwfxWQjPTmelS26RxVKEnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17088288"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:59:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:59:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:59:37 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.21) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:59:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+x/A5J1nCT3jaFpl71gYswRH9lefuOB3vN7q4xcj1RLai+CEMvMGRZb2j1fu8EtlmWiX7Nxk5IKQGdrf6ebDodX0ej437xTVjUjt/Tx0u05JpuJ3cyvepZFhEtGPHQivDLJR6d6bNn2fX+B+CxwPGArrjU/nNjAn70HVI4v14ztBqCRtc+UfOULYDxPz3YHxkuFtkCQGtEm+vvzn3hcIvIIpIex6IKEiBlGA9m4Tn3Mjo7tux/3K262gIv+EIrf10EpPUXYfXXbuiEbltAvQefo0SfCJG6hLS7AGJZLeWgrnEa0QCan+7CtjwxCWm2oc75qM/lttz4iyWMHScIv7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJYY/2nWGh+ri1Q/LL/sH05ozouVEy7XgjEgZr7A/LM=;
 b=b4wPZAvlbMMcGVx4K+0mpfxfY5Ot9gvsNQUeUfV4n6K9pSruGXpR6+mtIZuibQMTE6oAPPe+Ivf+KzT/3TgygVHYQrNbrUbgw/R2QfFRgG8pljoliNk0UlnKLCet4kT7arQ9hxbvDLLVUnsAzIm4iW/9inVA0V7A/btLqtUbArxr/sXY1gYsvzAVdyauq2Wng8trVwgBMiJlahYcxiXJVkBCA9VyrTljaP45UotH3e8eNZkb+ltEN9bzUaOtvrVpJT0tVG1NGjfD9NhMhFzFyPwsgdwvJJr5UWVyy7oEB4VYVexF9q5lYeL/29V59sTtYPPYODPeeDkhnfVfP5RV5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by PH3PPFE80710477.namprd11.prod.outlook.com (2603:10b6:518:1::d5a) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 21:59:27 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:59:27 +0000
Date: Tue, 15 Dec 2026 13:59:24 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <alan.previn.teres.alexis@intel.com>,
 <fei.yang@intel.com>, <anoop.c.vijay@intel.com>, <riana.tauro@intel.com>
Subject: Re: [PATCH 1/2] drm/xe: Only set up media interrupts on the primary
 GT when media exists
Message-ID: <20261215215924.GA6134@mdroper-desk1>
References: <20261215195855.43321-4-stuart.summers@intel.com>
 <20261215195855.43321-5-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215195855.43321-5-stuart.summers@intel.com>
X-ClientProxiedBy: BY3PR10CA0027.namprd10.prod.outlook.com
 (2603:10b6:a03:255::32) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|PH3PPFE80710477:EE_
X-MS-Office365-Filtering-Correlation-Id: 313e0ff6-3e1a-4410-f100-08df5af6af88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261022113327099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: DeVkMWiA2G64UCTPtaIjES3ojuShpCj+rlP+ABXkg6KdZdRKuKmx0GUWjVN60db3W0fBjutFilvAXzaEP2Fw4Yy2zP5OwGTM66NlILsXfO0KCz6aNeD1HwPf+VSCZ3SRM1vCPZ7wfoe/jye0lD/6xNscKeF+ZVC5G64clX83koolPB22YZtk9TFmK9Is2cchhKFn73dlk9KF86I3zPTTIc+KVnmSGXKsGuytxM9zKQUjY9C5YtxNHVngS48nUa3BynmC6lYqoKDor+5/tsjSzzzQfDY753THBy4eEkYhP2ImMTFpCPUbAHT44BP81HG0ICWtFKIoAyHepyeD5NtqFRCSoFdBn9xAxBFK5kw3ckAyKOPMXMI2M0xXA4h29zrFXcMmsUv5nPngZ8xXHDqpiOCYCnWAz89w7/l5huPw+zAnnwHKmbgPdD9eyOnKGrC31VYG7HUKXLPrzrU3JQBRFou0TkRzej6YZlAQQV6gQrAy0gt02RtqQiWTGONLCsFIGWAxX8Sv7ktoHzUFv7bPF+n8lGluBumPePoKR8BFchd/OwwPkc7Is4EOOv6dBaNZk4ZI0lcLH7s1LmBal7XuMNcNJq7MmDx9WK26KzaFw1DpuwSPxZsisvqGSmAByXetZ1GvI3MjjvghWv2Or60XQQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261022113327099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OACO7epK5auMHBrwt8P6YXkIJpbI3OClWqgLvkNKGMPB5poA9NoPLAht+ST4?=
 =?us-ascii?Q?p7hYlQWvRmq3+BcD7SuPlrnoQiH7fzPSyU/La4oNFyP0PommwTZuWVEjjXi7?=
 =?us-ascii?Q?dp7YB8YkKFM4hhZipArTTB7ozn+nhphSpMEIYiqBi98UpD1Ah0o3glYEChkr?=
 =?us-ascii?Q?Nv8szP4mVZ9extaphmXcmJkPF7EZd3FECBhcskD7l/voTdX7Tpbyx6v1Rw6Y?=
 =?us-ascii?Q?U58X/CXEAGL3AJf4/VMbd93mHmZIKJm1QHraUlpmrx3zDkdoUHF+E0wcvlM4?=
 =?us-ascii?Q?6VCWtoSNRJ/2SN4jSfFMqlUnWPLN7xoTfpYdwMmfipX5PrLbJ9rsfzDgi0V6?=
 =?us-ascii?Q?SAzSo7bQYAg3VwdUFHYk+lCD9h+22vL8ojbCFSnkRn4cVGI5PUTey0clJ6oU?=
 =?us-ascii?Q?vXCeFrN0jRndOhgmFLnsD282izOODATwUAu5cy+VRD2oBeJLcZA/l8EWNxo1?=
 =?us-ascii?Q?5zYRy5/ZC03aILaiTIe8/xZ4P1svMHixNoan+kPmYoURikAk3DdWVyevB6D7?=
 =?us-ascii?Q?zkfSqHoY6UiQhCBkdml4pSVKFMsxLnsv97F5i89U7Th5rn1MrSVZr9HiNreY?=
 =?us-ascii?Q?vqfufc2YNDXvzJ0FEelIlEB/3hnXS+Dmr/NFZhV4YSZv4dUpFKmg7ahhG6RY?=
 =?us-ascii?Q?OvB5iLWdLcmbeHqSyWPpMJvoOF/L/P9ytCojziFWtczu++HkomzNgZRS0EMY?=
 =?us-ascii?Q?kniKd8jCueqh1plMzMpwiybCXsgUXfsHCBZyVimdWqqN89O3+JZaW56PSDpV?=
 =?us-ascii?Q?ydo08cZfNLrVKaQcaKMPwOk5Tq6jRScotFRxrBgt78ljsxZ2FIsmq6gzss3S?=
 =?us-ascii?Q?euVzOz+XB4vFrZuig1VYquhRYvYWd1o1rxaZhs8YbX7olifvL73VbXb9OPnv?=
 =?us-ascii?Q?ezZGXi49X0X8ZZ1lbqDqIrbGXxq4ckSSQfVpOQ9wyytioVdReXSMfHz43AJ+?=
 =?us-ascii?Q?zXBwVuBVLOe1rd5ALQJr75LNSUU2W8u8o2OI2lY7efFLjgOex48+K5oKqAUJ?=
 =?us-ascii?Q?VzDVQOZhq15RyJL3p1KwYBUZIn2MthvACQW6E2qGIxMyV/gMYMNqlAidtkIt?=
 =?us-ascii?Q?secAx474gLFiV1Dn2PZ7pEDErV50M3Jq/95rSR9kFKBdPU9jIsoHMiF5taEj?=
 =?us-ascii?Q?YUY1LwSdk5PUBeRd3ggGpxwjocF2aL0rTYMyB6AjgAcHOmDKd2ICjO8ReG8O?=
 =?us-ascii?Q?XbvUgLF4wh7Fet4ny9NyfB0yd5PxGOfsXQmytgL6iurRmdQDbom4NvrLbV6o?=
 =?us-ascii?Q?JVNqluNmFehwnQq1qhRIzKwLIEpf+iMfWDkKcrRhrNEcZl1nxQ9o9bAD3evd?=
 =?us-ascii?Q?EMRzU2x1TrtOhNHHBzVnAq39nre33viTMNtJO2/9wXKZfOGYPWpxovvKDKuJ?=
 =?us-ascii?Q?l6Of8UC8QOL0oojw1DfG+wI/O2GfRED8Iquig+rZu8boI5zzGtgmjgIlVuN+?=
 =?us-ascii?Q?KDAV642mq3Ex8fZppD50pn4DK3XvWrcB4UBnsDnvPLRRGBFdaT/lmyFgOGKe?=
 =?us-ascii?Q?KHWTVQ+kWez6fl51qNRXeOc3xRWIrX7BjJdYQDzQA+PHuOPapUETkWeXY7VB?=
 =?us-ascii?Q?fnfP3PDGKdsqbIoMbzmA5GJQSybH4nVA95nkSI2z3QsTSo1uK/1yi5iLYqIT?=
 =?us-ascii?Q?oSS8Xw1hQTWAi/g7iqlylB7MlXO3lxtGE4Urg+CmDUkFfM38XlxngIvpLgP3?=
 =?us-ascii?Q?CAprdTNTteN097kAOswO28as6s+sxgP+NTpRtVONmHoDQ3ey96eCN0nuirKD?=
 =?us-ascii?Q?ySJaw4Vnvej1m/AUy8INSZJTI90HSNA=3D?=
X-Exchange-RoutingPolicyChecked: XBX1oPFzvFB5zy1Qhppm2UxFY68//v3B6u+IZzglGXYNmu0DrQxF8fRGOCMRqlIQJVZYX74sAx1PvFD69afkbGuz+zUZE7TNZK0x/etbdyQ9KUWUHNMoXNg2exx3r3zGpJ21QrRgINh+wzJUhl/rc+drRXbUBndpP7zOILPDOXesOPk2jlvcf5rF9lLDES6CiJEjxG6EH0Gz4sG5AldH+QdUHnZx8bFD3EMX/CwMwPRisoz+gmsQVqcb07UsaASknHQZo7biCrH34HhPeJ7L6G1PHOkbM2MNOhNYE04NTAMLN9TeeCHKGDLu1Edhl1sOzYrSQAzy3y0itpyhq/eSuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 313e0ff6-3e1a-4410-f100-08df5af6af88
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:59:26.8828 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mSj01+0BpnoTQywpLf8RzLZKKlPT6HzdJTDOD6/UXh7sKi0bK7yRryNCfvv4zXAvmPVW+GsKxU7FKYDLN98jZAwY0CeSpmaH2w+YMQYuTgw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFE80710477
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:58:56PM +0000, Stuart Summers wrote:
> Media can be disabled with configfs which causes the media version
> to show 0. This media version is checked when setting up the interrupts
> for platforms that integrate the media into the primary GT.
> 
> Split the HECI/GSCFI (which sit on the primary GT) out and add an
> explicit non-zero media GMDID check here.
> 
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

Reviewed-by: Matt Roper <matthew.d.roper@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_irq.c | 26 ++++++++++++++++----------
>  1 file changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
> index 187140965e93..5d7c98e2cf7a 100644
> --- a/drivers/gpu/drm/xe/xe_irq.c
> +++ b/drivers/gpu/drm/xe/xe_irq.c
> @@ -211,7 +211,11 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
>  			xe_mmio_write32(mmio, CCS2_CCS3_INTR_MASK, val);
>  	}
>  
> -	if (xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13) {
> +	/*
> +	 * Media engines are on the primary GT before Xe_LPM+.  MEDIA_VER is 0
> +	 * when there is no media at all, including when it is disabled.
> +	 */
> +	if (xe_gt_is_media_type(gt) || (MEDIA_VER(xe) && MEDIA_VER(xe) < 13)) {
>  		u32 vcs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_DECODE);
>  		u32 vecs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_ENHANCE);
>  		u32 other_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_OTHER);
> @@ -247,16 +251,7 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
>  		if (other_fuse_mask) {
>  			gsc_mask = common_mask | GSC_ER_COMPLETE;
>  			heci_mask = GSC_IRQ_INTF(1);
> -		} else if (xe->info.has_heci_gscfi) {
> -			gsc_mask = GSC_IRQ_INTF(1);
> -		}
> -
> -		if (gsc_mask) {
> -			xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
> -			xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
>  		}
> -		if (heci_mask)
> -			xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
>  
>  		if (xe_pxp_is_supported(xe)) {
>  			u32 kcr_mask = KCR_PXP_STATE_TERMINATED_INTERRUPT |
> @@ -267,6 +262,17 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
>  			xe_mmio_write32(mmio, CRYPTO_RSVD_INTR_MASK, ~(kcr_mask << 16));
>  		}
>  	}
> +
> +	/* HECI GSCFI is on the primary GT, even on platforms without media */
> +	if (!gsc_mask && xe_gt_is_main_type(gt) && xe->info.has_heci_gscfi)
> +		gsc_mask = GSC_IRQ_INTF(1);
> +
> +	if (gsc_mask) {
> +		xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
> +		xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
> +	}
> +	if (heci_mask)
> +		xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
>  }
>  
>  static u32
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
