Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9C2606A338
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 22:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VHKQvqI1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1370B10E3B2;
	Mon, 30 Nov 2026 22:05:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7BF010E203
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 22:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796076338; x=1827612338;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=dgoGxW6f90S86/92/rH0v/9x234PHTYlr84BalcE820=;
 b=VHKQvqI1/hqiCLALHUwkAVfDFJm5ORVtuNxhIXbuOPjkHaN95jHtObLa
 fnMlLjrmIcQ3YAdR7qUqN8TYJOPZ9WcDYFrYj4115KYK6ya5ASq2Rfoo2
 pTeLn+IOzSvXSOKuFlGB8vd2NsmtOTiJ0Wc27T38PDLrtH70D1UYqpcfj
 ulJs/8EYNu+35iYRpa/HPviVD3csz9lhB5GKZvD1Hf85pmuaM2SmA09Z2
 qHEfIFNgqXHzb7lGMAK3nf8wFSr5PyyGOfRFOoC3SlJ3QAMaV72ENIziR
 u2KLm285cMa7WnbvkoxV+n0KdWvqh/9r91Px7jy5xgu0OIHUz8rzm4794 A==;
X-CSE-ConnectionGUID: Cz3blm2eQy6j5NTO8327Nw==
X-CSE-MsgGUID: 7z+mEusySmS+pDmgM3RfiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4993648"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4993648"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:05:38 -0800
X-CSE-ConnectionGUID: FAtawB7VSh6BBYHAiQn/bQ==
X-CSE-MsgGUID: gBOV8mGtQma7U4xISrXRrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13054999"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:05:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:05:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:05:36 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.21) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:05:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t6FDz0eISVMA1Z/l/K09tMX5BDqIg87sE+LEPH1vbVDMtQPbMRjQJ0VDrAQUQu9qaogJ0BHOHapNO1mKd8NFtKTugEqJGnZSpxEILQfRPz4nehnxUYy8ozvtccoUBIWlA94SybmBOnmcCkF6DRZa36J4+J6Yk1PmtAxrK+ofni4jmOKpalbULtkNfUhq3rMXDw26YoKAJbakV4YvmyzmABnIAeQ31tkOq9ylFqctHpRKXF34dp1LUa8CJjhXYuvliJlQfGDPyD/LBTENcZkhRTP2CyYONn55lsvft1S81K31CwCTLj0e8msnbNqdVeSPDJwvhwOqRSz8+UrZSe99iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dgoGxW6f90S86/92/rH0v/9x234PHTYlr84BalcE820=;
 b=WKDXmVnHY0X4Q8Ix9sgm7Vukj1PODlpbh30wD536958G/RZvFPNxGZj62EB1cWxkp2uT8sUOSgIILGc4JkrTFs356fhwpR05XcM82Kwvg1K5S9Y1M8ZONj93OQevyy04i8ejCZnJL+/pZ7sV0mKJeGpZtJw6CvbCKqN6mggosS0a5Hd1TQRSGhMV/XSjCHf/pMHKg3E7smthgXBFhmWMtq4N1DJUqKaD7T16zAqOr9XwrJDDRcIKtVMqyXd9Cs3TZGKbySCsVcnfBjQH22DT9WDUm1R7HUb25bhk7DRNCjReraNUFMftOEdy4bp7IGB0ZGvZutDeGUkhdqXEGF+pfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ5PPF12B0A4A9B.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::811)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:05:27 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 22:05:26 +0000
