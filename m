Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78014606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U1dfnVIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E50410E0C7;
	Wed, 30 Dec 2026 19:30:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7CB510EDF4
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 19:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798659028; x=1830195028;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=T1lHKQoxFbyTGBX62PDxX1qO9JT9RjhNweketTOXteM=;
 b=U1dfnVIKCERpIbUCiVH/P8FNtVV3/dlObwmWYQQP1iidNy1GK2S2Cnn6
 0nsI8tiK7uFaRtNON01J/TaK/lsfn7q5oN9ABzIEFkog2BZ6+gHp1EqAM
 bJQsbJsjl7ywSuHlinCVz/JgoLQ8iKdzaQxrijeqRvt4Cd0FI0cGJA3N7
 flgahhmcsWKJHJXuhgp3gwMzw7iT8hDnEsUzyy0XH4S6Iow0dBzTHLPJ7
 J7muSzuhD1Ok1vho3uZhATiF8qmkqQfEYhCSwFU1k+LAWk0Td+lQLLvwX
 TKOpMtJZoIDxPfenMPR7Mz4tH96Qv9avfUmIBZuUgpI+XiWcPNlV/js9E g==;
X-CSE-ConnectionGUID: JjqPKx3LSZmK7vkhG6BehQ==
X-CSE-MsgGUID: O7wkgZBvQuCB60DCV2zSiA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7608366"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7608366"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 11:30:28 -0800
X-CSE-ConnectionGUID: PEH7BHpHTeOv45VahEG/7Q==
X-CSE-MsgGUID: MBkyji0XTbCnUq5FCCIB6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="22400474"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 11:30:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 11:30:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 11:30:27 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.12) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 11:30:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kuyZ+IFP3hUOy0rpNFXgcmEDhz+tXHLfMtEvAYG5TnRQ1c39E8rskrq/RehcM9DWhciEAkJu9IfUeCu7ZvsIIbq9koSjX1auJ25qGF9H8B4iV/ANoq/nS4SsyvZCJYl6RXZtofDHaaxEMbSVUd3S+irkyECYHy0bj0VbOQLv3tlFK0tDK/DxZ51nAf5KW3g8SxJuH14iL1vg/GzdkiZnvN4v5B8bS5iG9qRbNhg6C//ilpRHVZnTU/Cgw2kWTMBg3v1Vo/E1VdT5p8AaCwrsfLAFQCNbzeNBIN7JcsXcZiwpCQw8D/WInfeu0TjRtvMj+A3jT6QobhRpegcVcVh6ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8dz/GaMFmFqOIHfBYbQFjmJyLnV1rQUO5vkX/MUMy9Y=;
 b=fh3Mi6/6IRBJvSi+AeWr2QQFm9UptJEcSEW5SxVL4rZwal4I3neyysOFfxBTLmL+SLAe5W34bev/NgH7sJmMIbB5P1W/+p7GDxZ1MCSejLcFUyCkous53VM7tm9bD7l/DMvaavA2VKiQZEQmIYr0x1uE1BaPhJjR2DW2m9bTQ/+6UOCjosNlX2BTULs+f4EekG4nOn9ouCjYG4qp47YOvAEeeyviNFKqgqgnbBIbiBtT0OaA0EiIdmW6HxSlwc+9pzGf1Jj+OXqrxpUswtlUd43vBqZJDflGqeaT3TtFhfY5gd7Mp+6lO6/7Gs3zLt7M8Pp7ygDT9J8xciOC0ExeDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CYYPR11MB8406.namprd11.prod.outlook.com (2603:10b6:930:ba::13)
 by IA3PR11MB8895.namprd11.prod.outlook.com (2603:10b6:208:579::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 19:30:23 +0000
Received: from CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245]) by CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245%5]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 19:30:23 +0000
Date: Wed, 30 Dec 2026 11:30:21 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Matthew Auld <matthew.auld@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: Re: [PATCH] drm/xe: Log CPU faults on BOs outside CPU-visible VRAM
Message-ID: <azVbzR7t6Oq1lptq@gsse-cloud1.jf.intel.com>
References: <20261230121649.1432060-2-sanjay.kumar.yadav@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261230121649.1432060-2-sanjay.kumar.yadav@intel.com>
X-ClientProxiedBy: MW4PR03CA0087.namprd03.prod.outlook.com
 (2603:10b6:303:b6::32) To CYYPR11MB8406.namprd11.prod.outlook.com
 (2603:10b6:930:ba::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CYYPR11MB8406:EE_|IA3PR11MB8895:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b36718e-96ba-4ace-8f34-08df66ab594d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|1800799024|23010399003|5023799004|11063799006|56012099006|22082099003|18002099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261022113327099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8FA7RUG9wkK1r+yyyHJZdhkjKukJKVLGEqygbMMNAU1Qt9RQXmUrdGGhrHx71nzHbbTKbutVdcypZgGL3D//mAaVzadibZgZhTKhRQBQvjiAvCmfMpXD17aTplM03tPJyV6TxkpZZdG+U9bk+3O36an1hb0LjF5LkRi8vEg1mr7SPOqq3g8+WGiDnL9QMMUM+RjDURvOtyqXMtkfXdwsxo+fxacUtD7Sg58gRFjHg0Mjo6ZpE8qRiKukejcLM2on9o0UxZH6JGTdPH7FnbRMLRr+l5aMXp/HfwN5R9EBpomT12TsMwl1Inmvmss6yQ3HbKa6jR+wYzfmKZ94DoiJikIrCZmtB3dLzmplpXSJ80qiBD9XlnIz1Oz3JqGG5tRR/GnTTZOsdcS+OQvI+NFGXv/roz3g2uCKTzkncui4wCc+v8ZvZ1L5E9S6/xNL8UjRyNx6tGKKWOwN7uzkAkoSLHCBq2mDersH6razS6y44AQJJmewlJJDSsBb8zJS3ZMCk8iW4nPDP4pUsQf/ze6EaqI3+MnLh+ZWsJ99B7XS/0rK6MSWNXRQYVgaNFjwE8KCC7BzNBoQM506/qOglz1WfP8D1Dnziq16IS5hskjkW5mlKENZag1Od2lRggzHVtrMLaiX6TRNGug1Rl3e+szVYWgxtsffoK+tUXB1UsiAUs4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CYYPR11MB8406.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(1800799024)(23010399003)(5023799004)(11063799006)(56012099006)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?832gN97emdTlsZXoQ/Pse6sSnMai0okXgLbCX7/NqOL12jxdjpKwxhNpXz?=
 =?iso-8859-1?Q?BACD2Hk+ghhNFsJM/CDgnO5DL89UcbkF7aGMYJECanjx8Mb1l6FBUmUq0F?=
 =?iso-8859-1?Q?4kbr3pylbiRpe+qxe9/6g6FmY+LRnntC/yH8rUevgl92L7PCfopRQVRxSR?=
 =?iso-8859-1?Q?I1wq0IMxu6UpvDuFqgNgue7D6DBgEuKv+Y4SVmbqUz1uINyH/SJlXDpDbe?=
 =?iso-8859-1?Q?J3N5BXTSugQFJBW9tWJexEOyD/I4c3dUBsHmRBjl028T+INI3hRBpApHg2?=
 =?iso-8859-1?Q?3HhNbjgls4RKHXceRMWFUAsm5ya53a3XnKixVDv3EuBJE6QsKOKqYLdX7l?=
 =?iso-8859-1?Q?30ORuQg9YROaAi1SgFx5bOQyTJ64hnDW2UHDoVzit2zn9Ow6pOn456WEmZ?=
 =?iso-8859-1?Q?pwIVEHQJXKPRIIi5Bt+RwzR6pL0pxMLNvKWnq9PvDAKMYHs1PDKuzx7J18?=
 =?iso-8859-1?Q?ERpa+tBtgCbGPbOg1ElcGdghi3MWmHqzjYXo4H9xIV7J2K1nxYwOIv8vAa?=
 =?iso-8859-1?Q?42NUtj2xJmXphZ98UOykucFenB0qbazPMoxfl9xHbKBRGu5v9IMQ3ahQgD?=
 =?iso-8859-1?Q?cK/N7ZIqjyqCcTQp4as3dsY1UiM7AC1WZ8AKdWDVk2c/zKtglgUUnW1CYJ?=
 =?iso-8859-1?Q?yUz+uj8DzUxvv977wFnEAugL0MUH/muEPKhXOtiysaOC5vEOMoXRLFaduc?=
 =?iso-8859-1?Q?wriQHxs0MG5YfdMxo/3WGIlCTsrYzukKF6rQ/26v7ktHUP4IKyIAUCejBo?=
 =?iso-8859-1?Q?W0UqLwC8mVT+RLTJXThY7zZZp6Uc8MUF6Kv76YgnBsPLzHlIp3ebyeOuRX?=
 =?iso-8859-1?Q?RrxVrpZzfTrt/RKdSDoTM6RxgHBzmbhnJbsJqs/rMMao+AbSBGrVLros3x?=
 =?iso-8859-1?Q?PGIgDgJOgNSjmvwzvmtC8/Nk8/lSe7PsH7Fns1SA76l1MJO65GzjmWfMQG?=
 =?iso-8859-1?Q?yZDuJ3AUPSIwRSNG/rQThHoMMoP4MjzfK8imx0urZwV5CSV0+03XWnIDqW?=
 =?iso-8859-1?Q?J8WnpvqabsF8fMwARGcinzYxiw6aHLMXFC8L3bz2aMRYMEkKzgJpEANEnv?=
 =?iso-8859-1?Q?N9ZW1VhHgDqueWEHHyLgtF9UjEQmrFJU6rxhcRALC+0EusOgM5eMQOOMck?=
 =?iso-8859-1?Q?wZ6rKSkbpDddyPhBTJ7011RCgdRNOSbS7GHVSmdpvazW1IV8fC6aZYDrE8?=
 =?iso-8859-1?Q?ZfPus+oBWpc3P0lAhTXHO8g7qWAPJTKwTqhIqHWBcxYkMkIMGrHEuMhSZR?=
 =?iso-8859-1?Q?Kg2NMVy7M3jdkBP7nVbzsyIy5xflTjvz9s3YnoqxSzEE2sHcXNF+XZD1fJ?=
 =?iso-8859-1?Q?8M3m7a0P5tL2im3uBj2/wKRc1wL6ZLSHKaNO0xxQKdEiwcwGmn08blHDBG?=
 =?iso-8859-1?Q?OoefMCo+PkP/r7RDrrmYvT2c/IkoRmyRh0Bl1Tg3zEQLkV3YrvW5i42YzT?=
 =?iso-8859-1?Q?Pf4DqnzCMPdLX0i9YK9SvyIc/JE44D3MfZEJMC91Enyd38qTUfC+1ivpNt?=
 =?iso-8859-1?Q?NTcLZykAR4/H2Crfwj++r5Scdj31OIfYOrI6hhF0E0eQNhUCFCpSN8ZLMK?=
 =?iso-8859-1?Q?7B1nLJRUlQaWo0ffwngxxXkLEnkw4ijflv0TsGTruOr7s4AWUrsAYmf7HK?=
 =?iso-8859-1?Q?SrjAZphZD5ShQ+tAQZLY54kDeg9mCS3rRgThp7FqjZj3SEtI48Qsjn6aji?=
 =?iso-8859-1?Q?PnOQpTeQqUQlceeYOeNsUYCtpTmLMxz2bTq9vb19vqA56Q8vStsKF1vRY4?=
 =?iso-8859-1?Q?XEpXfEvesWY4o7mwOSa9kPR8bcDYGlUV0cYfAie31RkBzsmAShpqsG4n8S?=
 =?iso-8859-1?Q?jWf/wZqkBA=3D=3D?=
X-Exchange-RoutingPolicyChecked: lBwye7uhbXfgsFaDeJN2bP+p4d8jlC8pNVWhekYsgmLulxZNNDzj4SrB0NCl3wsfeBaQlq+1mp34pFGqzsGZBMthvnDadfV/HC+iPJPQE124iyK1jbkR4fwp/J/8BiyPuv5TtJonFFttz8dUw74+6nzQW2aTIGjJ8V9VA07v5Jyr+3lfc7aG/hRjTb5ffjMXoWBxS6NW9gRRpKQabIgSHBZ6x8Ozlf3e0pgy+3BExtf0r5UqI1Xr8kXLt/If3OyQq4YrDxm3eZaWLQ53AtEE902AVWSLBBeIsaZLlRkCnFFYkH15Di9cw6p5Mryb6SxXww9SGKrigvSKq1M8h9b0jA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b36718e-96ba-4ace-8f34-08df66ab594d
X-MS-Exchange-CrossTenant-AuthSource: CYYPR11MB8406.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:30:23.5977 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rtTusaG8NPDurpEY65NZQ0wnjaA1MAuU2wdmiCnq2xqwir5RodU1NQsosYtT/w+3GcZTmJodDUnVU7Sv9Xhb8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8895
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

On Wed, Dec 30, 2026 at 05:46:45PM +0530, Sanjay Yadav wrote:
> On small-BAR systems only part of VRAM is reachable by the CPU. A BO
> created without DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM can be placed
> outside that part. mmap() of such a BO still succeeds, but the first
> CPU access fails: xe_ttm_io_mem_reserve() returns -EINVAL and
> ttm_bo_vm_fault_reserved() turns that into VM_FAULT_SIGBUS. Nothing is
> logged on this path, so user space only sees "Bus error" and dmesg
> gives no hint about the cause.
> 
> Print a rate-limited notice with the process, BO size and flags, and a
> hint to use the flag. Add drm_notice_ratelimited() for this, so the
> message shows up in dmesg by default without being a warning.
> 
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_bo.c | 9 +++++++++
>  include/drm/drm_print.h    | 3 +++
>  2 files changed, 12 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 6bcae7a3f400..a7d3d66a7bc1 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -2227,6 +2227,15 @@ static vm_fault_t __xe_bo_cpu_fault(struct vm_fault *vmf, struct xe_device *xe,
>  
>  	ret = ttm_bo_vm_fault_reserved(vmf, vmf->vma->vm_page_prot,
>  				       TTM_BO_VM_NUM_PREFAULT);
> +
> +	if (ret == VM_FAULT_SIGBUS &&
> +	    mem_type_is_vram(bo->ttm.resource->mem_type) &&
> +	    !xe_ttm_resource_visible(xe, bo->ttm.resource))
> +		drm_notice_ratelimited(&xe->drm,
> +				       "%s[%d]: CPU access to BO (size=%zu, flags=0x%x) not fully in CPU-visible VRAM, create it with DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM\n",

Way to many characters on line (80 preferred, 100 max). You can use
multiple "" to break this up but tbh this probably even to verbose for
dmesg and will wrap. I think you can drop 'create it with
DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM' as anyone who knows anything
about Xe knows what that flag means.

Matt

> +				       current->comm, task_pid_nr(current),
> +				       xe_bo_size(bo), bo->flags);
> +
>  	/*
>  	 * When TTM is actually called to insert PTEs, ensure no blocking conditions
>  	 * remain, in which case TTM may drop locks and return VM_FAULT_RETRY.
> diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
> index 0805903c093b..970c59a4534e 100644
> --- a/include/drm/drm_print.h
> +++ b/include/drm/drm_print.h
> @@ -647,6 +647,9 @@ static inline struct device *__drm_to_dev(const struct drm_device *drm)
>  #define drm_warn_ratelimited(drm, fmt, ...)				\
>  	__drm_printk((drm), warn, _ratelimited, fmt, ##__VA_ARGS__)
>  
> +#define drm_notice_ratelimited(drm, fmt, ...)				\
> +	__drm_printk((drm), notice, _ratelimited, fmt, ##__VA_ARGS__)
> +
>  
>  #define drm_dbg_core(drm, fmt, ...)					\
>  	drm_dev_dbg(__drm_to_dev(drm), DRM_UT_CORE, fmt, ##__VA_ARGS__)
> -- 
> 2.56.1
> 
