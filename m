Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988BF606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zu9XNVXC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5734F10F107;
	Thu, 17 Dec 2026 23:23:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183DE10F107
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 23:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797549793; x=1829085793;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=OStkbFXqZUAdgbsJ/T4CzH92AUKlVCtKwCdula0Txd4=;
 b=Zu9XNVXCbggVOULIDe5KMxtqErN0CrWjSqTL+iYnnTewjLhlLvW4AK35
 c6fZ/fbSQfuz0nPigezcQ4bYau4GO0GJXjIBUtQhPOPI9hkb9naCEYmsp
 /hru3GOejTic4mvWc8ZLnDYuI9LRe5q4kfsNFYrAA8oHMe2GXwFrhhO3O
 MKevRfcFcM8nYiDCUAF0YAyPHiC71ngbKEXSbLwIceeFiGXTwB2P0AtZc
 i06kS8kAT0MZO2IyxU3bxKVl4FrTe9wYoqBQg+9fmQVAbB7aCxbVGm6sS
 +4cgK3VVZ01JkwgnMNRICRMG4+Bzoz/54QtgFPKQDYcmPMwKAYfg7LG50 w==;
X-CSE-ConnectionGUID: QEC7smjHTs+xrcePX5Yj6g==
X-CSE-MsgGUID: wT8p/NuRRwKEcc/rENiQeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6588469"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6588469"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:23:13 -0800
X-CSE-ConnectionGUID: 0NUt2N1wR4ewRbSTBPF62w==
X-CSE-MsgGUID: L9m0U+C5R5mnlilO+YLGwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18576806"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:23:13 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:23:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:23:12 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:23:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=te0R2TehD9Eb0rAwEfxQNUu1jsBOO6Sme0PUbaHw9LgZeWafeCA0CGkgNXdD9xeqCpFZDH2g7ztI1ucxka3pjg7+1ZByIynG1avCyRjAvERIquaMUSke+GP5R8XoMFnUl5J4oTilolk0k6OHMvv0AmhcivIx2Y8H04glL1UGRN7AcVXx403jmotXN+M2iTfab9EqpC/MbDNr7chKgcpsqJBrpzHmmFaAG4YOHtqGfeqiGk7dvdMVyn8xviEfw2bftsvTFWXp0xhjr+s8iFteWxVShmLrYGdoekK7Z8cJofObzGmFeIeqlh/y42D5g0Y4VTaVgmhLo8p9VEwvSYNf+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OStkbFXqZUAdgbsJ/T4CzH92AUKlVCtKwCdula0Txd4=;
 b=ugBgM9yrhtwzuACRiSq6JHQeAxzA5+hDGnivJ+GOXOXX/SjneBYTSvU7YDVuJ4KGrU3cN5i3/AbUZ7MssI7Vm/8q0iQxLUHJnVUjiYOsi4mPd5uZhZ2axaxlxkNtA2A3Ydb+LDovOeyExurYY7fNnXKTjBwAiIsRdg9QXGC3hGU4W2XuQb1iYz7MnEfgs1eEJXe2u6vi495fuuDfqVwJBCY5gERvH2OUKFwnnH8Su9T0kX4JSkrV9qMQdUEB0NdXNjhNBvqhXoI8xtJaPkxTKaPMNEDlEHwGekelur1gnMqV3LlF6xP56b4In/w+01PKwFr6yvhKtQ8SN4pbrQM5UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA1PR11MB5948.namprd11.prod.outlook.com (2603:10b6:806:23c::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 23:23:04 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 23:23:04 +0000
Date: Thu, 17 Dec 2026 15:23:01 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe/guc: Skip parallel WQ snapshot when LRC is
 unallocated
Message-ID: <ayRu1Vm7oGHw6quI@gsse-cloud1.jf.intel.com>
References: <20261217122251.1241939-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217122251.1241939-2-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: SJ0PR05CA0202.namprd05.prod.outlook.com
 (2603:10b6:a03:330::27) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA1PR11MB5948:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e661c93-8926-4c91-be27-08df5c94b30e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|56012099006|18002099003|22082099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: NDsdWb0ccK9q+2vaGGTsh+thxdDFkF922/YTy4cYSR13Pn8n30Mr0dIpnV7O4R0Gvre+brVHN2MxbbC+MHgaf97RX4+Wqu/g41V/F0sEP5WL74zI1njhBjXgMVXPkfS2oZkoEAXq+Gui6x1SJIwbSsn/soIdcpYmRx96wuzNZ3XK19JXT5p8SWe4CE4dkJ2suEhOY6qBosJAJLRYVk/Qf79Tj3BSw6K+siXOe/VJSMPjIYAOzsiR795T0TwzNl4gTZP3KKM8oiRpOTbqdHfI9ubbxz0pmQNSMjGp1ZaHOh/2CMLQ17d/VBBQI62yd/JwGl8V80I6i0x4hhi4fGEERKIqbcX/znDdFC0aLCIbWQWRnd3gug+53owCNkFAZM9rTrly6ABqwo7NM2M7kppqUGRwFE2r3ABU0CYGlaINRNEWh0vdFRaK3/Q/ll+563RDudIJURXyx97BV+EvKAjUzGDwjfAgovi7v+rX0kY5ohldMWFyr72TEudgzBnOavNX2InSsqBU8NHKg88xA3A1xtYXgpeRiq67Tqrx+YrecPpaoEkcpZMEEAQXg5l+yZyzzGmzqIXm7CyyGOVGs3iGug+NlpT7g6JCBagdCfT8dtnbLVMhaIfL+9PHHuB8KA+mQOg07cpt3XsMXwLevFMgx8fRYLhEzc3OX3PNqSj8yvg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(56012099006)(18002099003)(22082099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sZsKyxiJe+0IeP6PnaayflZX745uT9kjz9Z9oiJffLs5gaKjpRVKVVMudILD?=
 =?us-ascii?Q?anRhUQLEdLz2Eb5we2ENHMUZLgJgNYgrX0W8h+QNUyFlz2NZkbyOqkj4N/cL?=
 =?us-ascii?Q?WafU95597XHuH20kGSSpWGLdDiwf3HdkVoyBwqR39vHERMEUuputSpwzQwUV?=
 =?us-ascii?Q?ICpUwzcKRblO4u4F+iU5SAjraAL1OlAW0OH75lLCRL1CC1oXtS6bokOVfjZz?=
 =?us-ascii?Q?UfBvKqU6R/Eh4R49Udx5ElpP9DiucARio4vuHuVpm0wMT4mjAHgRGU9xYCqP?=
 =?us-ascii?Q?F8wFXzofuGWNumt8fC2+tECZacr2/WKc8BfMMZbk+f2vn+NVHY4/9gm+w0Qk?=
 =?us-ascii?Q?4YxqeRJurlq6mJAIy1gxPi7/zSBWmL6dSxfHsGdgPazgg2mff2was3yKKx06?=
 =?us-ascii?Q?1SInqh2CK5RXBdNSA7Yk2/zZ2iMIWF4oAzYOaHjxSI3rnT3k+QxJb2rz53DB?=
 =?us-ascii?Q?B+b9Ledli1YJ3kzFXgITfVZWtMtMzKnNInB5PNVXbWb0B5AtG59UwKZ12RfS?=
 =?us-ascii?Q?efa3L76zvSHWqh2+TNa32He0cizFmjHYz12jwdMByBB2qRtXWhMqHv52UxYW?=
 =?us-ascii?Q?e+rbTGzsT42iwGgrNfOCeLZeBTLaGcb+Fag4ymGYfO5EXaO7T/3X4uvyCiQf?=
 =?us-ascii?Q?+57Kw8WnHBIqUoKs+uUKecM9Vve/OlKsz8LWKt4DlS+2z3uExL+pdiUAhgVL?=
 =?us-ascii?Q?JWXmZZDjZzYVpgn/cqfHrnlpA9W5PCek5lt/T5qYED2FwnSeYEvE+WsC4F6+?=
 =?us-ascii?Q?YAi2suGf6xENNBdbWMLMt1AuaVYmyol7uv9DS3AAazubgamKZspurgLdeRUP?=
 =?us-ascii?Q?XClRCkvx4tf+JwD9R4MGpxmUbyCtuyS+7mHq4rhFSLKOUx/vEOrqduv2EuqD?=
 =?us-ascii?Q?72WGOYCusFEnZnTuC22RvMpzI/Cf15gx377NRegxr3IyipsZ3jprg65nQ5QJ?=
 =?us-ascii?Q?B7FfUN6tZfU+tL30GYwjbo5gu31mBR+nLjeEqfnjj/J68cPP9dML5zwn84cX?=
 =?us-ascii?Q?3/xEHgFE5FKkhAk/Z74p26wBCnkMcJ9VaC6GenCLz9x4tTtbyiUDdG6805xs?=
 =?us-ascii?Q?Sqp9ivPmjha0zoHzCtPFDiLikn9rEyTWu/GglCVl+d72JZdngvTCih1/MScb?=
 =?us-ascii?Q?UX/5EuD0HSCND/NXjr9lN8tokX6f1vR7sH95tVm7w/3qarwgGdqZdRHksNPd?=
 =?us-ascii?Q?RIeY4qSnhZk5199L31IW4cel5xz8NcPjgCOkvjz4mzT0tiVOP4a9g6i/cNyj?=
 =?us-ascii?Q?xSrigBJSP4nyuaF/33JlukB+Kj1E4FLpr7ocv8GD/d1EmE9keI0PAfvUKeqS?=
 =?us-ascii?Q?K6NtXcNRCu8Aspj3MvdiE6Tv9Dhsn9RHom7qiOZkvMlKNZcZgKdIv9qBaE5W?=
 =?us-ascii?Q?qHGr4uW1EOoYZnnVwbs9QnFxXMEWvjV3k2y6Af54QyzbJNgFW3ND2SOXCYdQ?=
 =?us-ascii?Q?WeVQuTBMh9YmsyoL09XCuYN0VrLYR4nFWak9KhpVKTNQruT+jiGDBg0QGTFW?=
 =?us-ascii?Q?+i8CbyBD/PD0dCLRaMvde7BvWUSzi9UKTia/ALknHvCXgZJpaP+7F1IlqXzW?=
 =?us-ascii?Q?5BC/y335bILEnM+KzDbhIVh0PMqQXE/8d8gHbrPMFshyNDwEW4PqyhUpP3DV?=
 =?us-ascii?Q?jwkmAdNK+GRHjjJSJe7EtJOpsWrMGT0jDPDvmQXvXQK0x4tJ6n8dk4FpcnKU?=
 =?us-ascii?Q?f5SMZPl80rw4agbvG8T5q49teivtswhF4fVHdn2sHe8Wu16EXLVfNQ8cB83R?=
 =?us-ascii?Q?Z/B8ABTsNNqX47/hXxpuXj52UxTh6b0=3D?=
X-Exchange-RoutingPolicyChecked: bYQGGaOXduNE4tZAZEwawBnDGQEpWKCp3A3qRh1UKBQxFdnsXbmLkFzbUYLVwJ1VkFkgu9eA8qnr81UWMDflkdmt+NjHz6rYXpxKydcCk3RLbnaFB356JaMYbWodaBhe0qYgLeVxFB27QucyUuXnx0DD/8OTt1T2gbUjG+mkFLj+JTbtRq9ZB0+qyPpxwMIXmPd1+XesgTGenVzzom8x+6oj3byX1ktBuEqGr9cniwcma+1bxrVdPy/pnUigW17vMZABDkx50GxlyJXp9z6gCeOBPo2Foqhmucn/wWqojQkdAFJlm3o2JCVTiOOFtbz6d1JYDcUrMzLi4Lb/pPunTQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e661c93-8926-4c91-be27-08df5c94b30e
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:23:03.9902 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1DdmkH/WBQLuI1lOKj/JvoRi5OdtlF7IU12kbljkMsZAHG2adi5RttC01qIKSPjEE73K25WMjadWzHVZrQbs3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5948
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

On Thu, Dec 17, 2026 at 05:52:52PM +0530, Himal Prasad Ghimiray wrote:
> guc_exec_queue_wq_snapshot_capture() reads the parallel work queue via
> q->lrc[0] without q->lrc_lookup_lock or a NULL check. Reading guc_info
> for a parallel queue before xe_exec_queue_set_lrc() publishes q->lrc[0],
> or while a VF migration fixup replaces it, can dereference a NULL or
> freed LRC.
> 
> Capture the parallel WQ under q->lrc_lookup_lock and skip it when
> q->lrc[0] is not set yet.
> 
> Fixes: 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation")
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_guc_submit.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index 4f0965ccf351..5d6086e9611d 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3996,9 +3996,12 @@ xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q)
>  	snapshot->schedule_state = atomic_read(&q->guc->state);
>  	snapshot->exec_queue_flags = q->flags;
>  
> -	snapshot->parallel_execution = xe_exec_queue_is_parallel(q);
> -	if (snapshot->parallel_execution)
> -		guc_exec_queue_wq_snapshot_capture(q, snapshot);
> +	if (xe_exec_queue_is_parallel(q)) {
> +		guard(spinlock)(&q->lrc_lookup_lock);
> +		snapshot->parallel_execution = !!q->lrc[0];
> +		if (snapshot->parallel_execution)
> +			guc_exec_queue_wq_snapshot_capture(q, snapshot);
> +	}
>  
>  	if (xe_exec_queue_is_multi_queue(q)) {
>  		snapshot->multi_queue.valid = true;
> -- 
> 2.43.0
> 
