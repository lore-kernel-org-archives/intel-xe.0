Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453FC606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 23:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=by4IKOQW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0ACFD10F0E9;
	Thu, 17 Dec 2026 23:12:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC25210F0E9
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 23:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797549154; x=1829085154;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=eSXqMWL9W73Rt5zLWgzp7F6AsXWg4EBv5MPJG+BbcIw=;
 b=by4IKOQWYWaH8vW0FukKmlSiBiAh9jaSN+83uh48ZDKnu7ck61BmWfMo
 TNJeUShz3jG2QlJJiKlxHQf5fRbjd7xKjmj+AHqXXQpilAIBiv9MuX6R5
 BPCB7X2nZqoYeXZTT4CcxuWPWlVGsa3MT5gxARMEWWi1zhlOujCdnlsRd
 0VFyRzxyOb1IPpwHKqIE4HHDj84+1Z/A3rijZezSQ0wzhRgun5XPdLNM4
 N8mm11HCHps79AFj4rxkleh0By+azMi2SKzbm1NmFpNW7KppJ+1tvBRDx
 O6TA/0QgsJXV/RRYH/MyKlKnrXHSIjqEKRnF1R2ZrFsZRHYR/AyBkykml g==;
X-CSE-ConnectionGUID: a7AlhqTlSaS3fFBEu8R2vw==
X-CSE-MsgGUID: xoWgIqSGQZKwQWuxepG3Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="178887"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="178887"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:12:34 -0800
X-CSE-ConnectionGUID: dgM+O6E2Q4yULZ1fGf8/1Q==
X-CSE-MsgGUID: hnU7yYrDQQym9YiMeL65rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18573120"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:12:35 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:12:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:12:34 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.17) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:12:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eLscKc4ZaFy6Sj/KIA1PCUx28Gy8WmjSCDei4Ev3l5N8KjiTAcjMfR0s4nChfipcxTuzpksFt5KglJEAsKX0y0/2nvTHY8RIV85wcy7Oe3ag5lgONPfVnzdnh76e8stFsgyMGLXqIvTSxXlIMzQgbINUoSnGO1HEKWz/I0ktdlisfBbMGxrubTzI3wrcbMPKawQA2+oWIEgULuoxcSo0GioYYbQg3CWmWDFTx0532q5ky+EGmPPME8EijvMJZ+301wcPhhP6RUD4FFWDbjvrF59NpsyHeRlozPlFic/1OjxAFxZ772Mc63qf9lRjyDcz1zGe+EcHthxVH8bfcLfttg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RCj5hrlY2BnV1aMLHB47Hx5hoXuX2H5bbxYhhsAy4f0=;
 b=SLP2fj2b8VBZtoSWKGXRdAT/qxuMh2VPek0jBrfX6zmuix6Qa98PRXftkGv74y5LZ+fkOBkx6DKWI3tDb3/TYb25DD3mi2ngIfctsgtW50zCN91CXfFwjcs13frbINNZLo9w1/9oI709/kw2C0q+CZPJxQzpqLaIEaboUEBYhclYPyUL5yxEXQQ/qN8acmLPkQx9abBk6eiozXnGTYtAHeTpVKszOKcxTBw/ughatesJsVne8jRiO/eDjE1yfxLUJskY0eSxmtd9AZnKqNKwH4rKABzXBaXix06VGx0Q3vB5lSWSwros5Wsp/dr8iq6vobf2xm4zNfP2rb/ciyx/TQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by DM4PR11MB5277.namprd11.prod.outlook.com (2603:10b6:5:388::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 23:12:25 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 23:12:24 +0000
Date: Thu, 17 Dec 2026 15:12:22 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <rodrigo.vivi@intel.com>,
 <matthew.brost@intel.com>, <umesh.nerlige.ramappa@intel.com>,
 <gustavo.sousa@intel.com>, <daniele.ceraolospurio@intel.com>,
 <shuicheng.lin@intel.com>, <fei.yang@intel.com>
Subject: Re: [PATCH 1/7] drm/xe: Drop redundant CONFIG_CONFIGFS_FS check from
 xe_configfs_debug.h
Message-ID: <20261217231222.GA6083@mdroper-desk1>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-10-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217002505.916684-10-stuart.summers@intel.com>
X-ClientProxiedBy: BY5PR20CA0011.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::38) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|DM4PR11MB5277:EE_
X-MS-Office365-Filtering-Correlation-Id: 4120cb40-1728-472d-9c3b-08df5c933602
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|56012099006|261009223027099003|22082099003|18002099003|261026121527099003|261102123227099003|261022113327099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Z9yZgIebLNx5u4YGMejXkiXskCXCC/wvEwC4tQznz1+txDjoLQ9PHD/jLngiSKmYQ5dtWOgfpGPeQr1TVNUa1msbXKcS9b0yNTC0nrhtQXk+0e2sRZ424eZX8hqVwQxk15ZMteCTfA5YpAlnSY4ca10g5Sp0cZZOh4mBMf8l91jRrRyF7cDTUEyTTjHckxebin4jPHWw+h+ZvoJAZmybe5BKNZcRzAG59gkAatZbD0aMfxKQjkaDXcGiXZl/ZfGBCA4ibpmR3vLlZZowoOexHYuTcUff1MT514Ma10qohBfQGdlHE2ldrXqMNp6RwH7dFeKFwb2uizkfEnr0YiMkI0UJpjX6iHFbYYZGa73XlbDCpETN2mmiwPCn/3bugmOBecUrJDfghZliK+/sNG5tzXEB2oZX+eVgY2Ndt6ioiGXv3WK0nCogbVPBEkVMYy49zSFpQ230T9OEtQteBEGfLKyV0KTzAtq+iseufNIaHK10pGVs3gOR+Lx5GkY7CW8XSvPz/erUwaMF4qOMJREAiguUR7XGzjee5iZNu8PvcEOhEm0T9yzP7oRAgA4uDem1BlSacqA29qoQHrcL0iY2jxjVsoshyK8XKxBSnqL98GnhYQh0nPUNGlmhlX43mT6wbOJH+aj6qvZzLE8dc8pj9XC7fjNBqJIltb8xty7m9Ik=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(56012099006)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261022113327099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SeqYHuNaPYf3Rl73wyubxB+wsSvoyIlbLNUbU9EaOBiz1SrtRUdkZV8grrtd?=
 =?us-ascii?Q?H3JAdGj0ZmnJs/ZC+UG4/yPbDEZpdGdt54SZZTn8m5SHdQ05FgjPbcplkiL8?=
 =?us-ascii?Q?wsxGKqm1Y/WFEVzudE8F4af8nMOjJFhwk+opbb8XoYxHwlbQDPW00eOIDmRc?=
 =?us-ascii?Q?bZ7riROe/r1Zo8EswDvLaTX2GXCyTDFq3LI3V5JYIGdC48qm/AL1AMOtSjRn?=
 =?us-ascii?Q?l+1XOiorggFryct9pEHLDCpoClJmFXGd8710KLgQrHGXoIAAT/fUJUMI4L0b?=
 =?us-ascii?Q?J4lv0zSayxne6/boud8FgeWrfghN3Dn5tDX1Qz+Ik6OHcclsE8/mLCwaNe9e?=
 =?us-ascii?Q?/dejGbGX3hlEk3+NWxhtKlrh7qRZl0nlsOb8Sdfx4SMoY2sR0j1/TDbPK5pp?=
 =?us-ascii?Q?oAPpS8ZCCZj7zbdO/7KQ72LQbinD3eO/6P+WyctKdzT3ww5PuytJdvrUhi5x?=
 =?us-ascii?Q?WeUuKtoFAPjB+So9XeiaHW1tEyqR9IDkBwlTg7AQHk4SK2FDdoS9rgu/sbjT?=
 =?us-ascii?Q?ms0QDZijPKu/tpXy1TP/zonBb0UMSnR44+ucA5X6Pgp2FjVMB+sy29KNbm0k?=
 =?us-ascii?Q?algkAzJKQ2qRHB7WLnpz+C0RErLnPLBvHwoJtQzgLJEYVcv+OS0iWTnvYhVZ?=
 =?us-ascii?Q?vaRP+53kpt1n9mmhagmsGTOSQ/4ZRpmCFCMHaKKX09tU9R2U6PF7EJ995mjV?=
 =?us-ascii?Q?LzLoIPNYGJLGTwYq9hxRSMJ6PJmFjCPLjsvFg1UC657BTxpZN5rHfZGt425S?=
 =?us-ascii?Q?/MBmP/KasEVSImoHc9NFVAsgmtc8MJPhRpQ1tG5EbhBruSDwV/iPBMTdbYlG?=
 =?us-ascii?Q?X9AxxbJoDXWsUFu5JSTTzTAumWX9nog9MilwlU2W7hN9s+y1uMYqfRTLCKcJ?=
 =?us-ascii?Q?BehvU6xx72OVSE/08h2gXI4FMBxPESvCI6CzdMN+4oxnEMwNOMK+lIS6+R9C?=
 =?us-ascii?Q?sgFxJHc5zut0LL3XEWuLpb7R8c4Egl96ModYLGhFbmwkAiVkAu9nw5iW9euo?=
 =?us-ascii?Q?ydYO0A8igt1MIWFAgHdN1siGu83XgkrgkMhj4fxU5TL4VZBh8a3yyIy1ecQv?=
 =?us-ascii?Q?jx01TeqqMC0ZRzcGU1qbXT9Y6grOMA+WJ3mmXFBjqZ3B9Z0Y40G93fM+JcO/?=
 =?us-ascii?Q?bd7xXrIQmr739xb0cft5qAAhRGHNRpK4NIGGV6Nt7nX5C60lbVRjssu/dvmY?=
 =?us-ascii?Q?jk0bYpzPRt1CrVEe3y7kaPjpEfMaDoTEsw6uX7w+YsZhEXgNJ1LdQ6h3kHIM?=
 =?us-ascii?Q?LNWBN1qI9OvCXU3mRPHjC0sZvDhafZ3IQUDmv3HCg6g/A+BrIu4yESc9eDjc?=
 =?us-ascii?Q?KxQELuVPdISqxpRanti/leqSER+w59hAiYjiqvY6rDMUP8L/cjORDKwTmqDH?=
 =?us-ascii?Q?GIdXYk/txfWx82DwbzsA4JduK9pkSW3HCAVmWE2VZzucUr9cQuvWJA4iGXSm?=
 =?us-ascii?Q?L9Ysnsrmx+2zSIVl/hvR80B2ew0wp3uxImUEIRlk5vmpCPfUhwjTLE88SH3F?=
 =?us-ascii?Q?euk5Oqqm5hZoDKI7jDG93STth6FTX1CvJ5lvonBJb5u84FYxlTjFrbSUzvgr?=
 =?us-ascii?Q?gTEIkjEl//NLRnzenXDcbUiLhPh0VkKWxrN3oeHpgesHer0bBVKoOcZD30yc?=
 =?us-ascii?Q?iT9fXKkHzXx35uiXKy+Qy7t2mamwg2+eXyruB7HbcUkMEM0A0iGrNaoNy/rr?=
 =?us-ascii?Q?+7uuXUUerjJxZ3+yYv86xN+ISDKun+HYj8WOXk2cgMVrB9LFJcvTAAVRopzq?=
 =?us-ascii?Q?1MsHxiUwoSQfC0E+9G+pvFK9+9IbWZo=3D?=
