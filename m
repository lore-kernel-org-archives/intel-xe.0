Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95877606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 22:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jnzffkII
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5391E10E366;
	Mon, 30 Nov 2026 22:37:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10C5410E366
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 22:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796078242; x=1827614242;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=7alMvhXEwf4Z7J5gkUT6uiBbbClaSgd1xyK3NPKShpc=;
 b=jnzffkII+MNOiIvSJPMnJEkhgHVNYtcwIOthlXEynzAq0ifcLGYh1+QE
 +76klBDMlutuzzP/i+quTf+p6L1HfXQZcfV4vKdCNsHby/6ZUoqip+meA
 W+AaYPKCZq5lEMG7bU9Kd6E0hr5ZeOEAwybZiISZQl7mTdz1c4GhXOk0n
 pTo3HJzCPLTOn0U3OaORO4ZcD/R+qgWSa/LR3IvyGUQg1az1LiFzHC08N
 eJwQ1I+Kuev1NIZu597wwxF8i982nprCIYvxnH/6UNmcJMau8gGZOwW+P
 R7QSziqtq9EamCXHVhtQim4vmtXB4CqnQn8MoiQM8LdQgOIXvW2AxKcnP A==;
X-CSE-ConnectionGUID: +XQwhis6Svmv2W+eeW83Fg==
X-CSE-MsgGUID: Vp84lI9xQzqL1UQUMkvg8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4949044"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4949044"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:37:21 -0800
X-CSE-ConnectionGUID: XH4b6ykxRq2+SCVRdpu5BQ==
X-CSE-MsgGUID: l207OpMKSEeks3bUbEdX7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13034275"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:37:21 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:37:21 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:37:21 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.56) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:37:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jHDoROkGsJZwH1ECkbl5oT8w8tOX+Rm+j56hW91e/VWyr8ODMV1UVIkFfwn+gIeip2cZkGRYhMDfvZRpT6FxRFca4O/bCKIM129g0xn47P5x1Q+vl28XuMDzQUs0R6za7Y5v9GAKdrSw6zDPJSrSDJTAbCCFFbra0sP6GxT8sy8lgiJY0UCdzmy2GAnvV2W0oXbvrLMspCs58MBZ7xVD7bAVKcnCPxrfJqJVLHCAGypKxkW032t2P7CzQCfe/FLgtxW04lk3JONoT25glCEuARKLqEkqYtT2frnHR9VwEZpeGjrfHw9uZTAQZBdnorWgEDsRr9HVUraJT3rDf5P7+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7alMvhXEwf4Z7J5gkUT6uiBbbClaSgd1xyK3NPKShpc=;
 b=gi319BjYB5Dl4jj+C6CjTiYht1tIU88ZCMXFwPQmYFMI5awdhOnMEMk41ceXZs/NYQgFxaTG6P4wYva+YfDEb2HDBpaSdFRe/kgVgag51lH0qc6Lombt8CZwz6NgEtGCGHlCwx/D4OrmQJMoxvOTIIR0wm4JJN8Y0l6zjsjSf5ztL//nbxobtqqWUcuEkcBu7Soy4Z8Y/9VBCjzNaXtDsu01TkGY/7caxD4DA+xEK2qhi0DFfTMikaCbrtHgDVgXxPsd7+LeAKedzPm+qWFPrN0WohxP0tBw1ETf2JCPCoc+NGNeb7eTdUDeDTEnqW9K08rJuRwNttlY6kNb9jsuIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MN0PR11MB6206.namprd11.prod.outlook.com (2603:10b6:208:3c6::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:37:13 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:37:13 +0000
