Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC954606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 20:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hYEIzFcp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 792F710E9F8;
	Fri, 11 Dec 2026 20:40:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE2C510E9F8
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 20:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797021651; x=1828557651;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=sBvsboPJOhAwQMcp7nWpsfhWx7DCfPs/34A6wd03TJA=;
 b=hYEIzFcpyQmZurl9SQV8uqU7TOWn0VEhQmA/BjRAT1Mc3eRchmGo3hGB
 cuat5/iMFWtKL3nDknH3vDkLKLZvPPApTGXkXSAelX6xAhbh1SpaNzZty
 irBylBlAuHqSsm/L6OnTF71voPEITOIdrsYGzB/S2Aw7m5TKXCtLzztKn
 sOZhG0Q8M/YRusjs6nlbUR3swBNP1AIwW8r1BWPl6YrJrIicNj2W0LKoo
 6PfMGKpm72KXv1dc8Fk98ZHcCUIRDCn+/x3aIX9R7diSblz+0am/+u6xz
 sb2QW+IQNR9Y6BjRGAjpaZ1Fu8KuEIYtKH0r5LNGHojMLSFktPLi5I8C9 w==;
X-CSE-ConnectionGUID: 0LVryaZ6RuK+lItroZ9xFg==
X-CSE-MsgGUID: sIU5TbPRSsWLvomZZ2mrlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6000013"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6000013"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:40:51 -0800
X-CSE-ConnectionGUID: O/eBG2DWRxWqRXfp6aAEGA==
X-CSE-MsgGUID: k8bqW/PST/asPh1zJOkLgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15858591"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:40:50 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:40:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:40:49 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:40:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lq3PAITHI16L5fLHgSkkmIj7pG5QN8yFPH4O/Q8/G66TBZC8wbSWaqeLqwF0vI1Qa+7wbc35SYP+bPInMbXJBf+/XeGV4x1YuO1PZJMtGfhyE7ETenLLA62YmDetlsqgZbsADhWFShBdf6TH3bdTKb7MxWHQHqAxor6rN7sxydyzVY4xN/KkT3NyNLEksFq/MVOhlxy4waVC0zsZXqNbO+5LyVrWL+vBxFVHW64hfcobVDiNhBOit8NZSeVXauPbYOc0S/j7S8VPFXiQt0cUmYSoBLz8bXlYYgO74rWpByuEjT5Fvb26aTyT98UbUta1Zak8NJtBamTWYcUVWUjqeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sBvsboPJOhAwQMcp7nWpsfhWx7DCfPs/34A6wd03TJA=;
 b=CJYbnD34RyA0KqJMTgklQtPxMV0/42g3WBpAALg4LSj253q2bSSNEaa77GJ5JVTLs/aEWFLYKvyCiTSFGKxMf9+29s3BXpC62Hv1t9Id3FfbxHbBFTGfIycCcgGwgYle4CwSToV8+a+PXSc8DkB7oysokxKOjvG0MoiiJtTYXM5KvgrELM8OsXxpBEp/c/N4SZeVSPhtblbFPtY6og+StIQZP9y4EiLnK/yajUMZGmEwPV0078N8hNl61ljtyaXLsCeMh2S+JF4L/Jhd1GDQbhHAQ6nSnCvI5fUPtE2HZ5DGjysKvvZshae0HffkJ7UhRBB+eZMcazaTEPHYBEAr2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS6PR11MB281697.namprd11.prod.outlook.com (2603:10b6:8:529::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:40:44 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:40:44 +0000
Date: Fri, 11 Dec 2026 12:40:42 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Brian Nguyen <brian3.nguyen@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 5/6] drm/xe: Let the CPU bind queue hold every TLB
 invalidation
Message-ID: <axxfyshvsBW6q8OM@gsse-cloud1.jf.intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-13-brian3.nguyen@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211001041.2772922-13-brian3.nguyen@intel.com>
X-ClientProxiedBy: MW4PR03CA0154.namprd03.prod.outlook.com
 (2603:10b6:303:8d::9) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS6PR11MB281697:EE_
