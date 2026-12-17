Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5629606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 06:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pa5cEiMN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 692F41120BC;
	Thu, 17 Dec 2026 06:13:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93A691120BC
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 06:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797488024; x=1829024024;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=BDYHNuEdY4i0L9uGTVsrI6q9LjApWi56pwKggewZS1k=;
 b=Pa5cEiMNa3ifj1F8LunZFNXvUFUrL8s6z1Ynug1cSulzxHFJuVwvB3Xq
 D7IUI1zIWxwna1TANZrnKxviPibneVEUwXHjcwXrmJzoVl0ioaxfw/oXD
 vrqDWTE7JI51BcHSFKspADm2MVANHQebT20MuWQjD3o2t0fl0+A7qiC7A
 Bky4oLx6oOxaKjjvMnSoI6F2IXELJmq0fnZE+2YcY1WP8cGau+yATOhXc
 KUBpe8blNlSynpaRGMZ8gyI2g0ygBXfo/5V/CKeqvIdQyCkxJrexhg5Dv
 Aquv91Bd6/j9/sVZkzpJ7gNo02alEuYSTIuMI7zViBlhh+58LTanil3yC Q==;
X-CSE-ConnectionGUID: Bo44XQ73STmoXsm9Ifnxkg==
X-CSE-MsgGUID: EY4ePQNHQOmln1yjxnc9qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6734439"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6734439"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:13:43 -0800
X-CSE-ConnectionGUID: ZgMNgP1jSh6TPoS5M6+BLw==
X-CSE-MsgGUID: R4+PK3LzRhedhjpt7Qdq3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17672977"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:13:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:13:42 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 22:13:42 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.68) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:13:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MaBJnMgYpMuVcIH3J3fbMAKPqYSQp7GatLOScTuHaIjCflSSvsv+TXxNI0S5c/ZRSAUhGDlOcH8ghxQhNP+sqtuvFsq25++b/4w082mfREKSB/2Cbw1iRZslZ2y/xiNVksAee4hBwp9ejTwPeLl9JYVojoHc65+HRbPg0cRmIpbBlQXpUqlpQl9UUF7oRzOC5yVkWQ8gVA8VoA3hjEfWpM4GjDdjl9wFnpiY/Jyg9LIPLsqRnc86seHXzukXHR2GzlntyyuYp0uOLyHmjgzzVPuB9J1y+CtarsY9GAdXLJRuFHf/g1WVDAOaWDvv42YJTdYLFEOJ6rBV9vOad1LhNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EZRqm0IajBHZ45+lN3S3W16OnT+LWfGxLYINRyjQdh4=;
 b=kKoaLZAXlBmeiLhtmJkH9VH/CNy+CqD9tT08budf3DY4O3ODiX1TA8ZZhGuVaY293kVB9rkDCAFeca9qFl+4F7JBkfQ953WLmUIdRc1e3YYlFqskWQO/vcf88P6b208Wk1BKUaBDA2+uFXoxjB3coJwed2nsLVsAQl4lMKdfWwxmqGNaHzCgbbHgJSES39D/w4pl3ooAet2OHMLr1dZ1EXM/t9i2HW0/wqR7OPv2sLFEkONxO6+mwc736X+yXrvlX53VSgtfrcygRqc57tv64/J1BrEDfftvnVf/BARjcCWNQPNldVsJivjn7QFtLYkUhHkW0Gp5rg6tbdUuhrqyig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB4960.namprd11.prod.outlook.com (2603:10b6:a03:2ac::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 06:13:39 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:13:39 +0000
Date: Wed, 16 Dec 2026 22:13:37 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 4/6] drm/xe/dma-buf: propagate xe_bo_pin_external() errors
Message-ID: <ayN9kUvoXxnormAi@gsse-cloud1.jf.intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-4-0c580467a11d@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-drm-tip-v1-4-0c580467a11d@intel.com>
X-ClientProxiedBy: MW4PR04CA0245.namprd04.prod.outlook.com
 (2603:10b6:303:88::10) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB4960:EE_
