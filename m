Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07954606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 17:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lZa+P06l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C12B510FB15;
	Tue,  1 Dec 2026 17:05:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5870F10FB15
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 17:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796144748; x=1827680748;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=TFBsOiQpX1CeXRAD88AD2ty6LB3smnvBdtAyB22SEwA=;
 b=lZa+P06lL7ZP1He4Hu2vCN85EbDerCV6E7C+6VQreProeDRH5iVzkyrL
 xZImAsJJ8BCtv15W39IXzZ6nyYWP69Haq252+eShZ4EjnmJ4ilOf1b4fy
 FZTjdFUUz4urbYD+Zw7tiwkjKV3c9EX08lmixWO+0vYX9sTfBuokct6Rd
 BXB/D33NDi2jNogm8mxnBt1mFhFW12pERwD+UaZQO5oIANCrHtkgeolXm
 FCpcP3sKuow29s+jv6BIGr4wh0KoM13fMVr+qcnJLaOC62x6zcwNbOept
 yWeBxBVZHouGbrLOwWehtbqOHv0nKsGnH5DL3oehj+JwYgKUiwpUX4l4K g==;
X-CSE-ConnectionGUID: 5cJi6TeqQlKT+rZz4BquzA==
X-CSE-MsgGUID: Uo1KaHGiT6Sf8UymsSiVQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5039256"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5039256"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:05:48 -0800
X-CSE-ConnectionGUID: JWD9rituS1K+2ATXZJB7BQ==
X-CSE-MsgGUID: Vch8A467RWyzHJKgQsDy0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13531867"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:05:47 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:05:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 09:05:47 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.13) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:05:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BMFN1v7jUdo1+po0Czs1V/JKJ+WjLN2kZxqagbM+FlTEj6y77DCQqGxTqUm0nv6XFm77pVLwVabVkyxONKGUMcgmShEtKiszVTFqNotxiYZNUjAayPpaGfavwoaXyMn7Big6asIDp2ZYWSF8M/yHLdqfD9aLPM2K0Z3/zNbqVL2P30RU5Ao6YSfqmFGmr/waL0lQkz3jPjGBwHXfzSU7PKIlrs+trV55liG3qoZ0Co3otWluvWvGw8buF2F1LZmvGqa0BmB5mttW49UZKHOJNhEq6lG3yQLYL9rudOz9aVGJhEDR8hKDuJpKuFX9f/oXJxhXapO1n8ZP7UP62MNfZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TFBsOiQpX1CeXRAD88AD2ty6LB3smnvBdtAyB22SEwA=;
 b=TXpiFeWNJGLEVs+ROkifN9wzFoHGOB+96bpC1aqJES/fEivcs4+4RXLaAOHNXESQArxffypb7fVRSBqHF6/OVnQLidQn9ny71Hm38VIjSmrrOU1TwRM/pth4D/OCWQesPqPJRJZ9gGGHG0/JmTSklv4XrMGQWo9bTQGV8L7t3yuDrhjcWdx8IdohBptskf1V4dYHduhoYoMGALMyC2o6l5Ude9eaJeGcHW9QwA1fAnv5NeQ+RRccod+YZJ8X6mI8CByBrYt6Zfm86toLjv3v7/me/Tt9456SZZgnMBOu01ZFkuoqtZus3+g+VWgrkJD//2f1PNyMH5bEvX6+X9mGlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by BY1PR11MB8126.namprd11.prod.outlook.com (2603:10b6:a03:52e::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:05:44 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:05:44 +0000
Date: Tue, 1 Dec 2026 09:05:42 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Tomasz Lis <tomasz.lis@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Piotr =?iso-8859-1?Q?Pi=F3rkowski?=
 <piotr.piorkowski@intel.com>, Satyanarayana K V P
 <satyanarayana.k.v.p@intel.com>, Adam Miszczak
 <adam.miszczak@linux.intel.com>
Subject: Re: [PATCH v1] drm/xe: Delay preempt fence retries during VF
 migration recovery
