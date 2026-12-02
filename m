Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D95606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U/stBbIJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09E0B11257F;
	Wed,  2 Dec 2026 22:29:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC7F310E694
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 22:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796250552; x=1827786552;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=pWRNdrbSIl93F4IraBrGox4WSD5mZQHVFz+ERxNv5vA=;
 b=U/stBbIJMqY32cheSgBcTTRcossjZJ0AJB+7MXte1n1sBTM9rxmFg421
 ZJlzDXzNI1Mego093U7BijkGsoQ7H3wtf7Q7/m/agLgcG9f7tT0Esobmd
 mBDcVNyif3PHTpCEG86ELeHj2DoU2rvMRAgMmBPA2dLbBdRW0RjKX3/4/
 xcjhvMdwwxvmCAc8VDPc4BDurzb2DV60wOHHsZrKWyFkVH1z4TOuHiTAu
 0V1NYJNmkCdbMCjw423htPAKD4KxulwLSTENm3+UOV0FftBsZ6oIMhkvt
 q71G/8OqWU74hHOlmKl5Nxv5S0a0QxeXHCiRWzlaD4Pi1H+izA+w2lb/s g==;
X-CSE-ConnectionGUID: B5lLKezOR920fx6dgSysKQ==
X-CSE-MsgGUID: sFFznJqCTuexoGb0XGWwJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5207290"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5207290"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:29:12 -0800
X-CSE-ConnectionGUID: ep6zxBF0RySApgagk1Lg4A==
X-CSE-MsgGUID: dzgxdh04SNKt8TPhPeZR2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15621528"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:29:13 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:29:11 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:29:11 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:29:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZpIZtruiWt18TjPPf7goG0T0vjh99QH7+9xmFA642GugQ85jLg7hwM/h+gcQWALJo6t3NNOc0UUWTHdQ/GbGIC0xEwWLIp7AeF6qgG73c2nawMrzVYNn0rkyft3AIWbah07g4LYDlprevkwUmafYfmMvx6gSrgnitawwNu5KHItBJrg2v7crsTRQojgosg/zh4ZAKD4UfWC0fIjvMWfbwBMuPVcWu81f0XoPl5UnmeM8R0mRxyOsQFsG7rnpfh53XD0zenwNvA3vIRLrMVJMMK5IZ22QEHTzHs34G1abXPzKynSiEtvKxAuu1A9Y55bngmQC+KMqWWk9HUV4hvyiYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pWRNdrbSIl93F4IraBrGox4WSD5mZQHVFz+ERxNv5vA=;
 b=BGefrTLKm6vaKqxDRIdW3Sf4juBJjYfq/jyd9bXOI1eA48ILiTGlqIuioPiKrygf0qiygOZ5KkBr1Vqjzz2xTyW+jiB24Z6Z4nZsA1UqmUjatEqXoIe7wycH1PqDpvVaUDxBKrea1neNo8yvtDvMrTS+elzjLX9wbCEuWpcJ09XjOK7zB6HIZ/glxFiggyi2dyVOHAVu6JXz2usOeU2BXTMcLwJjoS9qn+YjgVm00Ippd2G67f9HDyAcW0hz1kqf0EyEsCEbubIvIlhaYBM/bkgMK1afNxiTc9r34opoZ41/jKl3uRSxSCMHCvxzfyyUTDbL78YqTuayMik9JZQZLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CH9PR11MB9903.namprd11.prod.outlook.com (2603:10b6:610:341::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:29:09 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:29:09 +0000
Date: Wed, 2 Dec 2026 17:29:06 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <soham.purkait@intel.com>
Subject: Re: [PATCH v9 01/11] drm/xe/hwmon: Rename has_fan_control to has_fan
Message-ID: <axCbsguCm_GNz7pL@intel.com>
References: <20261202195221.1862825-1-karthik.poosa@intel.com>
 <20261202195221.1862825-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202195221.1862825-2-karthik.poosa@intel.com>
X-ClientProxiedBy: SJ0PR03CA0127.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::12) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CH9PR11MB9903:EE_
X-MS-Office365-Filtering-Correlation-Id: 13c2246b-451e-4534-04ea-08df50c3aedc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|261028144727099003|56012099006|261021123027099003|261102123227099003|261026140227099003|261022115727099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|10067099003|261009223027099003|4143699003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: WogYanzrmh/sLCliB9cTZ4pHJXaqro4eEuZL1Rph95mQfev1Gp0AYsZBiKGhy/87InbXz46MfC/Tap3G0E1f/SV1LgJbEqF2Pc/6ujfkRVNbP1FNvu2mgHJ4gjji1sBr2Ai5PF0pQmI5DDK2dq7w1wEl7Retbq3uVodagTe5IBlGuRXALv/ZiBDc29pqGGsLNwEE5ligV+Yh93uEbUMiULiCCbeecoEa0xbcvl0TDhLk6WzL2vbnB62qm7Bve9OA05z0VEbnJlJQ5tvW8YSDLZlSxYlvvRn9hxiGOpz+VIjb6zwgLGEOI7vjblefhoBSYoVUfmu2I6VOK/9SityAY/6k0tLUybQfvll11HvZRCLk8lWCvWzNIogSbbERegC0vxw6emAmobYeAcA0i4Bf9bFoPIZo6yNPGutvs0AW5NL8oie8eU7eYhzD82oWty3qsq9LvgbZmOjIrvLXdi2QmD70a/hPdzfCPqpgmosekIkPc+gvcEK2E9xX/COYMqd6XO1DZqJD9NWNN3Oax5z2XjYNBM1FbOloQP+TTwYKEgDAbt03Sbwtj5h6oEFzfgZ44NvcNkDkf4AaQp/Nj6yg3FzWNR6tJvup7ikiBMqQU2MROwyM8qJ/V3ChXOQPDW+IxYkFfKFs0QAv+e6PZy87dkSZot4r9uqd8VMXkXq4MqU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(261028144727099003)(56012099006)(261021123027099003)(261102123227099003)(261026140227099003)(261022115727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZFjQvMjQluBhwMC064c0DtDKxcgSjA2uDtps2vrf9v1Cene5NLpcVpC3HOud?=
 =?us-ascii?Q?sZ42l6szrcE8TBohusP7/LturdujADxsxBGqBIsvcQOWZPCFM4p9UWv69dNl?=
 =?us-ascii?Q?RizDJCwcboF4DMlJnxTJl/dnpM8s4vYHmmln6hCy5h52KzmvuuqJ9JoMSbGh?=
 =?us-ascii?Q?ImExrY5OY1u/7iaIud9+osCv/r9/55/pArVgbUPI4gqo3y6LZHDDEBJeON+l?=
 =?us-ascii?Q?t74iSFqo1DHUwEYEBkhcXEgMvPmPoex7gdIGvA+g9CUWOU6f17oB0c1/l/ff?=
 =?us-ascii?Q?cN9J6AAUMXR31wQ9DKeJzRF1+qNLKcImN82fbLjH6NFKaJ21ecOEIJMSH9WG?=
 =?us-ascii?Q?2V6zTMI+15UMTsgT1bZiy/yGXShWhwHCDPnZ5PJIuAeUvKvPDhvaXCRjck8b?=
 =?us-ascii?Q?MX3Zr7W2oL4bV9wqVWCxiIueU6ncov3d5FFIj5i+MwgdrecAUp5sFATpKTcn?=
 =?us-ascii?Q?6DbPYlZQEDB81fxQsNJkPUtGCw8XHkF/zw+st9iHUDAIuuAQGtplvnlsg/JC?=
 =?us-ascii?Q?CWI27Oy+TWEps8Pz9e7ieV+wb2PeErYCHM/S+oypTOKAuaKSvlMmAcSEW2Hx?=
 =?us-ascii?Q?FB8TlmjVLTxNl23/ZrAS8gtgoz1R0I1AWRuqjeODu7lE0bfbzPcarbXqsxSk?=
 =?us-ascii?Q?X7XCpbS0HMMpJ8GsbC6bGGMHbcrNMb0xNciYMB6FrtD6WuJ/6A+JreRCaT93?=
 =?us-ascii?Q?whEynLmI4Ra0GEcuOdIr+Xj5Oi6JokKCQsK3zvVMk3ddh+Xu2b3+RKUg6nSp?=
 =?us-ascii?Q?WOaS6gkjLNzfZdw7T3kU+eR0pd3LAUWil1UfUylS+msDSgdJ1jMvlr2qvjTb?=
 =?us-ascii?Q?apI5lCqUAsxQBcUvYPRheaGc+cifwLj22q3fcmfeaMUyR5zxgkVyDSmuv5Hj?=
 =?us-ascii?Q?flh04kEQQQFTdn2NV1QPKrMtfbL7ERqsWXq3+NOx78B/rrAd3GoDAW2tYcX5?=
 =?us-ascii?Q?NdSVWcnW8oqyHtHuwuehk4pcRRuXpiZ+AxNUPMdxeIlT8bPCF54e2a34kWZ5?=
 =?us-ascii?Q?mCEhOwh8qoN9G7MG3uJhnihPYC2HjQfhmVCKV+QVlXaCiLpJIsJmA1ftHNwI?=
 =?us-ascii?Q?el2IXlGZd4HmIlmJiylYOWj81BIfwXwKBdKkkm+sMeq9KMrylB5eUL9BhIYc?=
 =?us-ascii?Q?EwasU+5mblavmbB8gIkeE+eu1U4YSryqlxfE/cq5JE4VPFl2E13t1pR9w30r?=
 =?us-ascii?Q?DuWs98N9ErEp+1JpgX0ofyKtqRM5WrA/hMKUPJbs9NmdPge9NwtnVAXXrLOM?=
 =?us-ascii?Q?uvALrgYHzNL/5zl65o7dUiwXOUrycTGLUTVojPV7uMTV0VGRGf3mw0V3oYJh?=
 =?us-ascii?Q?/tJz8HKpS2rZY0vCNRDfrl6ZdzZFTt8RPQiXG8muPppvijkIp5WfRs2GfMtr?=
 =?us-ascii?Q?6QV4+jjpTRdI4EhXsRto/uMHJucwD/13aTbGSvgsayKMy9GTGHyEPbB+q9tb?=
 =?us-ascii?Q?fRS/cpcxm98b/je83w6t7zREiFbJtPrGn0apPJ6Ma38eSxZSj+xEdK9qo717?=
 =?us-ascii?Q?s0QzGnojUw8OIdTCqMdYgmVGoEcNfxFnsCHYlygyjBRK3NXNPG0pI0iINBgi?=
 =?us-ascii?Q?qfMtQHbAJJA6fT9DI/rsaD7dGGZP8xjc1wMp+BBLkrTfINueuy8lPvcYlnco?=
 =?us-ascii?Q?9yX3aCnhoh5ICMUSpVRIKRBI6SEXDg7REqjVrE4xuDgt3/COuhQjB2xv4bdl?=
 =?us-ascii?Q?k79JbnZHkqVjrM6Tj0zYf3H7GzburR6gojrOnWJId4oeH2ajPfEp8JKzrfy5?=
 =?us-ascii?Q?FugMmJiXpw=3D=3D?=
X-Exchange-RoutingPolicyChecked: iEcl9TG8a2yjfwd+Fcjclz0Vxnhsq68F/BxAE9Fq14rqzijISEFEnixl+tLM7vzbsyi2gyfJGjXatM6pPAtt+CkdE9OmU8NGGmg5ASFvFlTKW8KdwW6a7D658i/vH5s5lbTBVp7k7QndUOKsUtWnyF2gd+c8MWw+S7JzhU2slOSlFQHB8J5MOdMGFpwOOsNx3JQPRUS08LZllDQGNWV9Okh2IE2iDi7zSiYcKoXA2nEgbWQJuOhOBKsjPRz7p++e8AwLpDZqcuwRmscN3wWC73IcCc3MWjpnrztigWZe7p8dbcl6HusnT/o74PrgWimOEg6MnkgKfjpCpIF7ZMHt4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 13c2246b-451e-4534-04ea-08df50c3aedc
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:29:09.5248 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bawnyD0QtH69aZfXAkS7jCTdT2ISjNaj6Lg/o97a2BnL8JDj0wiphl7riay9+R5Uf9QTBGP7hCpeYQVo6ibTWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB9903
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:22:11AM +0530, Karthik Poosa wrote:
> The existing has_fan_control flag currently indicates that the device has
> a fan and is used to expose the corresponding hwmon fanX_input attribute.
> It does not specifically indicate support for controlling the fan.
> 
> Rename has_fan_control to has_fan to reflect its actual purpose and avoid
> conflating fan presence with fan control capability.
> 
> The has_fan_control flag will be added in later patches where fan
> control support is introduced.
> 
> No functional change.
> 
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_device_types.h | 4 ++--
>  drivers/gpu/drm/xe/xe_hwmon.c        | 2 +-
>  drivers/gpu/drm/xe/xe_pci.c          | 6 +++---
>  drivers/gpu/drm/xe/xe_pci_types.h    | 2 +-
>  4 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index e38bc28404ff..30ee2248f7fb 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -175,8 +175,8 @@ struct xe_device {
>  		u8 has_driver_cper:1;
>  		/** @info.has_drm_ras: Device supports drm_ras (Reliability, Availability, Serviceability) */
>  		u8 has_drm_ras:1;
> -		/** @info.has_fan_control: Device supports fan control */
> -		u8 has_fan_control:1;
> +		/** @info.has_fan: Device supports fan */
> +		u8 has_fan:1;
>  		/** @info.has_fixed_vram_channels: Device has fixed VRAM temperature channels */
>  		u8 has_fixed_vram_channels:1;
>  		/** @info.has_flat_ccs: Whether flat CCS metadata is used */
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 717845b7e6a1..2ff294f43259 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -1634,7 +1634,7 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>  {
>  	u32 uval = 0;
>  
> -	if (!hwmon->xe->info.has_fan_control)
> +	if (!hwmon->xe->info.has_fan)
>  		return 0;
>  
>  	switch (attr) {
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index abf0ef80fcb8..2c0ac48c8eeb 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -373,7 +373,7 @@ static const struct xe_device_desc dg2_desc = {
>  
>  	DG2_FEATURES,
>  	.has_display = true,
> -	.has_fan_control = true,
> +	.has_fan = true,
>  	.has_mbx_power_limits = false,
>  };
>  
> @@ -430,7 +430,7 @@ static const struct xe_device_desc bmg_desc = {
>  	PLATFORM(BATTLEMAGE),
>  	.dma_mask_size = 46,
>  	.has_display = true,
> -	.has_fan_control = true,
> +	.has_fan = true,
>  	.has_fixed_vram_channels = true,
>  	.has_flat_ccs = 1,
>  	.has_mbx_power_limits = true,
> @@ -825,7 +825,7 @@ static int xe_info_init_early(struct xe_device *xe,
>  	xe->info.has_device_uid = desc->has_device_uid;
>  	xe->info.has_driver_cper = desc->has_driver_cper;
>  	xe->info.has_drm_ras = desc->has_drm_ras;
> -	xe->info.has_fan_control = desc->has_fan_control;
> +	xe->info.has_fan = desc->has_fan;
>  	xe->info.has_fixed_vram_channels = desc->has_fixed_vram_channels;
>  	/* runtime fusing may force flat_ccs to disabled later */
>  	xe->info.has_flat_ccs = desc->has_flat_ccs;
> diff --git a/drivers/gpu/drm/xe/xe_pci_types.h b/drivers/gpu/drm/xe/xe_pci_types.h
> index 177b963bfc5a..aab3812db1ae 100644
> --- a/drivers/gpu/drm/xe/xe_pci_types.h
> +++ b/drivers/gpu/drm/xe/xe_pci_types.h
> @@ -44,7 +44,7 @@ struct xe_device_desc {
>  	u8 has_device_uid:1;
>  	u8 has_driver_cper:1;
>  	u8 has_drm_ras:1;
> -	u8 has_fan_control:1;
> +	u8 has_fan:1;
>  	u8 has_fixed_vram_channels:1;
>  	u8 has_flat_ccs:1;
>  	u8 has_gsc_nvm:1;
> -- 
> 2.34.1
> 