Date: Mon, 30 Nov 2026 14:37:10 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Hold VM reference in preempt rebind worker
Message-ID: <aw36lnP2+sZFjOVT@gsse-cloud1.jf.intel.com>
References: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
X-ClientProxiedBy: SJ0PR03CA0347.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::22) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MN0PR11MB6206:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c697143-6b90-45a4-de54-08df4f327a79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|10067099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: P/1Qli6YOTpEJn64qJx3mftcp+z0sIbBbFe+iD0pCpLIlQhoidclN22ri2ZDYTrTOArtUV8BTwc0hs7vemGzrF0cdPEPdUjCud47Wk1VjVvNDWLRy6TziX2QBdt0/NkF0wv8jNyk31tRj9JhWzJRMdLbUAQmZwJN4U869ufnM/S2gZh83YGwZ4dNEM1CqfzNQ7DvlKIaOmAr9Ob++tYEAVshPvZYJ/4EB3f/0yHvH5oGLIutP/BHNj60KXBWE5WzSARDLS7Okj09tqgfX0HDbarTFRhZ4rEkEw5WLBcaV+IfhpWTz1CUF66BIv74zrO8Wjp4MXwzbOJM2dQJVzYKthHXZSnk+KmRwlfkBp3Jzx9lGvgNnh1LCe7jzaaLYMa8mVsv3rpfXefVhffTbw0WNoE404hj5HBrgNHcC66gtsoD14hvsvNsc7HIf9tHl2bWp0W+chIlg3UjiwaS5VXYDfmhc1dbxXGtmhNC1x4tzARTMpm+ocT2+h0vsNUIhRIa8pSsvoUWvTgrae71FzXc8vcusAlz44YcyiCcgwrBzdcibnj8zRUWZ9uyAzwhApwEIsCemaXs4RT9uDIzmHlRDY1ecPs//M34nTFXwe98mDU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GfI++xccArutdpxomH9foGUjQuuMx665ozEHbzRPu0CtTXF63IsoPg/+oKBI?=
 =?us-ascii?Q?e3N27nbJUXJyH73N/1emUAA6+n5mt9m44gAwiVh7ALSoAmEq5JBs3ZK4tzaj?=
 =?us-ascii?Q?IIep7xZlj6coPYiNCqBnbbevhlA/4IJzuHT1kGBT7Q78kL/0TmornbV3WXxW?=
 =?us-ascii?Q?dCQiNl+ZVVk/UYv4WlTTEWhCml2MJkT86NQCz4Ff0S+Fy7vjTt1uMc5s9rfP?=
 =?us-ascii?Q?1f0Dnh8xpefmRqkZtJ3ga0k88rzgrv0p1JIJ56NHb6fW7U2lO6o9JngBM0DQ?=
 =?us-ascii?Q?88utujz3FTQYl8hOYJdBxt+o06redhpnlagq6Olc0MoHvkn7mYpx4Fqa4thU?=
 =?us-ascii?Q?HDH7X3sBK03D2Ja83bu5oCsOliM0ptZP+YyPnmd7Myf/l9AbDTQUrIHZK8OD?=
 =?us-ascii?Q?vXjUSMPdtWRdFoeayLDni7iCcS09yiiQRESniZ+py9w0I+TjYGRGYKBWB/Lb?=
 =?us-ascii?Q?KjhpVTWky5mqwlq0HrlcARDWVlP4KojgWix8GnSsK6VsQiUlV6dBRjYKlEGx?=
 =?us-ascii?Q?lm4vnVzKqVipD7GA+vPCegoJ+yoqBVahEyyyyGTFmlIGBa/I5+5zv+Wm6G7D?=
 =?us-ascii?Q?GoJ6uKUFe78UjCXkjWiAbiB9XuGddWUT1Mv0h22xUUL4w4WNgrv4m9I0avYI?=
 =?us-ascii?Q?y/t8oxk91prCVv+sVyGVUjGpioW+UEZhldQKU/R0TDl+ysc8a0YLYfPt6lD5?=
 =?us-ascii?Q?45kLzRJWkXlpBtJXFBKRn626lAFnjPfRH79NaAm+yMsVxCXAFiANlcdpiF2R?=
 =?us-ascii?Q?jUTzJAF1atRlXHI0mfW9DyuOPIosI9O/JnE6Rerqok96ukn0ngeghy1botml?=
 =?us-ascii?Q?MTDaN5feemMFg+lxTxKuiW5TskQqy56TD3LqyPTPMz3X9dLhfVIuB54l6r4c?=
 =?us-ascii?Q?Xc7/GrPbxN4rEb3XJWeEGaWNsFwqMCJogenpb5kwHbqEvpocGn5X3NcJySyK?=
 =?us-ascii?Q?KVDeluhZhb640qrx0AsDyGvCJdlwyAjFV3WuvRbW3UBtcTd4ppcXQSyMereV?=
 =?us-ascii?Q?iSeikV9RcrC9oM/oNmRwgYiuMNU8DiF7GcwrIW8aqBKAMTFKvbID3rYjHw/8?=
 =?us-ascii?Q?iLtp0e1VR/GmvevluR82LuWtRZ4Os9VtR79BRaFuIhQzSig9rhOPJvfW+Mbo?=
 =?us-ascii?Q?hmCDBInBNelgDxE7D62ZT4WyuSRRdm6rtQFUfq1/PlN1lfhd8CmFLZojMH4m?=
 =?us-ascii?Q?miNVa0Ml6ZucfGQ4vkucTtRkMzjz7HkCfuiS2WgT0ypN3+SNSsCn5XLSbSiw?=
 =?us-ascii?Q?2sgtKGAE3NXMNAemmz5gUA4ZfkkUjoiVveWqrEgf7/3to+81y0+hDGYUgY9J?=
 =?us-ascii?Q?HmrfsiMyeKgGv90IKXAaYvJvGsXNx63g9og59pc7bi5ZGoq1b1GqPdFenV6q?=
 =?us-ascii?Q?7K2fjDlHRE4U4jViEK1GZDrNy5A6f9edBHa6ao9+rMLCa95BNI+85YIKRs19?=
 =?us-ascii?Q?mTMOhgU6kWLWTauXiAPfqRM0QI714s3sZQjL/ptUTdYCM7Pgd7zBmvkTBTI8?=
 =?us-ascii?Q?brXR3mb31jkYX/7oyh8z3XvsFCYcbQX+RBrDVJbbRaV7yn7tFOYOkOLqHnt8?=
 =?us-ascii?Q?9pKglp9Q8jUnrRl7GmluXKYADzh5JWaeYKCG0fVRaWOEt3M/acMRSjHDOppr?=
 =?us-ascii?Q?w82JFVTeFYxiR+Eh1qVCfCH9HmgFKr5B5H3XUDePnEIORfZP6tKrWzH7foo/?=
 =?us-ascii?Q?SDUwej3urzos82XrprL/tg33e8wsSDV2Lr5egxgxC9ZBS0ro/OQxA1ynjcU0?=
 =?us-ascii?Q?fpMlBrwqYoS/FR1NVg3ZeXClLBwiskI=3D?=