Message-ID: <aw7+Zl1kneUO8G2n@gsse-cloud1.jf.intel.com>
References: <20261201163329.2766164-1-tomasz.lis@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201163329.2766164-1-tomasz.lis@intel.com>
X-ClientProxiedBy: SJ0PR13CA0165.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::20) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|BY1PR11MB8126:EE_
X-MS-Office365-Filtering-Correlation-Id: 36c25f9f-f932-46c5-4357-08df4fcd564b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: /Pk1WfnfSVfYT69mwNrA2lSh5+v3dMiR9wNsh4iSf448Rx/1yPhwNweg8dXqKmd+g+n9laoIZZ/2otGHcQzMrpJk6UBvJAtJ6Q3z9s6Frga+pSNXqgWgEiDgA0DwutfqJlee6cDSNs/y5458pJY1URELN+5tgHGS7wRuKJ3Zb2XEhW5UL2SENFLL8Cl60lqtaL+ih2XWtf3vTlXr+1ZSZ1tpe1UKnc4Fn+sKPDVlBJZtCkdrW0/rxymt/DfNZIxrXeM6Zj6PNH86Pr3BD5jDZ7DqTER2bMy1RNi7J86nMg/SQ3NrJXe0wPVXuN1GyMrf3/31P+nO8xWQO924Ia5/7yt1AnY5vZky7xfID0iQs/zre6P/kY2NExeF9OnOX9peyF3HVhJFrHEwNRriH1vVqu8GUFhfqzvhP3MAluiSdXaFtszZoIPhk5A8lfW1aY5/x+kDAHFTqudSxV3jqXzJ6c4Ft6K8O0pG9pRSNq+HvptP804SBhLx4FtKgGWSaK7P5z/HN5AW+kgT9s/+qAkjZyQwuBLCHfatLoIPy7cHAqCD6aRHZhsWPi4v5GogB7JtNzn5zF0kOXBvXTxYDwyuC/ad34ROoqml0Af00sQxyPjbskJJUjvHblwgmZhP8H+jV4tUpP50YQzOa0D7g3rJ1R8fqzABXJbv9/KNFEOU6/Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cnlwp8RqOn2kZn30D2xUPMr+KwU4LZQ0+jzNhDed0/0aoHXGEcvN5abvN80v?=
 =?us-ascii?Q?3dC+XIzzELrf83Ya2PzZ93BBPifgGm8JPb6LFGo3oG/jFjkI/2otnnwOTVH/?=
 =?us-ascii?Q?Qu63AamsnfjfpHN8ZVi1rY7Y6vdrl5Eko/oLuqZuJ6T0zpdNnFKU54v0oAdG?=
 =?us-ascii?Q?zmXoXaURyRiUKRnbdXmY1WlvxZqT3ZMlYXa7fZuoM+Lyhrvz2cn3886lvaG4?=
 =?us-ascii?Q?v09KeBut/2QA/qaSDdjGJPHmBtEFipGjJorxfwza6JMEgkpnNi2Hz3FqH8ZT?=
 =?us-ascii?Q?huLct+c24zRmtrspIEhxrUgL0Wpn3Df+cIW0STRMi+/3QJYyPvh5vZCr1Zq8?=
 =?us-ascii?Q?779FmsWy4EBdx4X3nJQpkia7TonJb49QIzrcYgC33oD6FdHQKrek3Osbdw+V?=
 =?us-ascii?Q?f+xXwgvzblCoK+NBOg7ByFQI9SIoJJ2JMHBg0OjqQOpLiWxhKoK9/lm7z8jL?=
 =?us-ascii?Q?c3oEl/0rp2phIAkYVe3IT6VOWhjSNuJpF5P9YvrICg82dJxho/YkFPW5upSl?=
 =?us-ascii?Q?8/9T5Dy5DM0Yu9/8tHIgJ9puZKP2fz5/VHRkDzdNictMxx1vLFJxyz3XJnmJ?=
 =?us-ascii?Q?g3cGUJziRfYWaQjIlAAa+v1h6nDojeywXeSkIEvWaRzqUTrp5vmapp0VTGdR?=
 =?us-ascii?Q?T4Tne9BIP+mSCjLVQhl3mYDr0KykIwrHzZ51ZSCTLOSb7MIuw1KxlMyvKYOZ?=
 =?us-ascii?Q?6Z5IAskKDMYLZaV0p9B0Xm4u1N+utiOIAzkoajsWIGB74ZfmMV0VDXIA0vWl?=
 =?us-ascii?Q?E1FmY+R7mKmN7wg9XVd1KJhFcSaY9CXyap0CZy7j3+Rgue0ov6SYX07fRb0u?=
 =?us-ascii?Q?mndc/nVJz5B7rrbZHDZexKock8yzqURypjeCDGYVvQpUVGJirZh15NcimuJ8?=
 =?us-ascii?Q?J6HJuU5AgzhA5XY97pwDnfECcMaxERo475hWL2la1ME2pALpKMyGE+ChjmEu?=
 =?us-ascii?Q?H6nh9RX92viH5XtZ11EMfje2F2fEqBldx6m3TAkOjpQpahdAblZSeiNKpuS4?=
 =?us-ascii?Q?1jrX3HiFYBZpXeg5Rx4nYo4dr9jazLKzgYIctnGpxYTZA/DYvBbLGUKc8yuq?=
 =?us-ascii?Q?xL9NNXHxtWka5SoqTo50WjFDJk0jt0HQWu3H+HHkagdjvBlTFQPdcOzvwxna?=
 =?us-ascii?Q?vMg4OHzVGztHkmvu0RirnxOyBpW2J039Wsr1E0r2w9M3oCzOExzjy+SGQ2Az?=
 =?us-ascii?Q?7gdAUs2W9yIjXCesRr5yWfuDAZfyS4GkzZj2kWfl0xfGKuYzsUfFwKdKYBwO?=
 =?us-ascii?Q?18ngUXBUUBlnjNoGjg1Pi0Bmxl4cc+7qQTCpdmWXKtGT4iv/5TDuZzSnWJ10?=
 =?us-ascii?Q?w2i6Opf3P4aaeqQABwByeeP3DwW5xIdSw0NT3vzdk+pSQyVsLrf5nRthZA+2?=
 =?us-ascii?Q?AcKxHtnplxV2B+EdF6X8wXiENnUCAtRblkj9/2vpIBaw9GyvJlg4wmvD3m/5?=
 =?us-ascii?Q?sG3UaEDDoW1wQBUlvSX79oCaGKcLNfCIoL0CUcyBfL84HCSMV+OBaAuwjbKi?=
 =?us-ascii?Q?LunUG6SAJRzBpJxTN1JtPumjNFFMIBZgMuxnVoeJQEJTy6j5vvDbLbFfTuEi?=
 =?us-ascii?Q?tQlZSOmyhdGnbHdLoYJQxkOpfPCUGQYeII9qCpLoUdgE2Xru3aDryI7WlPGQ?=
 =?us-ascii?Q?Ofe6mw3cKo2WFK3JB/fw8xqaWkl5dkZovmAK1Obs1TOFEtrRsqo+xglfrc7o?=
 =?us-ascii?Q?msT0fqDhboakmtf6MtOF4k+99OhlBnm8di80R5OS+QozAoBGehaYvDdsvtNY?=
 =?us-ascii?Q?px0SVpffsA=3D=3D?=
