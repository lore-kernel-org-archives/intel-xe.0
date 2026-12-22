Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF318606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 00:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f7w7mnUn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E1C810E3D5;
	Tue, 22 Dec 2026 00:34:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAE8A10E3D5
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797899693; x=1829435693;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=fYlB8Yu8uU7EDb0femdJ1MrlxWp/a/uukau4DcwJUjs=;
 b=f7w7mnUnL130D6iO7mQS8hJ3NALTlPyXJ9L3FFDOh6a0AWt3v0eFM6bw
 MS44M74QxgqZ+DHN0dE9fxwZUo16ORIDERgP30KTMP3HF1zZP75XUENQz
 zhZh+5o5XeNuxF/UB6LVeGg3KnDqOlA51EWRf3KIaGshDX/emD84j20ab
 /jrsOq/GqliKRGlXzcyiXjock6HV4wRFEr/3/1BArRbStSAb0s/ffV++d
 PfVl1WjpGyya3lWF8sYwfYC5Kkn0Leyqxyg/mRWzBaczaP0kTev3xiFfc
 Jo92hdk1UCSCfOG2YvOau5ei/f4sun2OiyPn9JgFBxQEOUyZwOPiGi9Yq Q==;
X-CSE-ConnectionGUID: TgovKe4fR3yY5b4FmgfEGw==
X-CSE-MsgGUID: Y2ezg2HpQ5GTy/rR8U6fAA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6918438"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6918438"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:34:52 -0800
X-CSE-ConnectionGUID: OH/vNDdiRJyCl7ABtC6ZzA==
X-CSE-MsgGUID: 4K0pzLr+SO6Brj/D7VCiGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19616796"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:34:52 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:34:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 16:34:51 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.14)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:34:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VwgcwDDSplOZfirIfLJd5xO8GRUr+KCpELdn99fqvcdopup5hjGKtuwTNh14YaBiQUPXY75cWdrfHUw2pTlVmSgyeFYqZKGL6SastXtU8RzuvwTn4e7+9MHdOciWqrpBCBoEowzGMJ+3MJo4RUcNHDpqEbQVM445u6KMHC6KXcAdoPWno/g3s24J2SL8UnFXwh5gQMjy765ebIlgzD79v88UDhK5LVGtHWD9qxJoRzhjvi/d7cajVRiKYtnCuEBQdA+Gww1WZzB61jMTG47Jg1rYVPEMrcBVvjdnde1lYA9IvDXXr/Na/UwumpLVApU99W0W7UrzynXfd1RWIy3V0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fYlB8Yu8uU7EDb0femdJ1MrlxWp/a/uukau4DcwJUjs=;
 b=fT5Hzcb9GKqB8+GN148qbcMS3SCLNSOKrB34mAfoZA0Q9ZKsJrhCsiL73EjpGAWM7B4yV4vD9OTijHIP/lK2WWU4u5OA4tB2kivF/4R4ZWfqFCjYVkezii2KpCSYDeglo+OVajpa3YqSrsBOyR59xIMpx6Sqad/TQ60pNoMjNi3pbWUt4HeLXP4JYiLzfZjkvQabczZ+hFj9fc1DjdDszc/EsUje9MLbm4pRapB/0ocU6QhWLyWLoKRlvYS2oloG2inmn53J+icKJEsxg15MNuJCN6FxLIaQ0A35T3eX2IP3EVDFiGHbZ7qtJkC50yeo5Xmr4vcHVcbfYl/wH7m3/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 00:34:48 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 00:34:48 +0000
Date: Mon, 21 Dec 2026 16:34:46 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 5/6] drm/xe/pagefault: free unchained slot after requeuing
Message-ID: <aynFpuv6dUQAV+Rk@gsse-cloud1.jf.intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-5-643450ccc271@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-5-643450ccc271@intel.com>
X-ClientProxiedBy: BYAPR05CA0042.namprd05.prod.outlook.com
 (2603:10b6:a03:c0::18) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 552cf7f3-af49-4bca-4c46-08df5fc3625c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261026130827099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022115727099003|261022075727099003|261021133027099003|261022113327099003|261021121427099003|261021135927099003|261021130227099003|261102123227099003|261009223027099003|10067099003|261026135527099003;