X-Exchange-RoutingPolicyChecked: GfnHB39QtcGyze2FYj+BcCCJnUWddBLD6aillQ7yWPektM4pHTpPJLPj+b4IIieA/jQdMvkE3jZW3EDey6+uEx3w5Atd49zTDX7I4Ip14Zi0/zIEEa27xtwDDLUQiz5Du7SzOyjCn3JmEcUVJ4oTywNmsUsTVX11bInFL6Y6R9ytdZjbKYbuEbztkKmhiNTgk+m/2QJLHprQYgvlukQqSTdlcb47uqPdfkhn8haI+JvnJEki+uBS32+arzSFlBopsQI5lUJWAv5cJFH+e20jdP8oNr32mM/QbuD05VukK/8ZQ9Q1lUUnM0xSFGprwflz29KZQqIQwwZogawSgBckaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c697143-6b90-45a4-de54-08df4f327a79
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:37:13.3395 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6K9q17vXG1AJ7+2ymPBJlENPI60nXwhd14vJx3ir5zDw9uHucuTQvY4I+Uu4V3hGorVyookfs86rzQbUBOuccg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6206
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

On Mon, Nov 30, 2026 at 03:58:38PM +0530, Tejas Upadhyay wrote:

Can you include this patch as part of next post? This patch is good a change.

https://sashiko.dev/#/message/20261130101720.2734555-2-arvind.yadav%40intel.com

Sashiko is correctly complaining the last put rebind work item is a
problem without the above patch. 

