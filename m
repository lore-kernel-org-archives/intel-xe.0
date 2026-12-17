Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68268606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EALjedKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FC8A10F0D3;
	Thu, 17 Dec 2026 22:08:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C066B10F0EF
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797545278; x=1829081278;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=DI/WOYH1D8TVlsvEMuUZEhO4B2RfGVBjvWCwO3XD8n0=;
 b=EALjedKmojALbIIoErZEZe5EbMMqmKc2tKFNZqpwNkehTO+Odrt8fRNm
 8ZWj0JpHCDWre2DVAe2UU9h0JpY7eS1G1LRoqAIp84mXI3debQs6eTllp
 wp7xG/YSFAhVtajOaVbd6KJUNzkplbD/HbT6dAWM+DGgxE1ihoLfArQPu
 9s/Ea2wAZ/oZo5lvbrHNkEnyhl0YbsVqxxXnq+MuNXxrO29LHghu0/c7l
 kewMXod8TfJNM+9jzEU4xOQlVpz16lTvDe5OnEdG85qhp9lIIHB+6PxJy
 guyRT+eLdnlHxuMDCRA9IvRO3evtOpC9ekRYcOkyFUIwWUQMgjKG0vFPZ A==;
X-CSE-ConnectionGUID: e5n5Fp7WSberVgfOFJpw6A==
X-CSE-MsgGUID: ngkr+eZHTCquu0FKr9GfIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6605966"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6605966"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:07:57 -0800
X-CSE-ConnectionGUID: /qW5p8+LT8imgBXBUQDFWA==
X-CSE-MsgGUID: SjN82+69Qi+QnRlTwgLF1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18327598"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:07:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:07:56 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:07:56 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.32)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:07:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MovBJwJMalSuk6D3TdjEWr8U9f2U9H83xQk5nYruKj96Ux2lCVofP7UOI35VRdp9I2e3ovo2lgKI2IflpTWYYfHEGsfHeg1rZ+0s65uAXo06z/aCn/maxAABMFOFrlZ4rg8nrcNm4Dl6WKJoWRIRR2FCJImZZnggnDIe6T2qxg7r74b8My9rimsQ0h+AUd6VhQjDL4KmxUN0E1ijXE3vYlbX9y26YhBHuvm/ToDAeFCLaySxbRYjk7B1mcLyjlVRPbH4iwewUB71jM5StiRrL8ILFm6L/2qkMmUvbwltdXwptgOGY9Xvn9I0RcedqER/95FMDq07ZzLT4Ir3KR68bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DI/WOYH1D8TVlsvEMuUZEhO4B2RfGVBjvWCwO3XD8n0=;
 b=e/GRP7t9kOeM9uYANheCcOIusinEaaAd7EcuIJNMdi1FXreuI3isIVZFtkpXsQTfQ57CrV0xO+/4zZZa4ksdrhtI0VA4pK+9+woGgB3NIdS1xHx41Lj7oa55+J6jnRERSxRd3kAmgj+Z1KH1Unzd/Ntbh7g2bWvVeHZHaEGHtL1woDVyLPbm/qQEhcVxz2UuPzvrDW+rpsRoZsglId9rDSKBCvnaXg8ihQ8CLZTgntkE8S8MtWWuWtcXaQCQhnIM7YqjxaTOZYbyCHggUxdoyBeZB4cGI+fNZmHUrZZ/CPIyQ5IELvXYnmzbteNxrAs5fHcTRIRyzaKujUDpnr0F5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM3PPFC3F0DB79B.namprd11.prod.outlook.com (2603:10b6:f:fc00::f4a)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 22:07:54 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:07:54 +0000
Date: Thu, 17 Dec 2026 17:07:51 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Restore min_freq/max_freq to defaults on zero
 write
