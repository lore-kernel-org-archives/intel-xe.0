Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E51F606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 20:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gsLChIxR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53F6C10E871;
	Fri, 11 Dec 2026 20:24:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4178510EA4B
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 20:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797020670; x=1828556670;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=kspD11PLn7s2rI+7JyjczcngtQ7bRiDs+P3VPjCWOVA=;
 b=gsLChIxR6BmJeBD+UwT2xBdBkt8LyydfDJ3lEWxu6XBHlBHtxrdYeqxP
 p8GMVTCtwLxFc0r5sYSIHpq9qzuK+JepL278ZLH9bujJzNqFLeurXsybK
 L/3AcmVUo2CEch7AvlaeHUeqYjiP6fDRmK9VU96W9lLYzzO1vHKU1oW1m
 Cx7HL8qkZ12S1VdfhYuJLQIO51lndbAStGwPJt+5eA9Hh42WnzvINHcnY
 zlDnbW0ijaXweHIPmEadXhSirUXqHPDKshmtEOw2ckvE+la0EfKcx5+yk
 8KKS+ZaszuuUxkil6/C+nTLnchOOydxkzH/FOxIVTnxD+PMiSzMYFDpU/ Q==;
X-CSE-ConnectionGUID: +bfVe+IVRMmiHpvb6YTDig==
X-CSE-MsgGUID: /kL6/M4lSAifPd+9O37i4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6029499"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6029499"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:24:30 -0800
X-CSE-ConnectionGUID: dqrOR1+QQ1C6IpEl5Mx0uA==
X-CSE-MsgGUID: rRaLvnnWQyqa4IumSvFoTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15722855"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:24:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:24:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:24:29 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.3) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:24:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T1h5AAepQ972biNv1+iSd5fBiSyYa43AjgN93HB8jMkRCt7zczH2K70c8GRbiHRT1XXPP1Zpqu3Y16bCW6/qahQ8sAoxZf397RWO9G7AC4BNBvdfnb/EXjgrhqEZwmNzzDAIn8e5JkZINRAYp4TQdeJegXD/rreiir8IItT50OsJ3j2rP7G6UkLJn3f9QNpobnABVopS+iZFoi6V3Z6QB6m1njOGtPPRb156PqvXgtvCcHSJfvMb+bKomRTeY8dtCiQCafQw1by7jpwdN4wNIrKaONcI7PtBy2UX7vpr5Fz68s5FVtXdZ5m29CQcTJ8RTFaz6xuhA++kDLRZRgbvTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kspD11PLn7s2rI+7JyjczcngtQ7bRiDs+P3VPjCWOVA=;
 b=eSHAQtnK9Fz4LUGC2a/e5mS5lG3KSlW8B0eOOtnQ3+NOimJlbW1W9Sr5ybhmnAbR0PCf7rucnjZosZG4C/IlEnpXXc/roHVeIvLx3Wz0KP2rmEYbkOAhw90Ew1dEO1lnaqqjTRhz5FZ3hn26AB2EnSIoMRKrhipnj9CPGRajas21A9UZm3PkBsMDrO8CZ2PgK+wjEepaekhzWeMLfiT166FGJisXzvYYe/NblvrjjDkxFXYRMz8HjABMZuZPBeBCG5RVb0mf4Y1fvracZV4ZSAzHXRTR1jxtsLvjcvNXYkX6/QFkpe6J8Vo/CT2LAc8seBpcFrPXN8ontUQKyxX7xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH0PR11MB5901.namprd11.prod.outlook.com (2603:10b6:510:143::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 20:24:25 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:24:25 +0000
Date: Fri, 11 Dec 2026 12:24:23 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Brian Nguyen <brian3.nguyen@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 3/6] drm/xe: Add a device-wide TLB invalidation list
Message-ID: <axxb9/zhjYXykFZa@gsse-cloud1.jf.intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-11-brian3.nguyen@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211001041.2772922-11-brian3.nguyen@intel.com>
X-ClientProxiedBy: MW4PR04CA0038.namprd04.prod.outlook.com
 (2603:10b6:303:6a::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH0PR11MB5901:EE_
X-MS-Office365-Filtering-Correlation-Id: 34dfca9d-d3f7-48e4-8974-08df57c4bfd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|11063799006|18002099003|56012099006|22082099003|261028144727099003|261022105027099003|261026121527099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: G4qSMncYQyAC+nWhW+m61gZZP90e44kj519q3UtKAWu1/LSE0NU3fEdE6HATwT0gFjypFMXK75gW5IgcJj5GxnIa2FYJMqxuVx8bz04uPs8XDHTTfsr9ksYZcV+xvKe4xxr7IsQk2C+qvS4t8eurzO3bzeOcd9CdOOatn5/vlEHVFLxJdRRHKMjSOnw27ijojHGpVU4H/NjggKOlgm5jezq5GgOvqjCQ/pe2WxaEtrLSy+kSrDmzIkU5+kex1tOhyPvPJozfhLlrytfhyRwG6MDUx2FZy0TXb06TKcx2LTjYd1vxGTRg3ZysyqiwraOd8Qksa0T+m+0DTJ1eHGhQSI5hhCT+t21udIfqBFRLlE+3MLm4AmUzJcjaz+WbkgUC36zbuyxKHfYZKC+k3PzlnCuOJd5Ngos8+fD+QzA+w3IFKgQli3+yrDX/dXB6WE4vDgpUZ8206ahkW5TKTWNpCsCUMISEmLnqPGk91uLAKz0cvoAHxd5k7yFv/LpR00FIyw07PTFdvSHMMt3BE71O7vlvxAUdQWbaATPj41sp468dcOmk4v1V+A+5zgYCTD0SNo5CotAz8d+5PbcGM2HdD57Dv3olVvw4LcLrbPsPxdeZS7zmENbKyYOH87Ug9dkY1NJ2zv1zHxreVUj0OyvjPE7w1pBwcUPrWbOmz9oxzLE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(56012099006)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5Xi+9xhTSAZR45LQDBZ/GOj2RzJy9vo+nNJCgh0Ic5mD6GAtQaS3fv+WtVYr?=
 =?us-ascii?Q?kENnByd3ELa/lk4idcOlOR9JDQ1NLYLh51oaxIp9QmNJ7JH7mBPCEMTg/Nbh?=
 =?us-ascii?Q?3FXuRURQHodDtbzOd7VXkFqf/xng9ols5hz1btm3cDLgN2Pz7ltE60YGfXp/?=
 =?us-ascii?Q?E9dQQZIS1WeajF01XNW7fau+eJxXTVNAXsiGj1LbMadK4P5Qmf/aI2yRt7kZ?=
 =?us-ascii?Q?XDMQQzMk0JeJ3zkUVyNi5rZh4v4vct70hwkJiWT9+svvu64GMLH7uC7Gx18Y?=
 =?us-ascii?Q?hbElh2L8vlsUADGMlbCcehA1fBswvHWWaaXzr85YS70BprWkA7bHe81FDOmE?=
 =?us-ascii?Q?pcFlNMjskZoLJ1l7j864Vwvw/RbUZ++WXNm/eP5I1ZXhbkkux6SutD2JkE6N?=
 =?us-ascii?Q?uqLL8nUns8DY02fft8fTWTPu0NlTcp6hXl9tOhbpKNQzJDZzpvi3aVNUe9ia?=
 =?us-ascii?Q?xBWsqp1u9VBWf9du5QKPIBkCkeJ8ZzXxU3gyQjV/RO+zfPkrkaR51S4db8NN?=
 =?us-ascii?Q?EZx2G/ZvPYzZJOxtEZ6aK7rAp8ZbyU/6U0hdEi59fJrCrHo+4akI5fnP6MAm?=
 =?us-ascii?Q?MmkAe1VmvPUo3oCfmK6I/Us05z3zjlNJjovHYeNi07TrI5oMs4gR6TwfZeOJ?=
 =?us-ascii?Q?3UVQxpuawfW3nKAFFomn4PTFVAy1WzlRzhPoWR2HE0x/fFj0LH451HtIrieO?=
 =?us-ascii?Q?5zmX1GD87qroEi19JVr6oX3UQl/RPuYW3cU4wpj/Jn/1qG8WHbTCmplAR+aw?=
 =?us-ascii?Q?l/ppqQ5HPVxI6UiyFihH0DV4KS5V76+2Cqi+iVBOns72ZpgtpEndlEnVvhvl?=
 =?us-ascii?Q?LMnUcSYD61AWXkK9sUvjT7tBiXH19mgSsrGRUHlSKCA6YlX144nZbuodEUti?=
 =?us-ascii?Q?6bUkLjtd3+a7FnZE9+a7JrBz/eMw2uoWwzeCPmp1gHBzkLM/MLwe8i4wt6fK?=
 =?us-ascii?Q?HLPPhmZRp9ctReGuDRKhRQ5cRjNgAmR0dPuSGGriDQKyqm1I5E/9D5uf2WuY?=
 =?us-ascii?Q?lX1gcqRhyOgYiKFi4kloLWv2kH/tzDHnIN895WmgT7J+sLk7cVMJPNGTUEPM?=
 =?us-ascii?Q?Qv+sW4DPDXvmBDH4HKCRVMcGomI3OYXfpoKJOja/ObleIZj6ZLZOyXw17Fb7?=
 =?us-ascii?Q?dJFCUn6IWBS9iFY1iCBx8r2dHFPLqszsB9NxIjz/14ZsXjlrx8y3BoJ6rG8p?=
 =?us-ascii?Q?rHQ57By3zTuhnsqYMj2S6XuU36ofD1+GRBO1/v3D49mVoUTzLtSGkdzkchin?=
 =?us-ascii?Q?Zhb15VREnI9+7WnvrcgjvUU2SZlbIJwiODBtbtID1zlmZom6/6OHX6A2qS+n?=
 =?us-ascii?Q?+3Rh42XTWuri/B5E7DnCiIW9cWsGapxFOuLsNC9JJCPht4nq4az17fUOt2HQ?=
 =?us-ascii?Q?NmxyMB89b5SP4/ySkFYROPwF0CNgfH7bbfPBI5NNMZlFXuN0Wf5EwhELz2Et?=
 =?us-ascii?Q?8AxDvZ049BNPXhb53lQQ8UH3q8M649LZXQUua0kYostCdrq5wsxBH++CouHe?=
 =?us-ascii?Q?RucxZnDfVvqbCf8kbo1plVIwBd+ga2sxgPn6/Q9mESM7Kq56HZxSIcjBXlFN?=
 =?us-ascii?Q?TVBnaNz1vUZhp7nSlVbFSiHU+fYromp/JDkFJ5nfNKcnNgfkSRQQig8C6cgM?=
 =?us-ascii?Q?toGAry96hgkZq5+ZlneiUIH0BOa1cpyxhNknUg0aSUlWH9BUYIYvh9XXsM82?=
 =?us-ascii?Q?Nfp3thMELOKyrhL3mjR7Jmfi5EttEqN/3Fl121sttP8CyTp78sM6c8YBrVh0?=
 =?us-ascii?Q?oE/2UomNbA=3D=3D?=
X-Exchange-RoutingPolicyChecked: XAG2eZKZn8Hr4mvFbkGMzESNU1KL5ozqmZDHnxzeCcAhYaIL5eLdH5kChSFpAUyVidgxfGOs/uhsD6c+LrisyeOLbMme8c+oKhCmWySwi802tHUadtgyQDJKNepoMidSffZRrawtPsmWHOxaeeVA06F0xKf7VWDO9HPp3uHyTe88TiuKG4//Nd2NVxuXaX+wbP+cNltkZE/bQYZUPR1UhpI/BrsWgZVvdXDBMxJZkI/UEAWF2Dnsgh0IJdfD0dneGZuqW6r+a8bNnPaPsKIvVFBw5ta9xKov2Ow0pHTtYYBOhXnv0CtwLJsF42xwl3Sn2J4CvabKUKAa3v+Rm+fCCg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 34dfca9d-d3f7-48e4-8974-08df57c4bfd6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:24:25.5207 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RPy96+MoPwX5hZcbBIe1HEfh/duiekBokZ9fOQ659cYZ2c/5V5qPkj9hywbJnIClWJhqOm9zk55kTAF3K3k/sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5901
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:10:45PM -0800, Brian Nguyen wrote:
> Keep every TLB invalidation of a device in an array as it is initialized,
> using its index as an id for the client to track. Exec queues index their
> TLB invalidation state by that id from an id mask, rather than the
> expected tile and GT type, and binds look up TLB invalidation by id in
> the array.
> 
> Page reclamation needs special handling due to PPC requirements, so a
> tile's page reclaim list will only go to the job of its primary GT's id.
> As that lookup relies on a primary GT, disable page reclaim when the
> primary GT is disabled via configfs, the same way SR-IOV is.
> 
> GTs are still added in the same for_each_gt order, so TLB invalidations
> will retain the same ordering.
> 
> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_cpu_bind.h         |  4 ++-
>  drivers/gpu/drm/xe/xe_device_types.h     | 12 +++++++
>  drivers/gpu/drm/xe/xe_exec_queue.c       | 44 +++++++++---------------
>  drivers/gpu/drm/xe/xe_exec_queue_types.h |  6 ++--
>  drivers/gpu/drm/xe/xe_pci.c              |  4 ++-
>  drivers/gpu/drm/xe/xe_pt.c               | 35 +++++++++++--------
>  drivers/gpu/drm/xe/xe_tlb_inval.c        | 23 +++++++++++++
>  drivers/gpu/drm/xe/xe_tlb_inval.h        |  1 +
>  drivers/gpu/drm/xe/xe_tlb_inval_types.h  |  2 ++
>  9 files changed, 83 insertions(+), 48 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_cpu_bind.h b/drivers/gpu/drm/xe/xe_cpu_bind.h
> index 4652935d213d..826b1f17903c 100644
> --- a/drivers/gpu/drm/xe/xe_cpu_bind.h
> +++ b/drivers/gpu/drm/xe/xe_cpu_bind.h
> @@ -8,6 +8,8 @@
>  
>  #include <linux/types.h>
>  
> +#include "xe_device_types.h"
> +
>  struct dma_fence;
>  struct iosys_map;
>  struct xe_cpu_bind;
> @@ -76,7 +78,7 @@ struct xe_cpu_bind_pt_update {
>  	/**
>  	 * @ijobs: The TLB invalidation jobs, individual instances can be NULL
>  	 */
> -#define XE_CPU_BIND_INVAL_JOB_COUNT	4
> +#define XE_CPU_BIND_INVAL_JOB_COUNT	XE_MAX_TLB_INVAL
>  	struct xe_tlb_inval_job *ijobs[XE_CPU_BIND_INVAL_JOB_COUNT];
>  };
>  
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index b1674a9e6c8c..385ae873c4b2 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -48,6 +48,7 @@ struct xe_i2c;
>  struct xe_mmio_gem;
>  struct xe_pat_ops;
>  struct xe_pxp;
> +struct xe_tlb_inval;
>  struct xe_ttm_stolen_mgr;
>  struct xe_vram_region;
>  
> @@ -87,6 +88,9 @@ enum xe_page_size_alloc_ctrl_mode {
>   */
>  #define XE_MAX_GT_PER_TILE 2
>  
> +/* Most TLB invalidations of a device: one per GT */
> +#define XE_MAX_TLB_INVAL	(XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE)
> +
>  #define XE_MAX_ASID	(BIT(20))
>  
>  /**
> @@ -612,6 +616,14 @@ struct xe_device {
>  	/** @cpu_bind: CPU bind object */
>  	struct xe_cpu_bind *cpu_bind;
>  
> +	/** @tlb_inval: TLB invalidations of the device */
> +	struct {
> +		/** @tlb_inval.list: The TLB invalidations, indexed by their id */
> +		struct xe_tlb_inval *list[XE_MAX_TLB_INVAL];
> +		/** @tlb_inval.count: Number of TLB invalidations */
> +		u8 count;
> +	} tlb_inval;
> +
>  	/** @atomic_svm_timeslice_ms: Atomic SVM fault timeslice MS */
>  	u32 atomic_svm_timeslice_ms;
>  
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> index b1a8ef66ea47..a3906d4ba8e2 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -28,6 +28,7 @@
>  #include "xe_macros.h"
>  #include "xe_migrate.h"
>  #include "xe_pm.h"
> +#include "xe_tlb_inval.h"
>  #include "xe_trace.h"
>  #include "xe_uc_fw.h"
>  #include "xe_vm.h"
> @@ -166,38 +167,27 @@ static void __xe_exec_queue_free(struct xe_exec_queue *q)
>  	kfree(q);
>  }
>  
> -static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q)
> +static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q,
> +				u32 tlb_inval_mask)
>  {
> -	struct xe_tile *tile;
> -	int i = 0, j;
> -	u8 id;
> +	unsigned int i;
>  
> -	for_each_tile(tile, xe, id) {
> -		for (j = 0; j < (XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1); ++j, ++i) {
> -			struct xe_dep_scheduler *dep_scheduler;
> -			struct xe_gt *gt;
> -			struct workqueue_struct *wq;
> +	for (i = 0; i < XE_EXEC_QUEUE_TLB_INVAL_COUNT; i++) {
> +		struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
> +		struct xe_dep_scheduler *dep_scheduler;
>  
> -			if (j == XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT)
> -				gt = tile->primary_gt;
> -			else
> -				gt = tile->media_gt;
> -
> -			if (!gt)
> -				continue;
> -
> -			wq = gt->tlb_inval.job_wq;
> +		if (!(tlb_inval_mask & BIT(i)))
> +			continue;
>  
>  #define MAX_TLB_INVAL_JOBS	16	/* Picking a reasonable value */
> -			dep_scheduler = xe_dep_scheduler_create(xe, wq, q->name,
> -								MAX_TLB_INVAL_JOBS);
> -			if (IS_ERR(dep_scheduler))
> -				return PTR_ERR(dep_scheduler);
> -
> -			q->tlb_inval[i].dep_scheduler = dep_scheduler;
> -		}
> -	}
> +		dep_scheduler = xe_dep_scheduler_create(xe, tlb_inval->job_wq,
> +							q->name, MAX_TLB_INVAL_JOBS);
>  #undef MAX_TLB_INVAL_JOBS
> +		if (IS_ERR(dep_scheduler))
> +			return PTR_ERR(dep_scheduler);
> +
> +		q->tlb_inval[i].dep_scheduler = dep_scheduler;
> +	}
>  
>  	return 0;
>  }
> @@ -247,7 +237,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
>  		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
>  
>  	if (q->flags & (EXEC_QUEUE_FLAG_MIGRATE | EXEC_QUEUE_FLAG_VM)) {
> -		err = alloc_dep_schedulers(xe, q);
> +		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
>  		if (err) {
>  			__xe_exec_queue_free(q);
>  			return ERR_PTR(err);
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> index 44a41ddc7a05..e99f34c03a12 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
> +++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> @@ -10,6 +10,7 @@
>  
>  #include <drm/gpu_scheduler.h>
>  
> +#include "xe_device_types.h"
>  #include "xe_gpu_scheduler_types.h"
>  #include "xe_hw_engine_types.h"
>  #include "xe_hw_fence_types.h"
> @@ -219,10 +220,7 @@ struct xe_exec_queue {
>  		bool suspended;
>  	} lr;
>  
> -#define XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT	0
> -#define XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT	1
> -#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	\
> -	((XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1) * 2)
> +#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	XE_MAX_TLB_INVAL
>  
>  	/** @tlb_inval: TLB invalidations exec queue state */
>  	struct {
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 2af9258f74b1..bd14f883ccc1 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -840,7 +840,9 @@ static int xe_info_init_early(struct xe_device *xe,
>  	xe->info.has_i2c = desc->has_i2c;
>  	xe->info.has_llc = desc->has_llc;
>  	xe->info.has_mert = desc->has_mert;
> -	xe->info.has_page_reclaim_hw_assist = desc->has_page_reclaim_hw_assist;
> +	xe->info.has_page_reclaim_hw_assist =
> +		xe_configfs_primary_gt_allowed(to_pci_dev(xe->drm.dev)) &&
> +		desc->has_page_reclaim_hw_assist;
>  	xe->info.has_pm_pme = desc->has_pm_pme;
>  	xe->info.has_pre_prod_wa = desc->has_pre_prod_wa;
>  	xe->info.has_pt_mirror = desc->has_pt_mirror;
> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index 0e0bf428df0f..4fce2ae0b4a4 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -2805,16 +2805,10 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
>  		for_each_tlb_inval(q, i) {
>  			struct xe_dep_scheduler *dep_scheduler =
>  				q->tlb_inval[i].dep_scheduler;
> -			struct xe_tile *tile =
> -				&xe->tiles[i / XE_MAX_GT_PER_TILE];
> -			struct xe_vm_pgtable_update_ops *pt_update_ops =
> -				&vops->pt_update_ops[tile->id];
> -			struct xe_page_reclaim_list *prl = &pt_update_ops->prl;
> +			struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
>  			struct xe_tlb_inval_job *ijob;
> -			struct xe_gt *gt = i % XE_MAX_GT_PER_TILE ?
> -				tile->media_gt : tile->primary_gt;
>  
> -			ijob = xe_tlb_inval_job_create(q, &gt->tlb_inval,
> +			ijob = xe_tlb_inval_job_create(q, tlb_inval,
>  						       dep_scheduler,
>  						       vm, vops->start,
>  						       vops->last, i);
> @@ -2824,14 +2818,25 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
>  			}
>  
>  			update.ijobs[i] = ijob;
> +		}
>  
> -			/*
> -			 * Only add page reclaim for the primary GT. Media GT
> -			 * does not have any PPC to flush, so enabling the PPC
> -			 * flush bit for media is effectively a NOP and provides
> -			 * no performance benefit nor interfere with primary GT.
> -			 */
> -			if (xe_page_reclaim_list_valid(prl)) {
> +		/*
> +		 * Only add page reclaim for the primary GT. Media GT
> +		 * does not have any PPC to flush, so enabling the PPC
> +		 * flush bit for media is effectively a NOP and provides
> +		 * no performance benefit nor interfere with primary GT.
> +		 */
> +		for_each_tile(tile, xe, j) {
> +			struct xe_page_reclaim_list *prl =
> +				&vops->pt_update_ops[j].prl;
> +			struct xe_tlb_inval_job *ijob;
> +
> +			if (!xe_page_reclaim_list_valid(prl))
> +				continue;
> +
> +			/* Skip if no job was created for the primary GT */
> +			ijob = update.ijobs[tile->primary_gt->tlb_inval.id];
> +			if (ijob) {
>  				xe_tlb_inval_job_add_page_reclaim(ijob, prl);
>  				/* Release ref from alloc, job will now handle it */
>  				xe_page_reclaim_list_invalidate(prl);
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
> index 50380b1e15e1..6b6a368fd4c4 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
> @@ -5,6 +5,7 @@
>  
>  #include <drm/drm_managed.h>
>  
> +#include "xe_device.h"
>  #include "xe_device_types.h"
>  #include "xe_force_wake.h"
>  #include "xe_gt_stats.h"
> @@ -195,6 +196,10 @@ int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *x
>  	if (IS_ERR(tlb_inval->timeout_wq))
>  		return PTR_ERR(tlb_inval->timeout_wq);
>  
> +	xe_assert(xe, xe->tlb_inval.count < ARRAY_SIZE(xe->tlb_inval.list));
> +	tlb_inval->id = xe->tlb_inval.count;

I'm seeing where 'tlb_inval->id' is used in this series...

Everything else LGTM.

Matt

> +	xe->tlb_inval.list[xe->tlb_inval.count++] = tlb_inval;
> +
>  	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
>  }
>  
> @@ -218,6 +223,24 @@ int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
>  					 "gt-tlb-inval-job-wq");
>  }
>  
> +/**
> + * xe_tlb_inval_gt_mask() - Mask of the GTs' TLB invalidations
> + * @xe: The xe device
> + *
> + * Return: Mask of the ids of every GT's TLB invalidation.
> + */
> +u32 xe_tlb_inval_gt_mask(struct xe_device *xe)
> +{
> +	u32 tlb_inval_mask = 0;
> +	struct xe_gt *gt;
> +	u8 id;
> +
> +	for_each_gt(gt, xe, id)
> +		tlb_inval_mask |= BIT(gt->tlb_inval.id);
> +
> +	return tlb_inval_mask;
> +}
> +
>  /**
>   * xe_tlb_inval_reset() - TLB invalidation reset
>   * @tlb_inval: TLB invalidation client
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
> index a8bb8fdf0646..d8f2bf85bf83 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.h
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
> @@ -16,6 +16,7 @@ struct xe_guc;
>  struct xe_vm;
>  
>  int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
> +u32 xe_tlb_inval_gt_mask(struct xe_device *xe);
>  
>  int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
>  			     struct workqueue_struct *timeout_wq,
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> index be0f8e99172e..eec95f1a8f29 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> @@ -100,6 +100,8 @@ struct xe_tlb_inval {
>  	struct xe_device *xe;
>  	/** @ops: TLB invalidation ops */
>  	const struct xe_tlb_inval_ops *ops;
> +	/** @id: Index in the device's TLB invalidations */
> +	u8 id;
>  	/** @tlb_inval.seqno: TLB invalidation seqno, protected by CT lock */
>  #define TLB_INVALIDATION_SEQNO_MAX	0x100000
>  #define TLB_INVALIDATION_SEQNO_INVALID	TLB_INVALIDATION_SEQNO_MAX
> -- 
> 2.43.0
> 
