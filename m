Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CEC606A330
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 01:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cep//BTD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 218F310F76C;
	Tue,  8 Dec 2026 01:23:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BE4410F76C;
 Tue,  8 Dec 2026 01:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796693029; x=1828229029;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=NvRlfXLHwjKPt7dW4QfyJG0OLGC8rSnYs5B1XVjtKP0=;
 b=Cep//BTDBI/cqjmCnFY91QbqokgQQoRr0ukeA6uvKFhQ9TEtBgsm9jzj
 PRwVEaf5JA2FromgNSHhMgGFqtj+Z8Gl8JzHONoNDo8kLPxNshVjRtxeZ
 nJQvnebJm6Q2g6JVgSrC5jZPSF/ZYD8tZTPtS1UMD/URNfIUVGf+pLCyT
 +M6+slLqhFZo1pri+YTNoYno3UqCVqQvniDCzh3AUUL2hIhamCPF51cYM
 mAI0TM1fzLroKmShw+sSS2du6MEcUwPORUnRLHEloPeb7htJl73WEKM8j
 oibsets9WY4sQA5aph2PyLZD4pbN9zg1tOZXqT7mKIzJ/7E/yDe9h4Ocu Q==;
X-CSE-ConnectionGUID: SxeZD1HEQhSFHLvGDpySWw==
X-CSE-MsgGUID: KNHotMc3T4e5qVjP8fiQgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5563456"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5563456"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:23:49 -0800
X-CSE-ConnectionGUID: pYIJWc2+QlmS4ltq65cKSA==
X-CSE-MsgGUID: u4QzJCc+QhOtLLSaF5jK9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15317220"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:23:49 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:23:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:23:48 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.35) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:23:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mL1f0MkQFeiVH9gola/kx8SHLmlEdC5IF1sLWt1oWDtN9yThcUTU4gVf6zt3zoRbNj2ZllHxEHm5WGIucY9eE0gEa0W0bVEez9Zv+qBySszeu6DhUxjIxv7xfYTedyBku+2+15QpQFpCaZmIzh0it6OQyX4AIwV2Jz3PYITn4ETwGzIrnyjqyuZwxBdwA7LJH+2LAQx/rg698bkULaWesHFPpMbfKQGoEr63qLAJhZysdBSPMi0Kq58WcTZwd2+GwUgXviXPUs7LYyuQ8HFP9Puzw3b5qYCJwXAWWEtKc3NGpuLuteXP0ymaixKl5/crpRM1Upn/BL1Vl2T3EyjOvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NvRlfXLHwjKPt7dW4QfyJG0OLGC8rSnYs5B1XVjtKP0=;
 b=O5pmIsVReDZhjaiVPEq2LSCsHu6s5BQlrLpCJXNcz3rEKICk5J23aHFtiZV5VgKNiwTTqYrxlyqT1TF7nDO8KVhFGV+7CIL36w9UOiB298rZ5Dfn43W13aOz8Uum9DFjd9xe1+Fr7yUyfLgv7g7KqllPUGahnbuZtKaT6UMpdBYzxX78G+eGEJb6nJOqEH+CHhy+zS1frNFKEI11iTY1NjaXEpZ62XY7DIgt0a5VafsJtr69ySeiSrKdSgZb8ccupxjcbYdK2pPnH/ei8glr/ZA1hSIREizKgJmhb/Dy3WQXCtYy/p0EzVQPnexwwZAPu+b4QPuiI3iC1vI688WDIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB7411.namprd11.prod.outlook.com (2603:10b6:8:150::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 01:23:45 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:23:45 +0000
Date: Mon, 7 Dec 2026 20:23:42 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Vinod Govindapillai <vinod.govindapillai@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <jouni.hogander@intel.com>
Subject: Re: [PATCH v2] drm/xe/pm: update the platforms supported for PM PME
Message-ID: <axdcHtVpLGD47tai@intel.com>
References: <20261203212055.413342-1-vinod.govindapillai@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203212055.413342-1-vinod.govindapillai@intel.com>
X-ClientProxiedBy: SJ0PR03CA0225.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::20) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB7411:EE_
X-MS-Office365-Filtering-Correlation-Id: c8015075-57f2-4ba7-f535-08df54c9e72e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: trz5G0n7Ak1yFpBKMuR80SPvR7tflxOKwLCCZFG/imiTkm/siI5RAS+9qfkFLk96iGa+VuQ/S4xlP509vO6UirJ7qEwLMIeOhzaBmzhNI0gAe/PiQ5aKLP7+r8OBopkPSbHPlCu/1jluMFqO2vP5RugR6vdVbqyRkD/tKlO/0qECNLb3oHuObtOBShgG7dqoYibsawZv0GSoixm+rD56XbdjxfPLCM93ddzArS0z/2QM7mwEVo98RpbEtE1B1xBgS1SUn2v8oi1zvgBaqHvyuv+1/61VsLfLS3f/RMPAm/Ca2FQdX63L81UE4g63TqdGc33BsnWFnLva10up0MHl8MO+DbitjctjvwvVNGmxqcEi3y+Cd2nDR5i2yxk2ZDoUTxd0bVIQPy8fUlxo3ITg39r0P+QRDjayrlE+FNDkwntP8EKKn6iEHsI3r+g0QJun8kyJ39gbCDbjC0E5VTnLUZhPkftGl+ZTYIVH8pgvcmo30tKKgEJkPndso4A7hBLz2g/AOjaJaZLqvvEfLVCHRXA36zC+FVMXV+veNJKc/MJwtztcCH8lfR+2eFuTuBbI/J7AzrKJsWj2RSe8K9YGmY9X8Qjh0nYe1XrHnAEr+J3UfLWEoYwNYNCOSuV9Q4PTKdis+2sWVZo6p+N6QjueOM2T3ZOspdhW6TW+D8S4V4g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MbsFbIIEaBmKVQp+fjUVJupiE5PvhGu6//kLh1509AbouNm4FkIUGNGHlE9j?=
 =?us-ascii?Q?1HONNqGUGKTWww51d5x4MZ3IBBVfFf1jpBX/4VhDvgAmeFTUR+KU4ZbT4uXN?=
 =?us-ascii?Q?eTTu8sBMl8I2XdK7ThOMpQcoM9roe2BqfKXKG7/YROZ1k7uWK/V0wudLlt1V?=
 =?us-ascii?Q?ParqLxVLOBXLhYxh6H0bERHPls87RR/mavyAPA2QuR4+W6+vA4kcgBEv/d+3?=
 =?us-ascii?Q?CrTVzEuCGmgnhPxpaArNOORz2zBMWfqHzUK4kKRfwrTdu7mZ+AKGy4+DudvZ?=
 =?us-ascii?Q?yTJ/ll77qD8KnKYFIF9mGj6CV1OAGASgfJXaCh4obA0Edk8s6rtFj4RnIRoK?=
 =?us-ascii?Q?K87meyaCHK3Yt5Z/iPRu7H03Dlx2WLmq5JuGhv7dZhMLjq4zJQ+umDVMilZL?=
 =?us-ascii?Q?0d+L45zcP7yfd+mzIoLNW91N5LcNlXSUWFbv8d4lIStAUi8EDe0c4zkHaVIH?=
 =?us-ascii?Q?gEGNoxsWkfJaPd65Dl0BaB2qM1a1QwyEoyszdIplj5xySWWWceAYKTwUA4Y7?=
 =?us-ascii?Q?lf+pzYyGesMugHV5PB0LNsttv2UWzAzFuwpDIlS6t7BOSf/3EwGPCM7SjGGg?=
 =?us-ascii?Q?ZY+fz0ERqfkjRcp1J4cKXCI23/XewG5jOPhLi4ATmoG5pxMPOhKrvKuMb3I0?=
 =?us-ascii?Q?SWQW4yhlVDZb/7Qvfmregx1k2rk27yeDuB7bU8KqOh7ArBUMMXj0NaFzE5xG?=
 =?us-ascii?Q?NkKa7kD7GjADCSHZN1CA0e9H0souQM11viDJwjd4fYgUt9khA/qBF27Z0NMO?=
 =?us-ascii?Q?mJvY3hZOtQU97lco4U68izq10zWnb8HIeR9aFqhzShe78yv17eZt9kdg2Hnw?=
 =?us-ascii?Q?9IXmPNVOjaQ3OW4ym8B4NG1XaPRL9ZiuRxq6rZQAdF53Y1BFflWDVxHcyui7?=
 =?us-ascii?Q?faPtRbW6hpVdlprznMyYJq278L4en6h57iza3jkLGzpRmnoikWtChCIarowd?=
 =?us-ascii?Q?CCkigfqurooF6HbBK8JWAu5p4TPPDymLLILueTrjCZE5kmGr0vo9kPUGHoq9?=
 =?us-ascii?Q?F8DL+rBJhnZgcFhARsqun5UeoS55rDpjJYIfgz9Hk1sBW6SEtnaFInv2hXr5?=
 =?us-ascii?Q?cPekg2jJMmDgGmp1skhbcDPHs6+xjK03gi3Q/Q1JZzSctgTcwB2LQthww6nT?=
 =?us-ascii?Q?y8Rl8P3QyoJYuXt99bD4HCDVySJBQh5NZz3OR5r0aVqks6+T2/ZkEcPoC8zf?=
 =?us-ascii?Q?gEzBhkdU8N9G9hNB3Kp78NHri7/Sxvoo0IADms7ov+lcenaFLgyMei6/uYfl?=
 =?us-ascii?Q?FtLsCcsP1NGOq7cZI2cswPyVzLqqRSaYxu5UuCDF4di1pMyOu5IjkGizt5Ze?=
 =?us-ascii?Q?Zzo3rnXCovdGKhjRlPD0uNYek0y1CxeJ3Xu65ONPDkDoAi4j8rTttOb/KEvn?=
 =?us-ascii?Q?IvtMT5tUG84LMzO22q/qZvrUdOSDCjdOGiJQVgwLS3EJaTIL6eNNmFYj2Q9G?=
 =?us-ascii?Q?alSW6ubPj/WQHRUlk3z9mKdCYZEqJIGQZ/XqbXsJT2VhPErft0F5mSHNct/R?=
 =?us-ascii?Q?9bM7TG1d5Alo08q7gYBIQlCOUHy9XTKpIWWEhXWFhL56rJ7n4nn0sLo9oLfz?=
 =?us-ascii?Q?S/EynsTd9Dh8em+ZS520IWKey41B56GvrLEoMu0zHAnu48U7SictIiQmXwgD?=
 =?us-ascii?Q?vwBrznHHV7AaCd5RTQjeDXHUS6xSQic3WzgWh8PP95hB+cEMaOfONukzeze1?=
 =?us-ascii?Q?K2ypurBlrd7fs41wqhU4xIeqx6cGYr0LTPVDWidbQ6J40dztIuwrEc30arAj?=
 =?us-ascii?Q?lP8eiWRELw=3D=3D?=