Message-ID: <ayRdN4o1N7KimUrR@intel.com>
References: <20261217020640.215468-2-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217020640.215468-2-vinay.belgaumkar@intel.com>
X-ClientProxiedBy: SJ2P220CA0012.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5da::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM3PPFC3F0DB79B:EE_
X-MS-Office365-Filtering-Correlation-Id: 252117c7-56fb-40d1-1eb0-08df5c8a32f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|260925021311599003|261102123227099003|260925022911599003|261021121427099003|260925021911599003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|11063799006|56012099006|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: +BRcetx/3/6lQOQkOJb15br8ZWhbdOgD5lNBVmZMYnDaep2nc1VT7h4a/cbtt3bRuvC4TRwlV1I050rjCVvHJ2Iv7hHzJ3lrVHv32arEkN8GLJ8dcbSu178mmbOsCGbKf+ogN7fNa+MVmdPcEBNRCiSVhU4fbDko4upHREN0axbl9wgO8esKMq2+m7/9IUSpNuP+tJiEX1C45qTyyU97R42+/CL3lTJwnYQN7Fvtzs+7wWHtyjraZD7H4dBN4QMXU+EoKWeCtjvpVuGZmuMip2hzOq91/zTnsA9BWB+okhumE3301i9HKSXCbdNFd+R4s/Mkq1o7him3uhP2qEQPlzdDF5w1wZaVmyn+cKmLwb7+1lhQfiZC8dthIaSnQzgAm5ME88ZEf5E3vZREHfClrVhus2ZE5yKdDaR8ZoDLLeNZ24S48r1M1xONfyjO5z9i4CqF7zVXzGrQlONR8gCfuOetore+y45vDhc0tp6qwdkY4R5QhEV1oz9R/CJ1omYcqw0GZM5l2Kig1zwIvnXMpzctcg5k1lSwmxfS0coT4VrviwOktX/eNJHkOeuw0GTy2tHO8DITetKFXArRz9+LFTryqndAwEGpBndVZv26P7tZGs/bCfMW727ChzY4RfZzo4XEBzbfOTbMt87Ahbg8khZMU+Ppc3CWysSCslJQj7I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(260925021311599003)(261102123227099003)(260925022911599003)(261021121427099003)(260925021911599003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(11063799006)(56012099006)(6133799003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2i/nUrlDiApi3eNwnSvzBprhP704ucmZWBp7qpZNe/LqpLMFw1dQ/ZLtwUdk?=
 =?us-ascii?Q?GJf7yD3k+S2LIDS6MSsJrxgmz2GJKln2XVopt6lmDczaVoqcf5A195Idi1PV?=
 =?us-ascii?Q?hsmPncHr5T+lKPWgkSmRvKDAcPlKUdG7OAQLucx+np3VZDnbHd9a6WMvS+An?=
 =?us-ascii?Q?76fXH48MXIS2xz4FgNQlHDWQKliLJ49UYbRCQzjHZvJEKdaGNALO9KiCBRHD?=
 =?us-ascii?Q?Q1dGm0SEbqbiqUiN34rpxyvbCse8ubo6RViB7A8uFoQpcrQC38cahhFozaKE?=
 =?us-ascii?Q?kZ7bjCJ7DBEW7WccsQqn9O8W9jxN+zp7p8QOnn1o+em7YmSRdZK0DLRYAyrJ?=
 =?us-ascii?Q?yynzwChwAlzexNReBIa4pjvhkQOFbym0mISzWqDeiVY1Dl/f9oE2zBot2rJU?=
 =?us-ascii?Q?0UAT298Ia7vD6k77CxPAUo2SamyXwU2HsbNGKFFZVRa/RIJPlwlld4rUW5BE?=
 =?us-ascii?Q?v8T7edKup6JF4UCkx0X4JUSMhY5za/4mPHWArJXHxnQ82H0hePgG1xhLX73P?=
 =?us-ascii?Q?hWFU6juTnCR7utQGhl00o75V5pX9P4rzdg/qHR+rmUdQPOWomyhwj1EvHiGh?=
 =?us-ascii?Q?2wLRWEhvWoqB0fQLLarkttTepnlhqepN6RceRuOyZsde8Iv9qb33GO/lZo/3?=
 =?us-ascii?Q?uxzHa/GBA6jRfqzPqLTouHCq0zhuqUAmtWPyfFQ3xsWxmH3XnOX/2mrdquQH?=
 =?us-ascii?Q?bCYqCjjrIoiOzq1/iZKzhdynr3AoLZJWuLMLiB8wS8InWT2ZsnetoErsG+dM?=
 =?us-ascii?Q?/YcenlU/jg+wCwcsDOTvnoAUIFfAdS1vO0nPnBn186K9+hbWNVzwr8in0MOO?=
 =?us-ascii?Q?cV2APnhZz6R6qPFgCtZZHsUJI0JHmnz9/SFAOKGUi2rHh/Y4IUV9q1Oagz2L?=
 =?us-ascii?Q?Q30PNR7xl9bHdSRsXOrsx9ekWjRMmiTFFy49+tv6lVlXu2VnRcYito3WFdbL?=
 =?us-ascii?Q?uM0ofhkhZoxYGntsfJU7gXTR0gTj+OJdmrth12IvnJmd3xjpot9QPj6WhvHo?=
 =?us-ascii?Q?ZCc3DGkRS+dc7Cc+Y4mBLwjSzjHUUx8q2Yk5b3xn4VR8noOb2KdDEpN+Y0FL?=
 =?us-ascii?Q?Ikqi2OV85X9CSduA8Kj2I58HwmSnkwRFQ14HtPD+mPgAEU8xCwBM6yNpPLtX?=
 =?us-ascii?Q?UzivEkR6KsijubvJs/A5iFPk0SF3ZG1Lt8Tc97U4RfofFQRfZ9cweeUEOLa9?=
 =?us-ascii?Q?JmhEj2lT/6R0C7PhTgR07aK2aejnRcqesEWXX2hqyo7AADW4n56k4IKeFjxU?=
 =?us-ascii?Q?8Z9+SLBJJ1SaqoctvJpkKQVHX+dl4NQC+CMpeswL3E4jObrVzmB5DgACjC7S?=
 =?us-ascii?Q?bErNbEfAhe80UqSH4pp/CncS6Lyo8T8ZMcZXblLXc2W/vh3Ef1mtu09hvcph?=
 =?us-ascii?Q?BGOHP11yxsVhJXxNS1LwTTt9rk4b9Jq7Cop4qEB5FzFHswUektRtwErXmStr?=
 =?us-ascii?Q?uJ4ZxF97KmLnilq0ACWNRTvRVf37jZCHLqTAq1HU+F3gb4dlubX1MfV2x9Hs?=
 =?us-ascii?Q?s8PjdUnovcAYP1Szx8JJWQMiBitGMIfYCe3Nx0/bTvuT+66jp5EDsU5ETcXL?=
 =?us-ascii?Q?3i87cz56OZS7DRBTNY8eC+H/MBIPkySsbMyLMAQf8zwwdBEFYrvcSJjeskmj?=
 =?us-ascii?Q?eWwCTryW1y9sXkcyxMez8nvyOQuqXef4M7Zs3zB+H5MMp994ua7Z9NKvIkFf?=
 =?us-ascii?Q?TKbPwvsgk+AFVBl3gxl0yBPciRZCQZuXtHeBnbZ8MabA2R6bBhHqcNqC9C5C?=
 =?us-ascii?Q?Btj2We/HaA=3D=3D?=
X-Exchange-RoutingPolicyChecked: UgEGg82kP5PeZy2kN8r4UcBJaEtTFoYHrnCocWW24Ymz/1ro2Nj88MrjyhJe4QHfUHxC8/6v+yTPbosKayUrr+9H4eCys7NNSZEB+BAUus5hsKXBLeWRnnFE2XkzLPi7dtIGkhVRmOj7WahqXWxMwJApblVBc1xi3qW1H273Zq8geSx63cRWrfBQSy2IH9JYfQV+dfB4EnY83RfECzAuk2P9ftspsoCteTRx5BZVywaVCl2oc65/SUI9Eh8qukwsuMV8nA7y9ZnaCHlt3IE2STCeU72c7bLSk2iyaKWwuGk9sCvZeC9Yv9AIS0G+cIUcRrJBW8BjGXk7jz4+tlMwlg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 252117c7-56fb-40d1-1eb0-08df5c8a32f9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:07:54.2698 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x/EmBfjRr5KeMqay5H9uFusC0qIs8E6GeI2AvcPEze2J2byHmfnxnqG1qrqQcb4ratMVYPj19z2nIrDjqvqdkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFC3F0DB79B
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 06:06:41PM -0800, Vinay Belgaumkar wrote:
> This also restores the use of efficient freq to the platform default
> value.

Please improve the commit msg here and don't assume the subject is
part of it.


Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

on the idea. But let's please add IGT and ensure sashiko is happy
with the flow.

Thanks,
Rodrigo.

> 
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_freq.c      |  4 +--
>  drivers/gpu/drm/xe/xe_guc_pc.c       | 37 ++++++++++++++++++++++++----
>  drivers/gpu/drm/xe/xe_guc_pc_types.h |  4 +++
>  3 files changed, 38 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_freq.c b/drivers/gpu/drm/xe/xe_gt_freq.c
> index a40dd074106f..ad32082d69df 100644
> --- a/drivers/gpu/drm/xe/xe_gt_freq.c
> +++ b/drivers/gpu/drm/xe/xe_gt_freq.c
> @@ -45,8 +45,8 @@
>   *
>   * **Read-write** attributes:
>   *
> - * - ``min_freq``: Min frequency request.
> - * - ``max_freq``: Max frequency request.
> + * - ``min_freq``: Min frequency request. Write 0 to restore the default.
> + * - ``max_freq``: Max frequency request. Write 0 to restore the default.
>   *                 If max <= min, then freq_min becomes a fixed frequency
>   *                 request.
>   */
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
> index 9558d7196a51..36e3763a17a8 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -646,6 +646,16 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
>  
> +	if (!freq) {
> +		pc->user_requested_min = 0;
> +
> +		ret = pc_set_min_freq(pc, pc->default_min_freq);
> +		if (ret)
> +			return ret;
> +
> +		return pc_action_unset_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY);
> +	}
> +
>  	ret = pc_set_min_freq(pc, freq);
>  	if (ret)
>  		return ret;
> @@ -658,7 +668,7 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
>  /**
>   * xe_guc_pc_set_min_freq - Set the minimal operational frequency
>   * @pc: The GuC PC
> - * @freq: The selected minimal frequency
> + * @freq: The selected minimal frequency, or 0 to restore the default
>   *
>   * Returns: 0 on success,
>   *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
> @@ -715,6 +725,12 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
>  
> +	if (!freq) {
> +		pc->user_requested_max = 0;
> +
> +		return pc_set_max_freq(pc, pc->default_max_freq);
> +	}
> +
>  	ret = pc_set_max_freq(pc, freq);
>  	if (ret)
>  		return ret;
> @@ -727,7 +743,7 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
>  /**
>   * xe_guc_pc_set_max_freq - Set the maximum operational frequency
>   * @pc: The GuC PC
> - * @freq: The selected maximum frequency value
> + * @freq: The selected maximum frequency value, or 0 to restore the default
>   *
>   * Returns: 0 on success,
>   *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
> @@ -912,7 +928,7 @@ static bool pc_needs_min_freq_change(struct xe_guc_pc *pc)
>  static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>  {
>  	int ret;
> -	u32 min_freq;
> +	u32 min_freq, max_freq;
>  
>  	lockdep_assert_held(&pc->freq_lock);
>  
> @@ -925,10 +941,13 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>  	 * overclocking. Let's adjust it to the Hardware RP0, which is the
>  	 * regular maximum
>  	 */
> -	if (pc_get_max_freq(pc) > pc->rp0_freq) {
> +	max_freq = pc_get_max_freq(pc);
> +	if (max_freq > pc->rp0_freq) {
>  		ret = pc_set_max_freq(pc, pc->rp0_freq);
>  		if (ret)
>  			goto out;
> +
> +		max_freq = pc->rp0_freq;
>  	}
>  
>  	/*
> @@ -955,8 +974,16 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>  	 * we aren't expecting high power output across board
>  	 *
>  	 */
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
>  		ret = pc_set_min_freq(pc, BMG_MIN_FREQ);
> +		if (ret)
> +			goto out;
> +
> +		min_freq = BMG_MIN_FREQ;
> +	}
> +
> +	pc->default_min_freq = min_freq;
> +	pc->default_max_freq = max_freq;
>  
>  out:
>  	return ret;
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h b/drivers/gpu/drm/xe/xe_guc_pc_types.h
> index 711bbcdcb0d3..d3639896589d 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
> @@ -29,6 +29,10 @@ struct xe_guc_pc {
>  	u32 stashed_min_freq;
>  	/** @stashed_max_freq: Stash the current maximum freq */
>  	u32 stashed_max_freq;
> +	/** @default_min_freq: Default minimum frequency after platform adjustments */
> +	u32 default_min_freq;
> +	/** @default_max_freq: Default maximum frequency after platform adjustments */
> +	u32 default_max_freq;
>  	/** @freq_lock: Let's protect the frequencies */
>  	struct mutex freq_lock;
>  	/** @freq_ready: Only handle freq changes, if they are really ready */
> -- 
> 2.53.0
> 
