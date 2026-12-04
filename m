Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62AE606A33C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nv++Irb2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EEF610EBF7;
	Fri,  4 Dec 2026 14:11:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3B0210EBF7
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796393500; x=1827929500;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=z/0nGfT+RnEz9PYvoNBdepiOh3ouuwLVm5yAmLCiJX0=;
 b=nv++Irb2qZPVQ+rX8BW/+51c5ZNdofp4gHngvC8EQ2sZMeG5KU1fzbPo
 mVRwxe9N9W9fWwVpESIYbiNycw1sMW1oQ8NE6nodUfApY+U+EaCJKAic8
 aSDRfNyXQUcH//dqQ38IJE0lx/wZ9w3Gk9KOS4gT1EIvZkYazTusOgRul
 +Sy32JhogIJKH4/yJPeBOXNykHTzk30yL99xEm48mN8OW4IsAY0pu9uEb
 Et9bmV3xQYonOWtYKFnYxEoUu40jM2Cxn4wlUE1ozERAJ1wX/9lGwIJO9
 EjVPHs/jTr570rnMfgl90RTvm0dntKw6j81jW/1t382bqKLFIWE7Donjb w==;
X-CSE-ConnectionGUID: geGF2me1RveaIt9lCaLYRA==
X-CSE-MsgGUID: ilGfPCoISgmn6FiTf9WUsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5386331"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5386331"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:11:40 -0800
X-CSE-ConnectionGUID: Uc+EYwyWQ0++sNRu75oTGw==
X-CSE-MsgGUID: MXj0bah+TXiU5kc2SpqA9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14563431"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:11:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:11:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:11:38 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:11:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DRcTZSvdASwvfkwN0aGe0OSFYFJ56V2LlhL74cwD7xlFNp2zHd3PIHHaMzkewsvXSKupoeQlaDn6LFvGv4UAkDSMUesrChdDeCqxeG97hryVoKHQtcd0TnDAEtpqrn0RcimUgwrBiyRGxHfbX0SY8Crx3O+0xMLiUucJzphu50TsRKruNobR49odgDqH8at5yWnQ7PSmG5BPGYaErvClTrZ6nQn3tEYdY6utNvTTg9ncWJ/8wj7frUVpFIvkJi6ytRgzngRqC33rn7ZxzViYVK7wKTRYCYBaTj2clbysISYIzwqeNtMyBsR39EtYEae0GH6/HWzcl4leuYhsbxPurw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tcPpgv+TGTZ6DkDFxRQSr8sWV4aUtOH1XYCN4Ug/p7w=;
 b=mA16ofK93+TSjswNXxVaXQctv4aXJYNC/v9gEBG1pivBTVQJXELX5cqIRLDErJk9melTCdlqBWhwzrMVQolSftRqk6y0dWNULXNn4hKDIjIo16TPOZR4vD87YQ0qTwe/XhkOMq3rIelZYQWwfsiMKe6fy9FIKoKs7yZRlzuBV8FVZSfnvpcluYKD8i8DVzeKMoKPwOwjlQsZeDpYPnYsa110X6YzUww7m/06JqCsO9XmChPA/c/XMvYCJ9vS4Ce7i1VjeLIvHRjMRlkc4YN96SF+aURFb7V62iaf//4LRPMyeIqjRl2sFYOfU05ciXLrkJz9FUec1F23mUvRa8EN0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV4PR11MB9516.namprd11.prod.outlook.com (2603:10b6:408:2dd::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:11:36 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:11:36 +0000