X-MS-Office365-Filtering-Correlation-Id: 148cc3b5-65f5-477e-2629-08df57c7076d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|261022075727099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: O9IMnxvSeONi3+vJzKswOJMRw6rAkQK2Vg8yN4jxYVpN+KCesJcwKEyVf+pnetMSf28NeVlcYoluYtSnkve/C92M5fi+Oc7nYxgo3muz80FY3fz/oB83JuDuk1GTRX/NKg+gVntuAWCJ22iVJMZrURgUuGO9N/njDO7T94ZP5CG8N+k8Kr/TSGiaQuz3qzgAWmzH+IC5MXR3RJwAA8eYumlW/CovcqW9xHJjO+kjGRvVVmEMKdz2znQF0LLyUmQZc1kAR2oBxilcY6XOr4m3bfhZxO6r6nBpZHtM0gFD4EMxQXcg3vne7UkdILn36+zr1hwUfiUvJBEzMIl86W5e7gq1/ch4JhYyuY0XjOfEwCE1/jWwj7pjkX8EUwnIP5d5IO2cMKj0ry1K8MRQzbW4xhOdb4WgTrwKrKdtFAPGs0U+izt5FemBUmONevzsrKdUoYGJuVPxmLnkZKtdce1wtZ0ApXR4zslRj8L2JpovZBT3ysLbb1DWD26OPlpf4QLkvf6dT83N5c0EpDf6P/rhnfdz6lfa4CUnj78UFIjEHEUDhnJb7ld6/rXurdEnXP8t2dWx2Im4nDtB59CRmw/eQ8DT4Y5VsW+Q7fWG02MyCdC2nwNXo7DsNhrXHJTjy+7ZO+umtmGTcXdlrTsuaJetoGeJzbo7xr65dYD9W0dZ4X8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(261022075727099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YnszfY2twQV/0W3TiBvZxlBq6ySvJt+AFUB7g3qHuieRortzgMWA8Ys2y+uW?=
 =?us-ascii?Q?DIfvI13+Nl8bcAkzTCqTLYa0wq48B/v+hlF4cMp89WquijP0Qp9sTQZIitIA?=
 =?us-ascii?Q?9K3TxVgF8nhGyBKZ/MQMQ8tz/JRvk+HAQdgm6XAv1KbRCflIzpYI98FSSJ/a?=
 =?us-ascii?Q?SrImokttOdccWsWDfkr4dEblZAlw7DomKBVmHtluDPHwfwQGfFFSbof3TS/4?=
 =?us-ascii?Q?k2K5S8UYtRTalvMyN4aPyWmOIITmNdoYCr6FtgxlPrqnZd2435iTRSi1Kkku?=
 =?us-ascii?Q?hcDEzECMLlnVi0yInIRQtbhSOYBzuercIKtve5EJQ2DmHtZjxJXwo9uH7TL0?=
 =?us-ascii?Q?QIPsc/uGF2tA9kRQLBMgLQXutPVSWda2cQbXDfnI1eTcUS/qpiUJnWHxDl6J?=
 =?us-ascii?Q?4MemE9UiUznRQ/IXt9U8U6QHTQppY0gjvP7EeBCLyEI81DfaQiVWp+OPjDYz?=
 =?us-ascii?Q?4XLBU9jAHjXcXe7WFMXjrk0Kfzq/iNppCgj3xeNYwWjVgEkcLzub/S5h42XQ?=
 =?us-ascii?Q?YoYPenD0vi2bjypRQUJ+pYs4UixdZMr4MXXOlHHtK2kTx7Klare0N4zTtmFd?=
 =?us-ascii?Q?kyrbovP988oZI9TYVDDqvLTDnFF42US9mmXtV8bO0dDZWqxvpxMCXbMzwKit?=
 =?us-ascii?Q?f815G2BaAmUWaTRjAXdHXfu2O+hIthC2uj3GFUQkiaspjNyYVn/lezO6TgmX?=
 =?us-ascii?Q?zeW2O7mbxtX7HV6HeCu0bDYYdqHOd0pe/aCLhYKl9PXmCG98EaAM2icjhjEo?=
 =?us-ascii?Q?rPrRC+u5s3HyyVcel0iTIiwrtuCQY171qYqsmSl1LO5Y62V5EFXsUFEkeh85?=
 =?us-ascii?Q?1fx31mzX80/Yi81d7fp/pauOBsByRUD4sGX+RBfwaegULxYe9BnvWSjvw4bS?=
 =?us-ascii?Q?L7j7IP03A8iT7xj/KHSo2wt0SKNRDHGmnzUF92+aBzys4/fWytDVRRzgUQ0E?=
 =?us-ascii?Q?6dj9dtV0gepfR6DRTT8yEsi4HvLY87k3OYdfc/xfH++WgIUUybEeONV5dfha?=
 =?us-ascii?Q?LtZa/oGx0mnbPUYhX7huufgot3uTXjBbrz1fnMBi+pcwNjGcNoP9509bt7I/?=
 =?us-ascii?Q?Ya0nEqm4Ul0AmhdLEAl02VPFVqLIDkLThjzvaavzqJgkHb40tIktpu/MMHqT?=
 =?us-ascii?Q?j+Sal7NF/ipp9gjlNs6Jl810YH/M/KLyu/M0WTUcZgs5XiEAGUQ8Z7sR7pw6?=
 =?us-ascii?Q?eGbL5uJzSo1I2+BP8ED82ieu8VzeA72UXCgGfN658D2UIEv7CKK7zxTf0Ymx?=
 =?us-ascii?Q?0m6MKA1M5Wx3USlrUBVGL9ZEho8mcmIugGTekdXgJN5exrbGyNppYfJq/cHK?=
 =?us-ascii?Q?AI316/wgt+uh0Lnb3jFiutWB4tOwv191lguJWFO3cDU+JBlOx2wZHaHvK9a5?=
 =?us-ascii?Q?jjSzCkPpMkc3435om9apPQCoC7UfXF6x/ROlzrU2zzopBvpHcsapLJ5IIAtk?=
 =?us-ascii?Q?D8474hZ28J8VX6qi8JakPmm607A8fzao/Th08gfUfbHdiP3KgAtVAk6CAFPi?=
 =?us-ascii?Q?Ei2lK1ztNt4xLMadzeiNoWR2u5DuOjOUm0WyJb106VXEgV67bhjLZpYtvwOc?=
 =?us-ascii?Q?ac3INnuUfjGrjmJvLYHxccNDQYW53FS1gHVpfWVI/RWt7X6JD3B1wm4vhRJH?=
 =?us-ascii?Q?qE/LLY9kKVBXQNz1Cr6C3xO27mHWk9TkmJNL7hvxclv9hH34e1Kk4yoDiTj/?=
 =?us-ascii?Q?igW1ePcUS27dh7VJFG6olnJ7W8Fryu/vLWSGeUZPa2W4jrJTbOeYOKfKiRDe?=
 =?us-ascii?Q?yHX9Pr4TSdoUPFqCLm/jjNQKbtbAAwE=3D?=
X-Exchange-RoutingPolicyChecked: Wha70+vCDMnPsyjvE4vmQloieE64/tOVJYzyLrsqX+jWXEsk9rmJ+g72O+qf+AxgB5i6HNgBNxprevAht2VWRtay61HGO8buX06QSb1Id3b2z5eLk9iqj+pcRQSIKOtDNezcu3Aaa9C3kwrloPvasE4fAE5GvJ2lNoQWxM9/fn5URpKCLBTQBWTL9P8Rp1XAfx+s5Ex53RagywZGL29YDg2M0QnKtJ06g1b0TTyj60jCWhzzGFHfUJzqKAkr2myi7TbMQRtN3/30nfXiDU6zp1Ft3P/uptq2PqiIHQXNcnL0jSUqcscpzGxuESKeXKwQR7tFRdyB23OlzhZ3ZMU7Iw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 148cc3b5-65f5-477e-2629-08df57c7076d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:40:44.6126 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yn8aYjzisjPxb9Xc5GLHh0LAvOCWCzyCiZeE5sEzbYkoNzirgkv/XsgtBeUm4rc4WPEjE7mtOmk86hU2RXVx7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB281697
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

On Thu, Dec 10, 2026 at 04:10:47PM -0800, Brian Nguyen wrote:
> The CPU bind queue handles kernel rebinds of every VM, but only holds
> the GTs' TLB invalidations. Give the CPU bind queue every TLB
> invalidation of the device at creation. Other migrate queues may
> allocate unused schedulers, but invalidation jobs are still gated by
> the VM's mask.
> 
> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_exec_queue.c |  2 +-
>  drivers/gpu/drm/xe/xe_pt.c         |  9 +++------
>  drivers/gpu/drm/xe/xe_tlb_inval.c  | 15 +++++++++++++++
>  drivers/gpu/drm/xe/xe_tlb_inval.h  |  1 +
>  drivers/gpu/drm/xe/xe_vm.c         |  8 +++-----
>  5 files changed, 23 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> index 76db9e9655ab..733d2fe33b9c 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -237,7 +237,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
>  		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
>  
>  	if (q->flags & EXEC_QUEUE_FLAG_MIGRATE) {
> -		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
> +		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_all_mask(xe));
>  		if (err) {
>  			__xe_exec_queue_free(q);
>  			return ERR_PTR(err);
> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index 4fce2ae0b4a4..16063f04e326 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -2133,11 +2133,9 @@ xe_pt_update_ops_rfence_interval(struct xe_vm_pgtable_update_ops *pt_update_ops,
>  
>  static int vma_reserve_fences(struct xe_device *xe, struct xe_vma *vma)
>  {
> -	int shift = xe_device_get_root_tile(xe)->media_gt ? 1 : 0;
> -
>  	if (!xe_vma_has_no_bo(vma) && !xe_vma_bo(vma)->vm)
>  		return dma_resv_reserve_fences(xe_vma_bo(vma)->ttm.base.resv,
> -					       xe->info.tile_count << shift);
> +					       hweight32(xe_vma_vm(vma)->tlb_inval_mask));
>  
>  	return 0;
>  }
> @@ -2491,7 +2489,6 @@ static int __xe_pt_update_ops_prepare(struct xe_tile *tile,
>  	struct xe_vm_pgtable_update_ops *pt_update_ops =
>  		&vops->pt_update_ops[tile->id];
>  	struct xe_vma_op *op;
> -	int shift = tile->media_gt ? 1 : 0;
>  	int err;
>  
>  	lockdep_assert_held(&vops->vm->lock);
> @@ -2500,7 +2497,7 @@ static int __xe_pt_update_ops_prepare(struct xe_tile *tile,
>  	xe_pt_update_ops_init(pt_update_ops);
>  
>  	err = dma_resv_reserve_fences(xe_vm_resv(vops->vm),
> -				      tile_to_xe(tile)->info.tile_count << shift);
> +				      hweight32(vops->vm->tlb_inval_mask));
>  	if (err)
>  		return err;
>  
> @@ -2802,7 +2799,7 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
>  #endif
>  
>  	if (needs_invalidation) {
> -		for_each_tlb_inval(q, i) {
> +		for_each_vm_tlb_inval(vm, i) {
>  			struct xe_dep_scheduler *dep_scheduler =
>  				q->tlb_inval[i].dep_scheduler;
>  			struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
> index b938e77b4ad9..8ab158bfb766 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
> @@ -162,6 +162,7 @@ static void primelockdep(struct xe_tlb_inval *tlb_inval)
>   * @job_wq_name: Name of its job workqueue
>   *
>   * Initialize the software state required for TLB invalidation.
> + * Must be called before the CPU bind queue is created.
>   *
>   * Return: 0 on success, negative error code on failure.
>   */
> @@ -196,6 +197,9 @@ int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *x
>  	if (IS_ERR(tlb_inval->timeout_wq))
>  		return PTR_ERR(tlb_inval->timeout_wq);
>  
> +	/* The CPU bind queue takes those existing at its creation */
> +	xe_assert(xe, !xe->cpu_bind);
> +
>  	xe_assert(xe, xe->tlb_inval.count < ARRAY_SIZE(xe->tlb_inval.list));
>  	tlb_inval->id = xe->tlb_inval.count;
>  	xe->tlb_inval.list[xe->tlb_inval.count++] = tlb_inval;
> @@ -241,6 +245,17 @@ u32 xe_tlb_inval_gt_mask(struct xe_device *xe)
>  	return tlb_inval_mask;
>  }
>  
> +/**
> + * xe_tlb_inval_all_mask() - Mask of every TLB invalidation
> + * @xe: The xe device
> + *
> + * Return: Mask of the ids of every TLB invalidation of @xe.
> + */
> +u32 xe_tlb_inval_all_mask(struct xe_device *xe)
> +{
> +	return GENMASK(xe->tlb_inval.count - 1, 0);
> +}
> +
>  /**
>   * xe_tlb_inval_reset() - TLB invalidation reset
>   * @tlb_inval: TLB invalidation client
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
> index f7e37bf882c4..56f647bb5fee 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.h
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
> @@ -17,6 +17,7 @@ struct xe_vm;
>  
>  int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
>  u32 xe_tlb_inval_gt_mask(struct xe_device *xe);
> +u32 xe_tlb_inval_all_mask(struct xe_device *xe);
>  
>  int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
>  			     struct workqueue_struct *timeout_wq,
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index 7477b2e8fdcc..471c49f6f793 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3637,10 +3637,8 @@ static struct dma_fence *ops_execute(struct xe_vm *vm,
>  	if (!vm_ops_setup(vm, vops))
>  		return ERR_PTR(-ENODATA);
>  
> -	if (!(vops->flags & XE_VMA_OPS_FLAG_SKIP_TLB_WAIT)) {
> -		for_each_tlb_inval(vops->q, i)
> -			++n_fence;
> -	}
> +	if (!(vops->flags & XE_VMA_OPS_FLAG_SKIP_TLB_WAIT))
> +		n_fence += hweight32(vm->tlb_inval_mask);
>  
>  	fences = kzalloc_objs(*fences, n_fence);
>  	if (!fences) {
> @@ -3669,7 +3667,7 @@ static struct dma_fence *ops_execute(struct xe_vm *vm,
>  
>  	if (!(vops->flags & XE_VMA_OPS_FLAG_SKIP_TLB_WAIT)) {
>  		xe_cpu_bind_job_lock(xe->cpu_bind, vops->q);
> -		for_each_tlb_inval(vops->q, i)
> +		for_each_vm_tlb_inval(vm, i)
>  			fences[current_fence++] =
>  				xe_exec_queue_tlb_inval_last_fence_get(vops->q,
>  								       vm, i);
> -- 
> 2.43.0
> 