X-MS-Office365-Filtering-Correlation-Id: ed10c757-b001-4501-31f7-08df5c04e471
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|4143699003|5023799004|6133799003|22082099003|18002099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: FBjyQS5OfYVe4qUuzN7fVNMMmLKublofNhUgFv7GitJX8nMmR3thSuPkMleojgmKABq+/21KK1neZHOdEIQBlco9YCMppNJPi8BFnPD/VEFrj8UR0hMIbZk4AhUpmSlTde+gqaOyvLa76ZKPjpVUKRCP6Yzyo7lrPrQwM7+QVytfLGrpJC/F/RyFNgS1b8zqf8vOtolSOMOMG29Hz340Df+abyJvV3sIUvN7Q+i/ji6wbHq/kXLNAnZ2PO/8ftqU5ds0qPBTxSCDERa99/bjZZc3jIxVCMaE0uQEr/N7Xlb7eCSPxtpx9ieHGtr+8BjvTohDOgb0S1lt/C1UvuMEgtJDtwjBNPIddpPtM2sHiYEDQzaqbNkNacg+4b/ts3Yas6WsOgIOWtjhXlkSA+lsb/rupmulStETIJv2furumyjF4oIQwi1XfHxooEyB5ssEbNL86YNFkZsBf+Wa9RT4GbEyUsZNFD2cg8xB+aU9wIF9CsJ+WuhlkvZH9C/Op4q8pUwrzCSM7oZSfxgnnCGDj7Ydz8GSFj8zi1ow/cH2eNyYaM8geFM7qx7cwJYIBjsPeq0UH/eAh6iirZTQ0YFvshkFuT47BsXLNyngvIO3HY8nnyJLrGOZq7kivDh5gu5zQf6dY/+DTiYtCi1+AApx5C1rszcbR9JPYW9itk5dibU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?0Dt6+yBD6Zt4bgKQ3qYaaDVR1IVlGANZ4El+aXZiXEM1tZHLTl3Uesu8tm?=
 =?iso-8859-1?Q?PoQ/ChGgkvYwYdc5v58WSBj7Xm8Mu8KKX14rnWfaMO5+Vh9B65tXUIlK79?=
 =?iso-8859-1?Q?06a/z246c2euHyLC+WWWxeommhy3es2LymbCAJneSNZW0DLvuReKQjaHcr?=
 =?iso-8859-1?Q?VLiGZXvY3jQ+IgpM3Up1nObql8H9faJmncm1XzX/nRlmqsk+y4AavD7WYA?=
 =?iso-8859-1?Q?TOMmLwHRg1/S0X132oFw4pCrD1r3tVaDW6PUrOGoQFvjiTPVeByzd0H+5E?=
 =?iso-8859-1?Q?nSjlUeOGgVxDeyAYWuct9xeVVax6KR14KGY7yIoCSzIAkfKBVEywhl3x2B?=
 =?iso-8859-1?Q?H15WrCOD/f0uaCrZj2tPFqbCEsAc7L2B8ACxuPxXaUPm+Ar5piCiMEVy7K?=
 =?iso-8859-1?Q?GYWlGrfg3VK+fmhm0poxOybNZ97DvSGtO/RpeNy1whni+cekvO6+jz+FTo?=
 =?iso-8859-1?Q?9IKlp566l10O0FYuvEDMqQPhOhSkYI0YJCyvVGvTKVbqjKgQSX+qXZD5cS?=
 =?iso-8859-1?Q?6V/lyzVmMNEiM17uCK/tFf+qa92XI+sWXY6HYkg1DqzehSBVgxXLyMg4cC?=
 =?iso-8859-1?Q?3kr81TLgCkRsvoJTmdewjtbt5ztIOdH9F5muwpR2Qtvo86X4rLmQtf390b?=
 =?iso-8859-1?Q?+vSYjNjVuFPFjkycYxca529TZtYIYQiD9q3+NaD+ZtklMG1iG93qZEF5L7?=
 =?iso-8859-1?Q?6en2WykXpGLmafwPkOTaC6qAuQvRAug0ur38T3L/BJQ/mfo3oZG5aC8YmE?=
 =?iso-8859-1?Q?zT9mZCRvOKksVxUlZYo3RZFIBq6WzSFWbb5IMXpWO7ike9dL5tqoWjnfJX?=
 =?iso-8859-1?Q?JzFhZ24pHfQT5gx0qcqLc288FJ70TMxCTGwHeHg0JVEyCKZ8hEZHIoYBUU?=
 =?iso-8859-1?Q?kFlrzr7Ew+hXw5W+42zpE84qzwe/pBvis3BCBtzpiJ28V9oeW5qlcGMPnu?=
 =?iso-8859-1?Q?PSYjg6oN6yk9tn4xIbtJ66sBRAumMubQrUcVT31+a3Jlt27S8kbIeUDkGI?=
 =?iso-8859-1?Q?T6JEPRxCgK4Z1jMMMJZ8RMtEv3ngLpS731l/Nc7XLh93WMrtLvV/LIqkYt?=
 =?iso-8859-1?Q?ocDusyJeDF96WB7WwykcaiBEi44Kei97EfLNcXd8l8+GAbJukFE80qN/F1?=
 =?iso-8859-1?Q?YA4tVD9XsOL4xIiqUSTKHee2hTvDOcyZUjn1EPbWnMnTCvG0nOrePAvons?=
 =?iso-8859-1?Q?xllO9Vn7Z2DVLHip6Ncgb5u5vvQqwjf4y6Aw7coK3HYlRLqMq1rZBcH+Ci?=
 =?iso-8859-1?Q?5JuQIblj9SPNj6A6lG3nkySOz0hIV5RDp9kIZc4GIT+gIhy/JgVNwiLRld?=
 =?iso-8859-1?Q?NEavZ3szgyuoZcHMwQbUfHZlkV3BrB7ii4F/eXWGSkg6nBsvoD+Dk/yE9K?=
 =?iso-8859-1?Q?Ydq8eAaA/T5ldEdWSqnwG5TFec4WPpQcgoDDCMq+NPxD0EHjJNwqfz4aRp?=
 =?iso-8859-1?Q?Q0CkI3InsH0x575OnXtWZEh2kOFuuTabk3QuhJuCsSPetgqQVjKOszUBZy?=
 =?iso-8859-1?Q?YNg+iWeUp65EtctECNFFJoe7vVGSqTKauX42ayV8BkVZl4n2z0vyWZVwo4?=
 =?iso-8859-1?Q?MiP47b06hAMdhdvcF9/35vJQl80vwf+pzn8vFx/aQK6UsdG0dBL9bpTuH1?=
 =?iso-8859-1?Q?f1jcBkgG29a13sRQUjHFaGDaDqRZnWnAO/O3BLfwiumEggF+Mz1fEIUT+k?=
 =?iso-8859-1?Q?vQhfOjLQt2M/+mb/n2cmSFBjjzAolALvNvGYNc29drnV/kOWZ6GtX8/9qL?=
 =?iso-8859-1?Q?3dTWRQdWSqhXb4TazkLMsqU0XmL0HoGWoQnbH/AGwUVt6PihWsK6Nc0xh+?=
 =?iso-8859-1?Q?SAmGjrK8eg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Bs2MdPtGWiEIpevM/IqxATtPXvbf2Uz9AQeEyJyCuXC5ognqY2GHsN+4fRIqFAlqNag8KaTvRctzDeenFLvSJxvbv3C2yUCHBIFGPolCYMXja7wjWoDD4vIhlHyQpIX0ri1v6GEaw57Jpts0J7ILtETzkaMqg/l1/EEpo5myHq+aohCmepAjWN8D+qJolPQaF5CIBl4jVnZ5Ly6Z1agVacF9Ukg8lLgpTuTmOfOOBsUM9YiuJqbyCtxBzx3qVZuiId4EswCw6PnbUBa5W/tdtcFMR/EhOeFRpBNgE2sz5u1xCP8fbE6oUQ+nybJgpVrAl0397WKKdogXYtGxhRx+Ww==