X-Exchange-RoutingPolicyChecked: GWUjzgWZU4uvwiygKrq60g+Sfkrs5s4Kjetz5aaeP+Pofcru36+y588HDeFQKJvar9zvRcjOmpHCoGl+kK0+LOf+H7VrvW8mQNYdJEfF0lUCrxyjiokG8eOmHvkdNPbxHjBXdtxGZuCYAa38CyDeQzQtjr4wMUHq0MoZMBYLFohSMOnR0rIuaAOiP0zD1hFImJNkxQUPdVKeIF8wFSkvq4W5fUDqj98js9GmEh2Jripjz0MqyD3yMeIEzgdzhjlbA10tqrBpKujpQvkV9pE7yFPVjYHCOrGKzjhUBqZcp1OHbDa9KLQ52ZMS8PZpS7dOsP0LpMerqzLr1I5OB5UKyQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c8015075-57f2-4ba7-f535-08df54c9e72e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:23:45.6897 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6rg5lT+Xk98TWOMZfhtTsUbBOAHjAMZBOx6mw7s6OjzuNs2jS69oA8tCgRAz9Jg9n/EDFPdvzIdFJOPjQw3fnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7411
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:20:55PM +0200, Vinod Govindapillai wrote:
> PM PME is supported from NVL-S onwards as per the power management
> capabilities regiter's platform support information. At the same
> time DGFX versions are excluded from the list. So update the flag
> which tracks PM PME support based on this.
> 
> v2: use info.has_pm_pme (Rodrigo)
> 
> Bspec: 52979, 68970
> Fixes: 41dae8ac5a3e ("drm/xe/pm: introduce PM PME support")
> Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