X-Exchange-RoutingPolicyChecked: gm417/FWMzzxOkRMMfObiFTLct3+MQ0vKpXhrRr45TDgBsfzs24MdHEvF4UYVefw6AlQ/p7JJdX1QaXznSw8GDamHOwAEiU5SvWwgOhgVdhgCya3TRdt5KJaxyyR8FzmNToWVAOTgNDO/jp/75d5ewES+l+hgVQZHQqjKUh4QnPopHvqhOpqqCLwVGZn5VFHhBY8mh9uAcaI6wn1X98RXzRcFc6vYk9EaB4PF0+jIID9Tyd/X4HMBqlMjEuk8SFZ0/xbU+0nxToCEfm1j9rxtJruJ77sSGjDyrJVJ40HfTeDlQlYU+0li0Rc9B8+HOWe+2AlTSeoWYDV1Q5eUHwMaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 36c25f9f-f932-46c5-4357-08df4fcd564b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:05:44.6205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f531IZnn/+UcKGwLkr6cgV/ME0TaF7X7xBznXaYtE2cLzQXtkkDZICcg4hHWr90c6H6/pSgkKQDfJh2BlNlE+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8126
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

On Tue, Dec 01, 2026 at 05:33:29PM +0100, Tomasz Lis wrote:
> While VF post-migration recovery is pending, the queue suspend wait in
> guc_exec_queue_wait_suspend_done() returns -EAGAIN immediately.
> preempt_fence_work_func() then requeues itself on the ordered preempt
> fence workqueue with no delay, so it spins for the whole recovery.
> 
> This keeps a worker busy at 100% for the duration of the recovery.
> On a VM with few vCPUs, this competes with the recovery worker for
> CPU and makes the recovery take several times longer than it should.
> 
> Make the preempt fence work a delayed work and requeue it with a 100 ms
> delay on -EAGAIN. The first run is still queued with no delay, so the
> normal preemption path is unchanged.
> 
> The 100 ms is enough to perform recovery in typical operation, that is
> other than stress testing. During stress tests with many active exec
> queues, the recovery can take longer - however, even then, repeating
> the immediately exiting worker few times should not have measurable
> influence on the migration recovery duration.
> 
> Signed-off-by: Tomasz Lis <tomasz.lis@intel.com>
> Tested-by: Adam Miszczak <adam.miszczak@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_preempt_fence.c       | 19 ++++++++++++++-----
>  drivers/gpu/drm/xe/xe_preempt_fence_types.h |  4 ++--
>  2 files changed, 16 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_preempt_fence.c b/drivers/gpu/drm/xe/xe_preempt_fence.c
> index 343f1ba1e1cd..16d5875e7a5b 100644
> --- a/drivers/gpu/drm/xe/xe_preempt_fence.c
> +++ b/drivers/gpu/drm/xe/xe_preempt_fence.c
> @@ -12,11 +12,14 @@
>  #include "xe_guc_exec_queue_types.h"
>  #include "xe_vm.h"
>  
> +/* Delay between retries while the suspend wait can't complete (VF recovery) */
> +#define PREEMPT_FENCE_RETRY_DELAY_MS	100
> +
>  static void preempt_fence_work_func(struct work_struct *w)
>  {
>  	bool cookie = dma_fence_begin_signalling();
>  	struct xe_preempt_fence *pfence =
> -		container_of(w, typeof(*pfence), preempt_work);
> +		container_of(to_delayed_work(w), typeof(*pfence), preempt_work);
>  	struct xe_exec_queue *q = pfence->q;
>  
>  	if (pfence->error) {
> @@ -27,8 +30,14 @@ static void preempt_fence_work_func(struct work_struct *w)
>  		if (err == -EAGAIN) {
>  			xe_gt_dbg(q->gt, "PREEMPT FENCE RETRY guc_id=%d",
>  				  q->guc->id);
> -			queue_work(q->vm->xe->preempt_fence_wq,
> -				   &pfence->preempt_work);
> +			/*
> +			 * Don't retry back to back: we get EAGAIN immediately
> +			 * while VF recovery is pending, so an immediate requeue
> +			 * would spin the ordered wq and could starve the recovery.
> +			 */
> +			queue_delayed_work(q->vm->xe->preempt_fence_wq,
> +					   &pfence->preempt_work,
> +					   msecs_to_jiffies(PREEMPT_FENCE_RETRY_DELAY_MS));
>  			dma_fence_end_signalling(cookie);
>  			return;
>  		}
> @@ -81,7 +90,7 @@ static bool preempt_fence_enable_signaling(struct dma_fence *fence)
>  	 */
>  	if (!pfence->error)
>  		WRITE_ONCE(q->lr.suspended, true);
> -	queue_work(q->vm->xe->preempt_fence_wq, &pfence->preempt_work);
> +	queue_delayed_work(q->vm->xe->preempt_fence_wq, &pfence->preempt_work, 0);
>  	return true;
>  }
>  
> @@ -113,7 +122,7 @@ struct xe_preempt_fence *xe_preempt_fence_alloc(void)
>  		return ERR_PTR(-ENOMEM);
>  
>  	INIT_LIST_HEAD(&pfence->link);
> -	INIT_WORK(&pfence->preempt_work, preempt_fence_work_func);
> +	INIT_DELAYED_WORK(&pfence->preempt_work, preempt_fence_work_func);
>  
>  	return pfence;
>  }
> diff --git a/drivers/gpu/drm/xe/xe_preempt_fence_types.h b/drivers/gpu/drm/xe/xe_preempt_fence_types.h
> index ac125c697a41..fb24dc39720a 100644
> --- a/drivers/gpu/drm/xe/xe_preempt_fence_types.h
> +++ b/drivers/gpu/drm/xe/xe_preempt_fence_types.h
> @@ -23,8 +23,8 @@ struct xe_preempt_fence {
>  	struct list_head link;
>  	/** @q: exec queue for this preempt fence */
>  	struct xe_exec_queue *q;
> -	/** @preempt_work: work struct which issues preemption */
> -	struct work_struct preempt_work;
> +	/** @preempt_work: work which issues preemption, delayed on retry */
> +	struct delayed_work preempt_work;
>  	/** @lock: dma-fence fence lock */
>  	spinlock_t lock;
>  	/** @error: preempt fence is in error state */
> -- 
> 2.43.0
> 
