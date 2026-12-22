Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00E6606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 05:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cCseh62n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C1F810E2D0;
	Tue, 22 Dec 2026 05:04:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C042210E2D0
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 05:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797915837; x=1829451837;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=fgmAY2KeYifO0dqzc2+Xso8T5KtRIgMTr5CJ2rd9kbc=;
 b=cCseh62ngohud+DhZcp0gE8CTJT5/PSgpMuu+ELIez+E4RnM27Irjm+t
 4VXpvTxGpjnRZsQRVlgFYxF+uDf9+okvKEOs2C7uRpIQp/YK+lVN/ab4B
 QxLRy/GmKQQp4cE4kLVl0uU6h0dYPbmultvIuKuG4VGtiM9ruTAxZqs2p
 G8qjDWpp7M0q2JRJYrFP0wwEUTnMy/6S2kOUbtID7H1G/CiRIjqgnXjEL
 SiLsZVun//9M7Dq4FR8TsTkLqVg/c/gVkAeiQmZofeSIIcNVrupbP0GaK
 mZ6Bmzrc/Qn0gAPV/smgzOL4ozo41DfSG6OULA7yUF9lKa1VuzSUIQr/F A==;
X-CSE-ConnectionGUID: +BNMmCTkT86UhBEIbH3OEQ==
X-CSE-MsgGUID: INjwUBizRjyxn1s+FXHCgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7150537"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7150537"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:03:57 -0800
X-CSE-ConnectionGUID: fJxlHSGPQT++726zRkQUBg==
X-CSE-MsgGUID: C/9wKKM2Soy28ypYS/pkqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="16078045"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:03:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:00:21 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 21:00:21 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.54) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:00:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PtDuocOLiyub2buGvLDJTQ+6lcPZGu78CiGpoOjc3PE8GuTGhV2RzanqBAPcNRrM1/TO2lcb473jR89cX4s+hcm5i/9+AW1hGkba0rBoWy2kdeM7WMJNZoa2r9i5gr49tnsXIqR4bnscRD6gCzU4QEJGOooPpKcOdruAzAMvqEwlPnMzTc4C0t0HmTDQmN02KmM3LrFAMJzUY+q1j9kJ+Vjm5aDd6FNnh6ahDwu0fVAUJuWdC0FU4koNpkHPQ65u1n1fQbImjr5Au/g+JuEMy6Wr64brHHR5PHyWawDTrzUgM3vF0DCuRdK/MTAq1hKNTYtHdaye8zcn5BN/ZBs+RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fgmAY2KeYifO0dqzc2+Xso8T5KtRIgMTr5CJ2rd9kbc=;
 b=CifTOpcnO5c0MlF0+CfV8n9lgiEMh9lHkGIEPV6Mxgrgf24ATWf8DTZFp7UKLhX/vnX0c5vUVw2wk8T6xCoxo0otelmAyp0ry+F1UM6KSa4LOvqg7lgQg1BXvtA5f9WcNkKwhgQISms51kf7yABXNfKJjYJ1tBJCc+QX91x/GnWr4QFhI9ZtWPKia0fcXLhirXHlRzzX4AOv4pu4OwydURYMRZxc67ZzD71tC0WvfcrzSO8QADlBpXVd6z+JOxQ/weubV/rsZDc6FXYiMxScjMmpLjkzY81r0TyhQs5YLmPf93ieNai7cDNqmiQUREqRT54pMB/tuUMz7rKXYtA5nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by PH8PR11MB9853.namprd11.prod.outlook.com (2603:10b6:510:3c4::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 05:00:18 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:00:18 +0000
Date: Mon, 21 Dec 2026 21:00:16 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 2/2] drm/xe/svm: Record pagefault error on get_pages
 failure
Message-ID: <ayoD4Ivcgsh/65DL@gsse-cloud1.jf.intel.com>
References: <20261222050306.1674758-3-himal.prasad.ghimiray@intel.com>
 <20261222050306.1674758-4-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222050306.1674758-4-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: SJ0PR05CA0027.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::32) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|PH8PR11MB9853:EE_