X-Exchange-RoutingPolicyChecked: GBaB27wdmJLLsF0q3cRFI/B1jw2v7lYKovH/lWcTTqqOTffcSeKe9FuAFehLepv+88mXOpxJQ7blM7hqq094xwxGI1aqGvsu1c/9reh5mlvFHBDka5SD+5BWmotvhn/iC93bGKFcoj5tzs/jz+YyLSHX+NRouAda3xe3eVXEKBIPQLezb9KGQwc7lwGurDSMhEfmBCeHt7lHKxijG2g1mglyrnoDtqpXAJC+O1w4OgvGzl2jigPyJkkHL6cqcBw+npzLQUzDMrNi1+em2hNroGv/K1ZpR8YDk/DOXUinBFDYLmZfvEaP3+UBnxqiIKrX91gFLtLaYC6fYAFGzxPFjw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4120cb40-1728-472d-9c3b-08df5c933602
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:12:24.7660 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LQbhZabli6TF0s6orDztYqvGGrO6m0WtSgHURXMWYu3jbeIstaI5InCnb4+d1vTNfbguYh4wuZhc7s0x8WK1CVtT57k0jWWhCNI2iwC88sw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5277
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

On Thu, Dec 17, 2026 at 12:25:05AM +0000, Stuart Summers wrote:
> DRM_XE selects CONFIGFS_FS, so checking CONFIG_DRM_XE_DEBUG alone is
> sufficient.
> 
> Fixes: 7943f84bdfcf ("drm/xe: Add a new debug focused configfs group")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

Reviewed-by: Matt Roper <matthew.d.roper@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_configfs_debug.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.h b/drivers/gpu/drm/xe/xe_configfs_debug.h
> index 5f938450aed2..7636bd0187d3 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug.h
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug.h
> @@ -5,7 +5,7 @@
>  #ifndef _XE_CONFIGFS_DEBUG_H_
>  #define _XE_CONFIGFS_DEBUG_H_
>  
> -#if IS_ENABLED(CONFIG_DRM_XE_DEBUG) && IS_ENABLED(CONFIG_CONFIGFS_FS)
> +#if IS_ENABLED(CONFIG_DRM_XE_DEBUG)
>  struct config_item_type;
>  extern const struct config_item_type xe_configfs_debug_type;
>  #endif
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