X-Microsoft-Antispam-Message-Info: yh0uAKGsk3lW9VYRQvyJ5IsdUOrUsd4Pl9+BbXehiDwshcmiiwcvcNLZBDbp9xsVch5ZI/1wgWCawyrQAmT01j1m3+Vw9lxeQBAJASbbm83gnXlAPbQ85c/I+SGnZjUu0a1rJ/dQYfV9uE5JmOI4K/JzQsNAPMPkM6DGnQFbAiqz85UbI0P++og530tXTa33IHTTLXWJuXwV3vqtaAbbmVaQyj3FkklzwAHJHw/KrpU2jZkRxy5dTQL61UtfA4ojttyKmAS/nKPswBSG7f26rSnhvsEp6EafwONgAyo2PMgj0CryJ6VFDsAmOrKpfDYW9lx5ZKE2UPoktQFqhZanuzcSZSfcWrybZS4+/s1fhZCCr1MpZ3Sot0sZ4JPlewD85ERdKjNLHPRF4qaUnGGjJUJnQGO0VOzLF9vzohhtyy0dmuNRg/mg7unJQYY8Nv55OOu+Steu4gr/wZ1x12XESf4pG1B5GVKTbJYxnsnqV+rDfn3qDSlbrvhkvP8zIjoj4SO0P26BJQ71a9WXjkAa9g05dA1A/rXyPJXtxl+G0DYddtS/AX4efIx9Vmnzh1Q9elBVOqYf6Z7of3zyHeKb8cq8S2/VqS6IqvWRzYewZV4ovpoQ8wCuYs8sxicEOkipoS3s6gGOYw/gYn6svjve5YCJoAKRLNvKwMcyrrLllm8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026130827099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022115727099003)(261022075727099003)(261021133027099003)(261022113327099003)(261021121427099003)(261021135927099003)(261021130227099003)(261102123227099003)(261009223027099003)(10067099003)(261026135527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JMDema2LvfkOBQdOn6d4UpXBY1sbB8S7fO96kHNdT2QcnNFyoPbdtnUoeMje?=
 =?us-ascii?Q?qGKW8Br7/sGk4UFqYUUuD4c2iSdXq4twAeDcSy9ALAQD+fgyc0pPodlLDkdu?=
 =?us-ascii?Q?Uc53X0oINbdIHHjxdOZ3V52kQ97ZxAp2ai9fuVVPrAr42snzLtHQEgVbHrwJ?=
 =?us-ascii?Q?H0LvEAy5LLuPuKZliRxI8Q5bmkG3YZ2qjnd119hck64iVFtR42/4UU4qb1Tl?=
 =?us-ascii?Q?UfsxEAwOVKo6fcaGavtV1AfuV5fcmWyXoBbPMBNGJZavydhWiIzIux994aHw?=
 =?us-ascii?Q?8gM1gGchoXEqVq21x17+u9efuLauTPZVdZF2BsjvJwy/LUwlfefSe5zje0LY?=
 =?us-ascii?Q?N+9A+gcGAKRxtzshgU8RTUN5io5tN/T8L0i7InXIb6iIwVrdvMuqeBCvgiCH?=
 =?us-ascii?Q?fHEbwK4DwUuvPTynMYLXb6+OuOfKaVaEuLm3gej8IztNH0gaLwB27hPAqquA?=
 =?us-ascii?Q?QtntmIinobPtLBJVKLF8ZrYvwWD3VxWeb0WaO2moACPBLxklN60Ro+cwWyVk?=
 =?us-ascii?Q?ApOqFrgcg/VqtucYT8Bwi7CIEJ/JM785gui7QXN5hXbi3UL6Wgq775SJ3FAS?=
 =?us-ascii?Q?VVGvzXJXBgF89RVxhIRkzEsBGT6S5nY2zy7lmrL5PbSgEEKI2yeEKA+rt81I?=
 =?us-ascii?Q?EwwbzOkxEr2cAIHT59bOUV6/n0NxTbIFzG4Zc8deXNuvQ0qBH1cYS+PQKFED?=
 =?us-ascii?Q?lVMKYXoBVUviLA2hfXdJKOleo4PDB/FT0ukoqABGIrX88KX1iVtZJwaqlblD?=
 =?us-ascii?Q?dEJq2Y3qkzOk/D+of2DR1802s6yetWBoMNiFspibwifXVCZFpya59F8Jhx7w?=
 =?us-ascii?Q?rroCFU8fVg9a2TiKfj0DwymNrn/OwPaYYxbVlbkq9diAk03JYyX9Rthmo4ES?=
 =?us-ascii?Q?wL/E9NCeimb0rSkaWA6ELF/5UEXX+AQgxjck+YEaSUOnqgf9xftXreOMHZM1?=
 =?us-ascii?Q?brDr6Aoo09BkGR73pOBb7X3zZGGwWvGmkSFH7jg0nImf4uKB9EeBvSMLsayM?=
 =?us-ascii?Q?rFPGzMmGmqn7Mtr15qplUwUiEm+h9yYtovsqxz2rGRLwL3ihw3Jdctm9cAWw?=
 =?us-ascii?Q?H/Lq4BEv3/sZwdraoIh7QEcuTngL4Ly/SySsRhY7AQu1DAMinXjxOvF5p7kr?=
 =?us-ascii?Q?R/G8g2dMJpkomhnEDcFycQU1UMEHebIOv4idTnSGzxuTpJuYIGpDtzsQr/cM?=
 =?us-ascii?Q?f2h0FyyI0/mvI74SqAXbBbE3oc4ycpbkKkR5VgZmlVG47a5zal5dUc5xULB9?=
 =?us-ascii?Q?lKqJZL5Zz103UYJbuyovZHw4Z4K8qwDV/eUhG+2qBZZ0XOCFwE9tqIPQ1Rk+?=
 =?us-ascii?Q?Y/dHsrS5tlYNH5+g9gp90VyfVZlUIQofclIRjmyozzCJdlK4TayB0c/jU02C?=
 =?us-ascii?Q?yZroijWvIaiOiPb427zX4PABlo/FPuPRTuO5dWWrMb463aP3tnesxCJvHrBH?=
 =?us-ascii?Q?8PC1JM6SngMWmGrEu0Ne5S6WHjaiLRA+dzge4DCQ/5fexLvyHizVDU7juOgb?=
 =?us-ascii?Q?Gc+GEGyQsYbHFFOFICYI3jyw2Lb7x/55cuhOaPqbx1f4h85rPjC2muNPUBFD?=
 =?us-ascii?Q?Lpv5cO5IMyPLX/Wad/qkak7MuXjNC6tij3b7FDMCtittw+Ela1O7kHYvHg7t?=
 =?us-ascii?Q?z3tq+R0WFwiKgksoDCLOL/ab+5WZ2RY73X/ijaKonJEv1nuOuo51/xUyrev8?=
 =?us-ascii?Q?iNaW+fPdwphm8+BaFKxvvv9LnMsMUNIy3P3kBSkuqmtGogK0ZmikFtvv6WGj?=
 =?us-ascii?Q?IOXFNLBMA9Hxui3hjkEGBStlUFxltRY=3D?=
X-Exchange-RoutingPolicyChecked: guZZjYQbhTjPPoBQHV+kqDBbEsg/nRPUC4CSujK9zLNY7C/1JTHJ4wIN7c0B39wNwoAVIU+qw+4DPS+/3FvFPP8yv18DPOZ9y8x0d61PYcjdRPybg89cOwhN+gD2VS92/0I5HivcipyZ18Ei8Bqaz8JOtJoene4vBU0n+bnXcHV/3FTIBbuLHAPLeYhOs3iBzHs2zygg8dZj8A7wGztfb22Z9Y1vAC/EhmkneTqfvXXZe9xzwviHPJtAXpyQ3uWMgvr9aAWLs04oKdXmKvyC/puhRl4iNEfXBROW0SPKNJw3+VD05yPrVUunre/A9+1GFljq+BSzRUZCFROldjlJVg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 552cf7f3-af49-4bca-4c46-08df5fc3625c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 00:34:48.5716 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W5tDQL1u+tqFqEhOeDKIdvsInKy2J530+VcKEXsBq2swgwRJ/pQnjXgPNPMX6Mkk7VALr0IkD4AZDFdOsUdH4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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

On Mon, Dec 21, 2026 at 03:49:32PM +0000, Matthew Auld wrote:
> xe_pagefault_queue_unchain_requeue() marks pf->consumer.alloc_state as
> XE_PAGEFAULT_ALLOC_STATE_FREE before calling xe_pagefault_queue_add().
> Because pf resides inside pf_queue->data, pf_queue->head can land on pf's
> own slot when scanning for a free entry, tripping xe_assert(xe, lpf != pf)
> and invoking an overlapping memcpy(pf, pf, sizeof(*pf)).
> 
> Keep pf in XE_PAGEFAULT_ALLOC_STATE_CHAINED across
> xe_pagefault_queue_add() so the scan skips its slot, and mark it
> XE_PAGEFAULT_ALLOC_STATE_FREE afterwards.
> 
> Fixes: f2b4b3f81466 ("drm/xe: Chain page faults via queue-resident cache to avoid fault storms")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_pagefault.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index 68caa6e8f66d..516370ad38c6 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -417,12 +417,12 @@ xe_pagefault_queue_unchain_requeue(struct xe_pagefault_queue *pf_queue,
>  
>  	xe_gt_stats_incr(gt, XE_GT_STATS_ID_CHAIN_MISMATCH_PAGEFAULT_COUNT, 1);
>  
> -	pf->consumer.alloc_state = XE_PAGEFAULT_ALLOC_STATE_FREE;
>  	lpf = xe_pagefault_queue_add(pf_queue, pf);
>  	if (lpf) {
>  		lpf->consumer.next = NULL;
>  		lpf->consumer.fault_type_level |= XE_PAGEFAULT_REQUEUE_MASK;
>  	}
> +	pf->consumer.alloc_state = XE_PAGEFAULT_ALLOC_STATE_FREE;
>  
>  	return next;
>  }
> 
> -- 
> 2.56.1
> 