X-MS-Office365-Filtering-Correlation-Id: f56e6af8-3a95-4ec8-b4d3-08df5fe8795c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|18002099003|22082099003|261009223027099003|10067099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261026140227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: knvY90MYz3OKK4DXkXc9YGHq4H0ZpQ7Jx7pkxCat8W76TSJjoUDynJIE6trZJvS3OzyCgW2/s/f8o6zGxUD0rMHz9XtEfNJ3NFHwoE4+jJfM7Y4d7gWPO9Xs4gxe42uS9xn6io6qix52c6b7uTQGKrjyXaqtCRd7dVmBT9f+Jxo/PkvMHRFwdlQDaoyl5iatVaKaPOhj8+0sxP69gAS1yq2kA05l4OKlq1pNOMfMkVID3WK/VjqoXN9nbt5/bLNpqb8PEAHIzAIoHGU65L/8OwzYJV3Jwu6yUaAl3M/UD70AGkCz/jywkn19qT/3EZLRseCET3ToFGsZc4seMN20APwRWbQESIBrmgxwhmKwQ+upnCcMcVgUHYYq4cZnixVHVcO1nxRXe7d3LlE7Aus9pUFizCnhg/YBbTXvZt0Ie/sQJbkj+AKNXgZ6cTHgtqBM21cXc55wp87gaPJtpTdBnp/L9W6kyz/QFYeq4ReUjTOl2LqqTlcJyW/+k8UDsit/w+FqFuZSl733yFpS+ZAaJQjqMMRAuzRLcBE5G4JnN7GO03nlzh0zJ/m8zO5tRJGhlG+9+8brA9NqhkDh2MU93ZYCuTjNAhHImzGgshpqQEMwHO8sIT6J42SavyrNQqX0q5KT8AVWMvuhoknisHX7vEtTVoYa2//VNnLG/HLQ72E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(261009223027099003)(10067099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZrfYAZuMogaMXGaC3608wN9qW46fcSfHSwoUZHcp2hHR4iWXMTaxaOC7PDMP?=
 =?us-ascii?Q?m6BiBFtW2qqeuVA7TXqCHZG7sw2V6Ag+62kBQ/aQWFCvIuMO9cIxnvMJJlsg?=
 =?us-ascii?Q?Qxb8FrBszMlMUHBoV0pw6TDpxVWmAAC/bUEjN40twUUnyzqEsBNu02ge/ejJ?=
 =?us-ascii?Q?JK8vL5EUvdLnush3s+7a5SUialj+PRi1eMMR+OJf+2+tgZWV2hkuqqSrMoh3?=
 =?us-ascii?Q?5FiEYEyTUE/fFDAFhAUBXZ702Cw8kkuluh6qD/pwFNJ1XTyHXLnm4r4AJKdH?=
 =?us-ascii?Q?VQhs2OEd2Vg1KbsEKrQ5mTBKqgcW1ieoN1BqaWRHFFWFXDBjstgMRddu5n9d?=
 =?us-ascii?Q?+fUoFEnR1HHPr7oCn92/qVkyoO8sxZN7xWWRPaqiNWHVIf8qcIJFty7/aung?=
 =?us-ascii?Q?zz087ljEQrPIOwgR6mYDz/H3uBa1mQEWDDXbtbuezDKDGqklsM6W5cUYf85q?=
 =?us-ascii?Q?Dm3Q5kjDz2GqaExCIqvcPRI7yd8lhmDPIaFkWQMGEbDJ9U0BsLkhVg/cZH8G?=
 =?us-ascii?Q?FLWWiX5NqINJOXiHgdY6QGRjmGYh46bmkRrkNWSPxqQSKy/4wZa3t1zgoK0d?=
 =?us-ascii?Q?SImk3lGuD+1ufrYV8TglD1CiUahvlB8hiKLSQY00wl055F9ASADz9RGDdrWJ?=
 =?us-ascii?Q?wVQNhLNKH1z7/DhMFPtZG41TnRBPaIongG1NVzZDx9Mgvdyok45yRb0u6GS2?=
 =?us-ascii?Q?8QiSz5F3HGLRoJ4M8RhwUUNi67UPS9zY/6f+OlFucxUpO29xWkgjNdqVC+Tg?=
 =?us-ascii?Q?Fbhp+sj4KI4BVXNuTWuK2rBpBDZxae88S8Oa8Kch45pfqR9Hx7IxJH9umYYl?=
 =?us-ascii?Q?zgSdObWO7J+cXce3BJLkgKOlYoR+ol8Qjmbehjq0ud14Mm5ixQp7h8fDT/9H?=
 =?us-ascii?Q?1+d/wcdGDQazXLWm818VttfSjvI5WN65ENA3rwcvyWdiHzYsXQjvEPn8fBuG?=
 =?us-ascii?Q?mE5K0z2Isg1fLt8TcO+flBskZxkrGMRg+U+/88sClVRv37nR9RKqbS6W6pcs?=
 =?us-ascii?Q?rKQVjrHA+McbVGEpD2lGDbMTxuc1Z6dvUiNwR7d4aCJPPw8zi2RihuUBSi2R?=
 =?us-ascii?Q?6IVusndSxGTbt3oZNGoHtZJMiWEPgowusAbjdMKJgK5c5VVzNugKXgueyfMk?=
 =?us-ascii?Q?03bChUl1B6jDX8eNvklPblKDeV6xH6GA2YeamjIzbd7W9dKnY+3IsuHp9Y9k?=
 =?us-ascii?Q?Csch7h3GkWzzMNr4JoNT/kRb6PpEwfJxL5Sj7fxp7TdwX0JGGO/XyPC6I6pa?=
 =?us-ascii?Q?7Xu/yOu/ww0Iv+qdotntoC/yiqcnOrHD6KWFXBQiEZkpuuyZdFLtw62fc3FR?=
 =?us-ascii?Q?+2WAE+Ae/Ez+InCSAAFWnajz3p2bYREM1in41HlX/E94R5PRNpihJA+jT8n1?=
 =?us-ascii?Q?qbDOjhvHtwWTTytjx7U2Zr7jyFV+r0EXR8XkAngppwk2HCL1RdQEa+MhyMLd?=
 =?us-ascii?Q?rjQq2f3JuSZ8q+9dkWenEdvVAdSMTA+5ZboangAZHBpGG+0Hnq9lUOB6Jlm/?=
 =?us-ascii?Q?JXV41Ge6xl/g+VxtmhCmb0R1LDjb+Msvv8o+OJOwIpJSYOUDGFGvD+ky9Ea1?=
 =?us-ascii?Q?GHk1/CONLjqfM7KDCjfoOxkj6wl4ayOjxn3jztktL+GK24yb3ZKhMDJlFQR6?=
 =?us-ascii?Q?lIQVG+fsb9jGwMlhqRWG26D6h2ZwVX+IkZIadsd5GlFwFvDAXaFt3syVd7RJ?=
 =?us-ascii?Q?I8de5MkyzlsajIWM3kYNDLW+WSPoMlx7r390uvs9A0TZx/oOXC3g7y1fGvYH?=
 =?us-ascii?Q?HoS7Dsv5PpK140/APUXd0iwjPQ0hofg=3D?=