X-MS-Exchange-CrossTenant-Network-Message-Id: ed10c757-b001-4501-31f7-08df5c04e471
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:13:39.3383 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5LEO2MIZ+6V/cD4xkEX+bGuufOjTXj6AWfjHQO2Y990/3w6ozttj3El2Y9sCxbQlWmKSqWRh20int16G3jgmdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4960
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

On Wed, Dec 16, 2026 at 09:44:17PM +0000, Matthew Auld wrote:
> When all attachments are P2P (allow_vram is true), xe_dma_buf_pin()
> calls xe_bo_pin_external() with in_place=false, which invokes
> xe_bo_validate() on the first pin. That validation is interruptible and
> allocates memory, so it can fail with -EINTR, -ERESTARTSYS, or -ENOMEM
> and return without pinning the BO.
> 
> xe_dma_buf_pin() currently only asserts !ret and unconditionally returns
> 0, triggering the assertion on debug builds or reporting success on an
> unpinned BO on release builds. Return the error from
> xe_bo_pin_external() directly.
> 
> Fixes: df636bf28366 ("drm/xe/dma-buf: Allow pinning of p2p dma-buf")
> Cc: <stable@vger.kernel.org> # v6.19+
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_dma_buf.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> index b23fcfebae5b..5ca06b769ed1 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -114,10 +114,7 @@ static int xe_dma_buf_pin(struct dma_buf_attachment *attach)
>  		}
>  	}
>  
> -	ret = xe_bo_pin_external(bo, !allow_vram, exec);
> -	xe_assert(xe, !ret);
> -
> -	return 0;
> +	return xe_bo_pin_external(bo, !allow_vram, exec);
>  }
>  
>  static void xe_dma_buf_unpin(struct dma_buf_attachment *attach)
> 
> -- 
> 2.56.1
> 
