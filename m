Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7C3606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 23:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MN2zb5y0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F03910E42D;
	Mon, 21 Dec 2026 23:12:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83D9510E42D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 23:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797894717; x=1829430717;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=H2sw1ucMPYXif5uXCVu9YiigA3wwwVbxO63tJbaJ/no=;
 b=MN2zb5y0D5HcsUOYpXTQBnR8eaCfYbPBgz8T5jpQFZAbXEz30IgO4Z/U
 RAoGY0GwBO2nvshF9DzvSZhoDRAj+hpeCkrnxCrh3Lwah8g3RiaQN7dp4
 xScvxY7nfCgYs/NFL9uYdxuyeFObzMmsWNZtyiwKpWyQzEJWFBC/OGFB3
 52YobnZpeIOCyL+KTTwIVOLjKRgPZbZWeBOxhJNllXuuAmK1VrsaE/TVi
 WYvnw3UUR/ff9biwkflEbOtwID//wVziNVP/icPCx5qURCnUzvgXz3QFd
 0kf7fSP3qAe50I5YfU2JLl1YUn6fMkJwla+gtnGNrNcIBu/pg+dqf5tuc Q==;
X-CSE-ConnectionGUID: BsaW0AcxSMi1ZNARofxW6w==
X-CSE-MsgGUID: 0h6W1sZxSpulh9eMit3DEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6990391"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6990391"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:11:49 -0800
X-CSE-ConnectionGUID: VRYAO8U5RXSNokadD6rE6A==
X-CSE-MsgGUID: PV9JNdMjSAi2MXM8OnLmPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18769695"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:11:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:11:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 15:11:48 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.54) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:11:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q79U5Zi125ybZkKjnhROYKGLIDhYTkjp0raGqKD3nVzml/qF5rKPYwAdVDYm8JPa/U5V74hVaDKv5tZbvt0HeO5XySXaHGuKbBznpezLA6Y/Pg3VS3XmPI7mBCjV9BMp83GZlzNO+/MuuhrArILwRs33OCBTgD6+k3TMs6zb6blzbUiLqY2XPmXK5+IORDmB7o2vxbqWprNXGpWiQuoZievS/ZhGpAp6LXsOcricKPD72rr5T9OosDmN5tZKPqpdQy5Svn7P6tBf/b2SfO+Fw+Qw0XvtIPJysOo3oCgiFTa7qD1/hk6ngAv+fLyNsYku9cRk79ICmgyuoPEnYXm9qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H2sw1ucMPYXif5uXCVu9YiigA3wwwVbxO63tJbaJ/no=;
 b=fb/SzQzVoGttkDNIfOHPcm3AoGsd+6CZy521QFqErLo45uEffL51qqWqYtFpur9wXIa0SLMYhYbN4ZWm3e05NHAE2DaVafofcU1xtcXCvjGhvKSZPIIpKd1yTuwvWwuwKdcCl/zbp46nFrfPgiHK54E3tzHNenc1vFdu8fFInfyuR4Ic7oKX4Zj1H4gj2C8XhqCZcB5oaU5UeZue6uYazaUDbvKM1o5E0F1M7J8jrjsgzziihNKoJijPhpJ9WNzF9YkaAiaA27UiNbwDIweoaQbEvZoQquaou3nsKI8rAIpbh4MG8bq7gLgl1zObls8acMyjbShW7JvODfxDRiM0hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS4PPFCECA32305.namprd11.prod.outlook.com (2603:10b6:f:fc02::51)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:11:46 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:11:46 +0000
Date: Mon, 21 Dec 2026 15:11:43 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 3/6] drm/xe/pagefault: mask access_type for read-only VMA
 check