Date: Mon, 30 Nov 2026 17:05:23 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Vinod Govindapillai <vinod.govindapillai@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <jouni.hoganded@intel.com>
Subject: Re: [PATCH] drm/xe/pm: update the platforms supported for PM PME
Message-ID: <aw3zI2sJA2ab1xIA@intel.com>
References: <20261130182502.208782-1-vinod.govindapillai@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130182502.208782-1-vinod.govindapillai@intel.com>
X-ClientProxiedBy: SJ2P221CA0001.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ5PPF12B0A4A9B:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a3a9b31-06d6-40a9-6445-08df4f2e09ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|10067099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: w4YSJI0rddtmJOCjWYOuF0x27JpNsLJArzMLgJY7wyoI7SCQ5zfK9+ORQVeetI2eKs6tvcWYG586QpsMhyjTYKhRlxLfpLlLNqrXsEunMD6dN8edwcJ1gmQKzgU8N8rxRnpWNG5g/r6jjdTFxPyBM3F4hm9/kuu3wkba+hZAHaE0PDX2E0EWxOCeJy1INZedUB9vb9/ZTmgVIGBGCIOchJYzg8eajz2SWuF7GUEltmf30kTLKMGs67KceGEijRZqizW++Oq3lxOC3Dn+bC3I2y6jnn8+n9PRNQANyjcxd6dQJKgEYtRo/jmWNA8/X1HgmGqikllkXlAQcE6/2D9ykj88WFPa87y65qD0OMp4fRcX49GqprJhNw510W/Fllycumsp7I3tE08BjuK9eoouncEfkYvAdvXQ4kGdGnuSIpuZU+Q/4/rVaV4K5nrF2qACHfiuDPtffR3Hl//htKPTfDpuy8sxpiirg8lJqYR8EMqORGa0Fj1s5x0agzVJkqCt+9gR7Csa1Ln27ost+rzF5w1fEZErbdQ5vB3VDOo1WBSPh/yCr+CbPbR/PccCaFnCmnvOQBc8kgyHGKK4iLpSGnNQ08Jdnk4KWCq//cLf+3PF/9vFo3U0XwIFe8HpTWj3QdmaKPXIqTInQUn+Nw6THhsrNBB7rtTar1OhZMdCsMg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?B5XVfJiiZX20fJZ3VbgLMOC947rHH3/K7Z/WfW0itO6xg39PFCQ/biVy2Lat?=
 =?us-ascii?Q?SOJltdHyGZtvgEWDlvE12p/YRUcLdCszBNDK/3aSuoylvTEywWyTNUDMZsze?=
 =?us-ascii?Q?kLoHkvjKMmk29A/iFOWQoLF/1qT4l8lb0BR91rHd+sxSYk3BkJTpxN8l5g/s?=
 =?us-ascii?Q?7Fb+6w0ilhMi54SYCFtPEqr8nziTaJYq2AkUjeI3+QleQ3DZrD3iKHr9/fZG?=
 =?us-ascii?Q?7RK1MeTqh7EvEQ/av1AyH64RSc5t7n5XA1+kI79c23H+hDYiJ38SczDtPTJM?=
 =?us-ascii?Q?pQMI/X/2nen79bmQyTpBBP+yYUNe71lw28y/zz0LGaJIrR6imH7vr/r5y8RJ?=
 =?us-ascii?Q?Qm6DztRcEVyLrsbnivXHCE0DdU/lQNcmdbuI9fGHOuSFSIZay54FnMgKwUUT?=
 =?us-ascii?Q?YgElI/M9cQwvLpHfhldEdKsQ48GTdkCLd22tEKdH+bDzqdTSAg4152OrH9Rg?=
 =?us-ascii?Q?j2hFdgCkEBABGEHCiWfp/+2Qmht4YJbdUlpT4t7jNqQq+L2LtEt0As7tQo7w?=
 =?us-ascii?Q?tImDYGFpe2qAjPJVQIF6R9Op5WNwA3VN4BIJ0dQ3IwceBphRXbbCUbB2+v6o?=
 =?us-ascii?Q?MXCnMh26QKzqzEyO9eXWAsYAwqpJn90ODCQ8gKjV3XmA1G5PWbFpC/WalOXr?=
 =?us-ascii?Q?rGe6eLoTjjhv8PWuDO4iAkD6kjUYqHqBJ981e9zuEFqTNHRnr8atcY4grr82?=
 =?us-ascii?Q?m63NKdw9phXhciUqKM7UP/PgnWvHeY1un7wKGDzFAXuyJlK9QH4KEemu6ExQ?=
 =?us-ascii?Q?sB9h6wfOjS+8IsjV9wzxUpQORQPQfUalnJCOFCYrNv3+icsMXXcSBnY85zpj?=
 =?us-ascii?Q?hV0WvvIxqPAhyeQfS/Ds4SNraJzp4UipuLXvHuC88eONF3OkjuoGm2r6B7tG?=
 =?us-ascii?Q?QZs2bktLfLrrbBChrYgSXUdxo3dCji/9MGiBu0hcURTsfAiExeF0kWKPajsK?=
 =?us-ascii?Q?HV4smJKOVzsK9Gdkm7e2T8XOBgELRl5fBB6Rkjbz0mbu8Rbgb1uNtIRidn16?=
 =?us-ascii?Q?jAS2TU2is8w8v5sXLOwJ04MPzjNn/tyb8cMd+I7MSa+HqZaDKKhL7LvnKYuv?=
 =?us-ascii?Q?vN7U7mdA5vUBQboZhpFEt2n+nkdnXBxDsc5TrFRJF+Hdq+eMjuCzjyBa1aLv?=
 =?us-ascii?Q?RCFnA1KWyT3LWRExPXx2iY08sEs3VtPbeAjYtx6cvD/VN1GgsksOJI/XP4Nh?=
 =?us-ascii?Q?YUDoK1xiz2ccEVUWBDxMtGakS297sQaRk1gwF+f5BJG2wibceSVBK1W8QxWU?=
 =?us-ascii?Q?No3lNizKjD2aWRMo71PtaK7F1QIqeYJT7/hvcD6qnLpP/4BHC4Lcxd4RLTt/?=
 =?us-ascii?Q?Lwqhf3jAsitgt1WdZqWQYIQ3h4qVIObxIv9nfuB98r/kTySaOdk9jVTjQKVF?=
 =?us-ascii?Q?zp0pElIUlxRc0Gewrn3I8Ou/9bIW11kk03WM9cVT9lzbWcPsW+sHl4RSZncd?=
 =?us-ascii?Q?rR7nZKnlAYUS0KNDtz0SBqCIJcTGTRrMRAEVTzw0yWTBgafoZXB2mNpOi4Sc?=
 =?us-ascii?Q?CoCN9dSVH6G+6zuIM6F1XP+cRl8cITTFGYGypNBAG9uYWYv4T9mDgjQExwiE?=
 =?us-ascii?Q?d3Hieq97/a7b3py21cdwvZ+tWuLdNjzROF8Su7ftbTqB8iNUF6+V5ZRoy067?=
 =?us-ascii?Q?loguJ0URz9CezsLvufxJHAx8FZNkhnwPnFfijDod8umdl5ignT1GKnzHBz8f?=
 =?us-ascii?Q?Ogvy6j7q0M/bODFFTtXgzgTt6PrfRnRDhkhrLZ+0FrYGlDsvyFeg5Y/c8Rj7?=
 =?us-ascii?Q?g0OaGAE9ug=3D=3D?=