X-Exchange-RoutingPolicyChecked: mYM307nEb6xdyC7BhhOMhYC0QGjg47Rdt/xihsuABveXit/qrokYsXJY8LEA5kCxCTA5CdAUfm+6yHtzpTFS3BruM5+GYvERzJGU9nPKi5aVSpd23ChUU9gy1BpXV2ztHiWigpDUCvGP6/dBQWH5VvYjbWIFfBVLwUbMVSKSm1VeDOwmcfD4v3wpq+lVIMfr+go+wbGJN1Jpal+4qxrjSuSJXMbhXtkHug6X4oi2AgIcyYwuCG0u0cuXkHD9O5W4OfPvPQ8Pbhp7fcsCoBlW/oLJitTlkX4AI76zCv6b1JomGow45T/fRpWyJp4ryFE5k1Ic2SF49HT0ZRNSvo96Rg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f56e6af8-3a95-4ec8-b4d3-08df5fe8795c
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 05:00:18.4740 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O+68tTF4aGqZU9B6i5fStVq2bMI6jA5LXIUwQNNgR5Kjn0LMw4jkx/Uio2HJOB/NUcXc+O3U/7F1WcETde1Skw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9853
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:33:08AM +0530, Himal Prasad Ghimiray wrote:
> get_pages failures in the SVM fault handler only report the generic
> SVM_SERVICE_FAILED. Add XE_PAGEFAULT_ERROR_SVM_GET_PAGES for early,
> non-retryable failures and XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED
> for failures after exhausting retries, so the failure point is
> identifiable in the fault print.
> 
> v2:
> - Split into early error and retry exhaustion codes (Matt)
> 
> Suggested-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_pagefault.c       |  4 ++++
>  drivers/gpu/drm/xe/xe_pagefault_types.h | 10 ++++++++++
>  drivers/gpu/drm/xe/xe_svm.c             |  4 ++++
>  3 files changed, 18 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index fdc20ddfac27..162903db99cd 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -616,6 +616,10 @@ static const char *xe_pagefault_error_to_str(enum xe_pagefault_error error)
>  		return "SVM_GARBAGE_COLLECTOR";
>  	case XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND:
>  		return "SVM_RANGE_NOT_FOUND";
> +	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES:
> +		return "SVM_GET_PAGES";
> +	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED:
> +		return "SVM_GET_PAGES_RETRY_EXHAUSTED";
>  	case XE_PAGEFAULT_ERROR_SVM_REBIND:
>  		return "SVM_REBIND";
>  	case XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK:
> diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
> index 56defc05922e..cebc9d8f6c13 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault_types.h
> +++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
> @@ -94,6 +94,16 @@ enum xe_pagefault_error {
>  	 * an SVM range covering the faulted address
>  	 */
>  	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
> +	/**
> +	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
> +	 * SVM range with a non-retryable error
> +	 */
> +	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
> +	/**
> +	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED: Failed to collect
> +	 * pages for an SVM range after exhausting retries
> +	 */
> +	XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED,
>  	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into page tables */
>  	XE_PAGEFAULT_ERROR_SVM_REBIND,
>  	/**
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index e7ba7b4fc9bc..2566a973610e 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -1397,7 +1397,11 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>  			drm_dbg(&vm->xe->drm,
>  				"Get pages failed, retry count exceeded, asid=%u, gpusvm=%p, errno=%pe\n",
>  				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
> +			xe_pagefault_set_error(pf,
> +					       XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED);
>  		}
> +	} else if (err) {
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GET_PAGES);
>  	}
>  	if (err) {
>  		range_debug(range, "PAGE FAULT - FAIL PAGE COLLECT");
> -- 
> 2.43.0
> 