Message-ID: <aymyL99j/L6MEk7f@gsse-cloud1.jf.intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-3-643450ccc271@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-3-643450ccc271@intel.com>
X-ClientProxiedBy: SJ0P220CA0007.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::15) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS4PPFCECA32305:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f28f1c8-e6b4-42c1-2808-08df5fb7c8d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 1egT5mAsgdoixKl5C2T15DQ+WZazk+7AiFSNd79oeBSgQ2yixPIIh8LVYLsUt9LANIMVujYOpRWsnw2ro9Cv89uP5g9EZaXvE2FglSgBnmb+QP67HdQZwdVdepHSI3cCj7ivicE3DnCPaUZfib3cgTgPp4j7x/KgxJSKkxm5u7eE9OxMqEYwG4HjYll/EiRgSu9Cwd0qpfhm1/3oWRvkh8vSHh/qGAI7HL1p7kinPfqvoQs055d9tIxepGyU6YAlg3AniZ9ykhQumaHD8b+m4vjqoRvi5NmdusQTnItxVfFK5SSRV46HresZUvHDkGmCG1grbA0gkT9q0Uq+nS1RehRGZbU4wgyAmpPnvMGGqlS5gdINUnlQPugM0wPeZquDQrz58HDG94C6whz1FnBPrg8ncv4dERE2OmnkfQpzWtQrSEiYu3j+5rX0SLv7ITGpEj835E2DqaIV5LgYC0lW0hhlZyFoCnRpxpZ2tN5TxgS68FXUdHYQ5RgEpeJLpL0QGUd02Oqr0cIRb1swSsrFqlnZQng92Ik9v2GVDm7EQIgnitGejh8PmS65QBpBqysVmQt6ZdQRFtUSabtgSmt/rfr2/9N/Tl0bD4F4pwR8FD84fFJYTBL3E05fnK5WxPsHoViqXtOo7I6rsN3UPV1cfWig1agodQkQrDHoWgCeyb4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?n35P6RgZyf1Bpv6UsnHp7RtJnb+BoGIW9sgiMMdVOYPJldjzPdp5pUkiMqpg?=
 =?us-ascii?Q?Z7cTfurPFGhzSps+zI465Y63SGh3LyUwvcldjY1tE4X0LqiLfnbpZNo8Pr5a?=
 =?us-ascii?Q?k4e4E1GufZoINp3i+ZRwChDVDpOfhgI3GXbbvykkRokbl60AMSiZtr2nEXDH?=
 =?us-ascii?Q?Fje6fhw7OCPt7D5uRNFe+GWyxgG/7hG4kciXS/zxByM0XR8S0cn9IZT9ASGC?=
 =?us-ascii?Q?niI13mhWAzyjGAVKoPg9S6mw0GSlVFlGRFbsoUuT5S/KUNB8H+6iBs1zHO+f?=
 =?us-ascii?Q?C/ELmBKa7H3p5ROh0Jv959FIuR45ALcqgTNXSfmXev6GB6TY5F7UnMlIROKO?=
 =?us-ascii?Q?MzMK6wLwrbncXPwvjzWe2h5CFkdeG154Tdmr0u/Ul4GKhzrOoPiMRYlVAiNz?=
 =?us-ascii?Q?2fQ71b4XXM/KL5fus06jhF3CdM/tQARgLKR1YVETNPUUGnJ36zqO0c0Lup6f?=
 =?us-ascii?Q?/2LkB8sKt7K9GduIJBd5rbhEO9VMyYwHJQFSvRDN/fVsy1whBV9mquwBPCud?=
 =?us-ascii?Q?2qPSRVy84FZuCTs81IxE6CAZCOy3tnZF8qQoYVXq0opAMTMNZgkMgbBxHkGg?=
 =?us-ascii?Q?hm+dhtDPn3/J4m4PCq66vddDOLGdpRN5UVswndQUWsHGvcAvUixX7C2QjJlN?=
 =?us-ascii?Q?FDxjJgXopVXsJlu9n2j4wELgnnewqCzcTxS6cAthQ3qugYBYaoIXVpjZEqqE?=
 =?us-ascii?Q?HNOkCom2LhSXWfbHyRPjvJzf47IvMUzp3X9TPJIOd93xNMBm2nbkc/BdnqDC?=
 =?us-ascii?Q?M8zV47gLhkH409y7qWchER4zvPmKboKhaE35xHW4RSY+WKeWnAzImlTT19+1?=
 =?us-ascii?Q?AmuOKyQa+sGTqrCyooQB/pbK51FU6V4MkxwAVLCBfLI/mlrSkoesrn/Ayod5?=
 =?us-ascii?Q?VbmbeTLjEYkxBpeXIHj3+AF4ckIhqTLqIgZAx9nRUxRHtJNgvBOEFpBuiBIZ?=
 =?us-ascii?Q?KwoVADePt6SM0hua0g2dzjV02FaaswDDqOIPGlj8mNjwMhPMJDo2mL7tgHv8?=
 =?us-ascii?Q?XkK4MZXkKkbK1ZqdvwqSSEW6a34e7L8qFKQRa4VK+5A6Q0H0GciV4FrqE2Hu?=
 =?us-ascii?Q?eJ7XSXNBgWydDZdlbldQ1VgvDNK++TNc81DjWK8qiQ5AojBPV44gXlihVrFR?=
 =?us-ascii?Q?8BXDBj28CMtm930cgf//eD9k2/EkBtOdx4Dfk2XUJD3Ucawibikp+TTMx8Bd?=
 =?us-ascii?Q?zPqy0drJtAFz9SMmNLt9C4frAuYuXS/9IYCeT8vpvot3SE3J8nzBYf1+u8PE?=
 =?us-ascii?Q?M/3wydviWp4uJqrDoObeAp4/2aQqzWIJ3zKoISiyNOujdBwftNp7VrrXBMkG?=
 =?us-ascii?Q?KDPtgd0ZL6X/oKKPuxVAk09lN5+gwVLXs5/SatIWFezOcvKXauZ0k+0QGVru?=
 =?us-ascii?Q?y90EnDYfq/OWA9CXnRmEWX+R3DDcnkjD035AN+oBTvQtS8siVZP1XpFNsVv/?=
 =?us-ascii?Q?rRR6AQh9jmPQxQDeKuy6Fhz6BSZPk+GIB8nyDJfHPr9UwWYtQ/UUi2AcI5Tc?=
 =?us-ascii?Q?/oyL/a7VYf/Vvb8CkXV90UF1bdu1BxyvHFcY0D2zwBF+25WZaoxdYJwsGRal?=
 =?us-ascii?Q?vwkFoSMCJxIAftrCAkSHgidsyYxYBGDrwyovFPVYqiCbZd8uufVmbAyrL0tP?=
 =?us-ascii?Q?GUs79yz+nHhz0zJIkr7EtexdUNwDJ15UZ3mxl4QkHqi5DgyWyBzrA15QqTbH?=
 =?us-ascii?Q?In+Uv3sFiXp/tIW0roHCUKEmx/KQ+R/U5Ftm1dqNL7ek0+8GFHNQ7adu1taQ?=
 =?us-ascii?Q?idAZxQhEsg=3D=3D?=