Date: Fri, 4 Dec 2026 09:11:33 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Daniel Charles <daniel.charles@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Jani Nikula <jani.nikula@intel.com>
Subject: Re: [PATCH] drm/xe/cri: Drop force_probe requirement
Message-ID: <axLKFdZsCcSODTKS@intel.com>
References: <20261204041137.3798734-1-daniel.charles@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204041137.3798734-1-daniel.charles@intel.com>
X-ClientProxiedBy: PH8PR07CA0021.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::10) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV4PR11MB9516:EE_
X-MS-Office365-Filtering-Correlation-Id: b7fede33-155d-4e7f-5361-08df521081ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: ND3+6TsgqipGf7b1QLYlzKpvrAETnFnbForFWcNRlRVlGk2aufmBrQNddJhORXXtjvGa/mPEp2Zlrgq2d8LKEBbHNxcTCXeMJiK4keN+dbnVfYNOprPwQwbH63jzZnepM1iGeCs1rrfji4goDfTYWadj/hMVChJyBsaV+GusPBkEKl0RQ9VvPRZVW0EanWNJAoI9JUwl6lHMpWmuzsp4+xJS/+982h2pN/hY8DGGNl1QwN95p9Bsp1rsA/ldxUgrHbMs32BM+eI+7qAgrZp6qy2xHbnpKZ6mxbo2yGGv3ricDRL0hfgsdlikOuNhZbR43t2JxDJcNC3bJ9HZkhnt1hoOw+8FB7XTidfd7tkH2wYnEuOJRBpU1l7W8CioPiBtM+nCHcq03/sfMaNT1sfw2hQV2nymxAseY4VK+Ob99Oy3cbXAEkpDdZwhqKcxkMhqI8YE6ZVB3IjSd4jaRCsyVKCiyKgCSmN5YKbdIaeOiRKeKI0yyjceqYBodfJisCrOkcx8JzGog4xw296YIpD7nVEYvu1AJYw3Po/dp7P9bNnMr7/KIrdWB5zYVLor0oSJ3VJdvsfqehyrg9cFgVdfffoEUP04FewM/AQ2SLHEXXSLAYGldWWL0xvfiAq1vBZ5hCH+oQS4MJ4wW7ECPf6jt3Iap/KycHuknoC9qb/GcX8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?zSBzMaGIWUU/UfAWa77o8t0CkBrblG3ipj7xEDDu/kZKNI9mmc/JjG8o1h?=
 =?iso-8859-1?Q?/G1jOJc/36avFng+7kkRmsFiqE8GH3WTtGQ788SDG16AE6yHDjRzV5NYkF?=
 =?iso-8859-1?Q?WF0IsaZhK2V1OhlSKq2RvkPKnPnFgZ1uorr9opkHvaaFMHAV5ThhScrKWt?=
 =?iso-8859-1?Q?LN6fKpVy8LWlWxS9JBxTX42IbziDJ+zbqO9B1/48+HGCn5iB+dGpCYb9GO?=
 =?iso-8859-1?Q?QGTgh0c259iZ5FICUJOWNTQZ2cLKks6CRN+kQCbpyQpUa0U/e0EM/UqJW4?=
 =?iso-8859-1?Q?2uiIbuDdtDbccgyUDkZZoxIWwkX9QeWb590aM/p8V9YAX2+Uok4jNBbes7?=
 =?iso-8859-1?Q?/0BHbS9dbO3BK8mBcWXVENpaccbxCC6KF8vsklUeAcZun9Sd2a2n2xGcGS?=
 =?iso-8859-1?Q?gmLTfX32w6J8dzm+l6tU6WLQuCKL6KrI9yc8iqCI+j0jXfvbzSxiwiF93I?=
 =?iso-8859-1?Q?lLpbgVj/1eFGPt2Yl2cEKiZ2OdsiOrxt8Xq46v9s6ybiNYjQaAuzAGghRA?=
 =?iso-8859-1?Q?MvbD0amxopKaREel1IZEDzZwzhlYiRV0NjjWrzNOWnKtkY+jtUFqWu/KlY?=
 =?iso-8859-1?Q?1wu2oCthTkkaLNk/u7hOJNNtvaLiF6WaD3pXXctMGb+2HViWf0tEzN/o12?=
 =?iso-8859-1?Q?75yHuyOzKenVhtknvSGEP9djwwqX7dSXzOV/0GS6HRM3gYv66RkdWG084z?=
 =?iso-8859-1?Q?3OrrikIkkd5UtQRehmwLintM+SPMy9CJqpIFR3k2oyNcOSSF5uoEBcA7uQ?=
 =?iso-8859-1?Q?AWDdWdzJO7+kxT6/aj1/0gjb+26ur3MT2FLIjG9+Qetp+BXNnGM2ELDyEU?=
 =?iso-8859-1?Q?yaVwljWoKcvdwqhgMB0QDf3eAcLzeRp9g9daF4KrlsF9PtdkuAFnbiOaHR?=
 =?iso-8859-1?Q?MO7gQNPOlwGzwcjaVWUY9/kY4X1DIQfa/PChPOKP6Np/LL/sM5sW94OoCL?=
 =?iso-8859-1?Q?Ax0wNJPnvJC0r65hF/hrkYEtGNJFIYqoVp2AmMw4yzoycvjJiMTV/S36iy?=
 =?iso-8859-1?Q?5n8GAWe7XNdPQdja88fxbaCcg5JRM8UC8gHCIu0+ZcxFnJmNcFhUNGHc7X?=
 =?iso-8859-1?Q?AQLgv1Brmk5CEwjvSUBZjGJw5pC2gtCRs1+3j8T6li52S2Kset8eTt+zp3?=
 =?iso-8859-1?Q?wrCQkIDEcKi5VUSyR1A7yR25y56/T1ikKuxj6y3UY5X7uvBpXn6kd/LkNg?=
 =?iso-8859-1?Q?aozBE6irS0u+JnCR2w/7ZEb+RdLHEwmPSeaJ1CRAyDLHEbZkhIEt2DKxg+?=
 =?iso-8859-1?Q?nq+4EgTWA7E6byJTQKy4EpLbnEwMY7QiJ12IEg6g09/H6Qb4J1tT8zD0pc?=
 =?iso-8859-1?Q?GLAuA+eQbi4arTNAsjIDOQi574qXMyQIMN8yfp2AQck94Pw4dhahrsKxDp?=
 =?iso-8859-1?Q?xt4a883ymnm62bfDgVD5d0ESRdBFuvCqqFE0pO3rwmfY+ngob/s1NFOkSh?=
 =?iso-8859-1?Q?TyvCFi3SZbwHKvSzhjyhWUEEEhd3j4//DEkjVjdU3nThqL/m9Iip3wv60A?=
 =?iso-8859-1?Q?WNaooM4sftujF3eaUg1tNgiZxP4ophP87nbGYqWSQTI2qcGcfSCS1Kgvua?=
 =?iso-8859-1?Q?HF2o/pOHTfsUCHFA0fHTQ2Gi/QEZyWC6785019sApUc3QQ5Vkh1qAVBPLb?=
 =?iso-8859-1?Q?LPmvC0tdt97bomE9mIcDMSrCn/n9YyTPml2naNmJAHd5auOsHCOpJf9xOn?=
 =?iso-8859-1?Q?nMzRpvsYjHR/uqN1uKsq/pCODAnRwOoo0I9nL7AlGKhcLpTi/L4vFeKYlk?=
 =?iso-8859-1?Q?AFOXM6mKrtVfDAjySED+gxkTg6N+93464TDXcXkEZoKRN/hu6De8ddqORP?=
 =?iso-8859-1?Q?IH68ADnogw=3D=3D?=