X-Exchange-RoutingPolicyChecked: JLfAr6WrkU51ERAc0ynUS5aNFmDhvNezazNp7jNe5HAZJubVrlUqMMnONdAJi4aAntekn0cxZLJFTx4T2j7fO6HJUkAjoYo2vgxtbgxzQrstTff7bOD9joeey3veUtmY8caiKgIkRUigD2199xiuB6EctVM9qK+ASW+DxgHLpac/wr7HqNTqKaoio39gPffky+AaHFO33iUMgCjG9TSmfa7N+++p9eSBUdrBqpkAFodvmS2uV9npK+Ytj8+nhvNtmWqMNDRWG6UjRzuYTuy1Fl5iCcRyMYGDwFbxFnPzYER9OQeP+odndVn9Ed6BR6Sff0nqDMgb908LPA2by5frfQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a3a9b31-06d6-40a9-6445-08df4f2e09ce
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:05:26.4728 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wjCwxYR3jFUUAQP3HAFfhk4UZWyYx4FcAm+lww+GPIUPG9HMBEwCo+SxnwHLhYOcp+2CaXAMjeQ+16k+LoR4FQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF12B0A4A9B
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

On Mon, Nov 30, 2026 at 08:25:02PM +0200, Vinod Govindapillai wrote:
> PM PME is supported from NVL-S onwards as per the power management
> capabilities regiter's platform support information. At the same
> time DGFX versions are excluded from the list. So update the flag
> which tracks PM PME support based on this.
> 
> Bspec: 52979, 68970
> Fixes: 41dae8ac5a3e ("drm/xe/pm: introduce PM PME support")
> Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_pm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index f73f68bd449b..25d45c83c95f 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -78,7 +78,7 @@
>   * management (RPS).
>   */
>  
> -#define HAS_PM_PME_SUPPORT(xe) (GRAPHICS_VERx100(xe) >= 3500)
> +#define HAS_PM_PME_SUPPORT(xe) (GRAPHICS_VERx100(xe) >= 3004 && !IS_DGFX(xe))

please convert this to an info->has_ flag then...

>  
>  #ifdef CONFIG_LOCKDEP
>  static struct lockdep_map xe_pm_runtime_d3cold_map = {
> -- 
> 2.43.0
> 