X-Exchange-RoutingPolicyChecked: BWXTxMD3GV+qPFPZDU93WTtGm9SUHYvTJRN3+Ti24jU62Tp5suto2c99Ej7dSUDruwaHV5zyQze378Nzp7K4lBNClvtNqjzSYjM4iubA/Lts/VI8swPpPSrIBecq6fp7QEvYTwfwd0w6wkKE8n5HrMYr9f1BakMr4v9DGO53pQU0i44skhonFuqsrQ4BInEibAdV6Jf6HPq/gqZBAYIiT7QNvekW5wyCnzaBdR9hM9cBjuJpbOogkalsM6/O/Exquyb+yOLRLR50x7ZANG8Hddx8St3HYQc4YiuOt7JP0uIL7iMKUcQRYL0tDY+2AiTaGWvfsrwhHWHTgDhyNBa7pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f28f1c8-e6b4-42c1-2808-08df5fb7c8d3
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:11:46.4717 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0xXxsmwVnCgetB4J3eWIjooMQQ91shopPp+NpUhSe5vzRSeZwkkZRMtso37GO+M0h0iCdD0ojgeDEmbbKBG9xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFCECA32305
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:49:30PM +0000, Matthew Auld wrote:
> xe_guc_pagefault_handler() packs XE_PAGEFAULT_ACCESS_PREFETCH
> into pf->consumer.access_type alongside the 2-bit access type.
> xe_pagefault_service() compares the unmasked field against
> XE_PAGEFAULT_ACCESS_TYPE_READ (0). With this it looks like read prefetch
> faults on read-only VMAs are rejected with -EPERM.
> 
> Extract the access type with FIELD_GET(XE_PAGEFAULT_ACCESS_TYPE_MASK, ...)
> before checking against XE_PAGEFAULT_ACCESS_TYPE_READ.
> 
> Fixes: 714ee6754ac5 ("drm/xe/xe_pagefault: Disallow writes to read-only VMAs")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_pagefault.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index b63975e7d58b..a2d951dc2bdf 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -319,7 +319,8 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>  	}
>  
>  	if (xe_vma_read_only(vma) &&
> -	    pf->consumer.access_type != XE_PAGEFAULT_ACCESS_TYPE_READ) {
> +	    FIELD_GET(XE_PAGEFAULT_ACCESS_TYPE_MASK,
> +		      pf->consumer.access_type) != XE_PAGEFAULT_ACCESS_TYPE_READ) {
>  		err = -EPERM;
>  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_READ_ONLY_VIOLATION);
>  		goto unlock_vm;
> 
> -- 
> 2.56.1
> 