pushing soon

> ---
>  drivers/gpu/drm/xe/xe_device_types.h | 2 ++
>  drivers/gpu/drm/xe/xe_pci.c          | 3 +++
>  drivers/gpu/drm/xe/xe_pci_types.h    | 1 +
>  drivers/gpu/drm/xe/xe_pm.c           | 4 +---
>  4 files changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index e4e2fba44c8e..17bd965cceb8 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -203,6 +203,8 @@ struct xe_device {
>  		u8 has_mert:1;
>  		/** @info.has_page_reclaim_hw_assist: Device supports page reclamation feature */
>  		u8 has_page_reclaim_hw_assist:1;
> +		/** @info.has_pm_pme: Device supports PM PME */
> +		u8 has_pm_pme:1;
>  		/** @info.has_pre_prod_wa: Pre-production workarounds still present in driver */
>  		u8 has_pre_prod_wa:1;
>  		/** @info.has_pxp: Device has PXP support */
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index a741eed070f3..5cba2a7f9843 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -471,6 +471,7 @@ static const struct xe_device_desc nvls_desc = {
>  	.dma_mask_size = 46,
>  	.has_display = true,
>  	.has_flat_ccs = 1,
> +	.has_pm_pme = true,
>  	.has_pre_prod_wa = 1,
>  	.has_sriov = true,
>  	.has_pxp = true,
> @@ -516,6 +517,7 @@ static const struct xe_device_desc nvlp_desc = {
>  	.has_display = true,
>  	.has_flat_ccs = 1,
>  	.has_page_reclaim_hw_assist = true,
> +	.has_pm_pme = true,
>  	.has_pre_prod_wa = true,
>  	.has_pxp = true,
>  	.has_sriov = true,
> @@ -830,6 +832,7 @@ static int xe_info_init_early(struct xe_device *xe,
>  	xe->info.has_llc = desc->has_llc;
>  	xe->info.has_mert = desc->has_mert;
>  	xe->info.has_page_reclaim_hw_assist = desc->has_page_reclaim_hw_assist;
> +	xe->info.has_pm_pme = desc->has_pm_pme;
>  	xe->info.has_pre_prod_wa = desc->has_pre_prod_wa;
>  	xe->info.has_pt_mirror = desc->has_pt_mirror;
>  	xe->info.has_pxp = desc->has_pxp;
> diff --git a/drivers/gpu/drm/xe/xe_pci_types.h b/drivers/gpu/drm/xe/xe_pci_types.h
> index 177b963bfc5a..1fafd77dc1ba 100644
> --- a/drivers/gpu/drm/xe/xe_pci_types.h
> +++ b/drivers/gpu/drm/xe/xe_pci_types.h
> @@ -56,6 +56,7 @@ struct xe_device_desc {
>  	u8 has_mbx_thermal_info:1;
>  	u8 has_mert:1;
>  	u8 has_page_reclaim_hw_assist:1;
> +	u8 has_pm_pme:1;
>  	u8 has_pre_prod_wa:1;
>  	u8 has_pt_mirror:1;
>  	u8 has_pxp:1;
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index f73f68bd449b..4854cc3f966f 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -78,8 +78,6 @@
>   * management (RPS).
>   */
>  
> -#define HAS_PM_PME_SUPPORT(xe) (GRAPHICS_VERx100(xe) >= 3500)
> -
>  #ifdef CONFIG_LOCKDEP
>  static struct lockdep_map xe_pm_runtime_d3cold_map = {
>  	.name = "xe_rpm_d3cold_map"
> @@ -316,7 +314,7 @@ static bool xe_pm_pci_pme_capable(struct xe_device *xe)
>  {
>  	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>  
> -	return HAS_PM_PME_SUPPORT(xe) ?
> +	return xe->info.has_pm_pme ?
>  		pci_pme_capable(pdev, PCI_D3hot) : false;
>  }
>  
> -- 
> 2.43.0
> 