X-Exchange-RoutingPolicyChecked: jW9WdYUokvlFoVDCeVb+a8rot03YdrI4vfqmKGvOXYnL8EmBchQDrMwdkICs4uO45OYKb+JWLjCUYF7JLTe2azgLpruwz4q09ek1jx49dPfC3FNybiuax1QTM1v8QYUGHqU4lcGckvGXe51a2cBMvk/aidU2qCeXVTICDi+PwicnEq+mU/wa7Yo03Xpb7RSWfHb2KTs0sVuJiFfAEawdfFrXNPJ2Z8mLTXeT9QdlsqkH6LCXlf78X8Iiue9FUL5AOYv+Fl+IN9PAKAFmvPaNIqkBnQZwbR3WiUwAMw4IDjDeA0wZl6ICQcdPKCo5dhObww3Mu0Ui9aOljGdfWG918Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: b7fede33-155d-4e7f-5361-08df521081ff
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:11:36.6919 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wJWUgjjWUQ8DjRD7Rg2hYBnjS1Ke3e6if7QdijnUiMfacBmE5w/1ssAm+/EenNckcc47ipPVOFHgDolzQDPs8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PR11MB9516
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:11:37PM -0800, Daniel Charles wrote:
> Enable Crescent Island support by default by removing its force_probe
> requirement. Results on internal CI look stable.
> 
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Base-commit: f9b8124c80c95744f0510148991dab1a3befffab

$ git show f9b8124c80c95744f0510148991dab1a3befffab
fatal: bad object f9b8124c80c95744f0510148991dab1a3befffab

please drop it and avoid anything like that in the future.

> Signed-off-by: Daniel Charles <daniel.charles@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_pci.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9a88520aae3c..00d66ae15407 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -508,7 +508,6 @@ static const struct xe_device_desc cri_desc = {
>  			  BIT(XE_LB_FW_OCODE),
>  	.max_gt_per_tile = 2,
>  	MULTI_LRC_MASK,
> -	.require_force_probe = true,
>  	.va_bits = 57,
>  	.vm_max_level = 4,
>  };
> -- 
> 2.43.0
> 