> vm_destroy_work_func() runs on a WQ_MEM_RECLAIM workqueue and currently
> flushes vm->preempt.rebind_work, which is queued on the non-reclaim
> rebind_wq. This triggers a workqueue flush dependency warning:
> 
>   workqueue: WQ_MEM_RECLAIM xe-destroy-wq:vm_destroy_work_func [xe] is flushing !WQ_MEM_RECLAIM xe-ordered-wq:preempt_rebind_work_func [xe]
>   WARNING: kernel/workqueue.c:3921 at check_flush_dependency.part.0+0xd9/0x110
> 
> Take a VM reference when queuing vm->preempt.rebind_work and drop it
> when preempt_rebind_work_func() exits. Since the VM cannot be destroyed
> while rebind_work is pending or running, drop the redundant flush_work()
> from vm_destroy_work_func().
>

Fixes: ...
 
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_vm.c | 11 +++++------
>  drivers/gpu/drm/xe/xe_vm.h |  5 +++--
>  2 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index ab138d495f3f..547d2c2980a7 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -586,14 +586,14 @@ static void preempt_rebind_work_func(struct work_struct *w)
>  	if (xe_vm_is_closed_or_banned(vm)) {
>  		up_write(&vm->lock);
>  		trace_xe_vm_rebind_worker_exit(vm);

Drop trace_xe_vm_rebind_worker_exit here.

> -		return;
> +		goto out_put_vm;
>  	}
>  
>  	if (!try_wait_for_completion(&vm->xe->pm_block) && vm_suspend_rebind_worker(vm)) {
>  		up_write(&vm->lock);
>  		/* We don't actually block but don't make progress. */
>  		xe_pm_might_block_on_suspend();
> -		return;
> +		goto out_put_vm;
>  	}
>  
>  	if (xe_vm_userptr_check_repin(vm)) {
> @@ -669,7 +669,7 @@ static void preempt_rebind_work_func(struct work_struct *w)
>  		free_preempt_fences(&preempt_fences);
>  		xe_vm_queue_rebind_worker(vm);
>  		trace_xe_vm_rebind_worker_exit(vm);

And here.

> -		return;
> +		goto out_put_vm;
>  	}
>  
>  	xe_vm_rebind_worker_reset_inject(vm);
> @@ -683,6 +683,8 @@ static void preempt_rebind_work_func(struct work_struct *w)
>  	free_preempt_fences(&preempt_fences);
>  

out_put_vm:

>  	trace_xe_vm_rebind_worker_exit(vm);
> +out_put_vm:
> +	xe_vm_put(vm);
>  }
>  
>  /**
> @@ -2109,9 +2111,6 @@ static void vm_destroy_work_func(struct work_struct *w)
>  	/* xe_vm_close_and_put was not called? */
>  	xe_assert(xe, !vm->size);
>  
> -	if (xe_vm_in_preempt_fence_mode(vm))
> -		flush_work(&vm->preempt.rebind_work);
> -
>  	mutex_destroy(&vm->snap_mutex);
>  
>  	if (vm->flags & XE_VM_FLAG_LR_MODE)
> diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> index ed590bad892c..1917deca4679 100644
> --- a/drivers/gpu/drm/xe/xe_vm.h
> +++ b/drivers/gpu/drm/xe/xe_vm.h
> @@ -262,8 +262,9 @@ int xe_vm_validate_protected(struct xe_vm *vm);
>  static inline void xe_vm_queue_rebind_worker(struct xe_vm *vm)
>  {
>  	xe_assert(vm->xe, xe_vm_in_preempt_fence_mode(vm));


xe_vm_get(vm);
if (!queue_work_node(....))
	xe_vm_put(vm);

Matt

> -	queue_work_node(dev_to_node(vm->xe->drm.dev), vm->xe->rebind_wq,
> -			&vm->preempt.rebind_work);
> +	if (queue_work_node(dev_to_node(vm->xe->drm.dev), vm->xe->rebind_wq,
> +			    &vm->preempt.rebind_work))
> +		xe_vm_get(vm);
>  }
>  
>  /**
> -- 
> 2.52.0
> 
