Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A8A606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 20:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kTfPFM+A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 015A710E9F8;
	Fri, 11 Dec 2026 20:39:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8ECBA10E9FC
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 20:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797021586; x=1828557586;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=YJ8MkeXyeapP1IqpPSB9PSqWpD70fd2WP1cv43wegVo=;
 b=kTfPFM+A3Oyu8JaWMqVdkWovXduWbyOolova0uk2BDVxYovSfJODgR/M
 ylfXmaT+3AYUjYv+fj5wYKVTPXhvHdUtbrADHa0damKWWMJy7Cc3NhVQu
 RmcGiKhIRt+BzINX/lME5RdjnKDfe5uRxpI/XQTYor2Gmy7HrPZyW7Esh
 91EKWqk0z1ikB5CT6Nw7rJK6/74BzYZ/hEJehhaw+3pCKtoiuKW+YdXj2
 LnQFxDyR5FpVe4MrpndKWjg9kYqBealijzb5bmUYMzee/P+boWupFb3Lt
 19Xo5vXo0u0ED4nVyoNVL1DcpF6qmqF+w+Kr0Ct1k5m1ozkY77iC4Z4dW Q==;
X-CSE-ConnectionGUID: culeE7FrQJueHh2E7cZjjQ==
X-CSE-MsgGUID: 1oXtYOzrTVGnGT4IhWbVyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5999901"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5999901"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:39:45 -0800
X-CSE-ConnectionGUID: 64enAj5hSaafxvhlXH+nuQ==
X-CSE-MsgGUID: pcpWsTmtS12BEw6IpTtRsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15858321"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:39:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:39:44 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:39:44 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.63) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:39:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tEeEQ0M1aQOPKXEdGIcYYZTNkNDjNStp+GBrzuM6A2E0v0TINXY5ylL2CsUydg1ee8lwNxUp6xTbZv+GAoTaiRNrFzORhGoT/qu7fvksDy9wKrSE+83tR/xwDu7Jy5HOVYDrgM1hWNTBQuUmYgaQQGPueyHMj9gC7wQG9rAO64rw1Y7ORRJ2RxkR2s9RXn04dvDexu9j9ysia8OGe8WS/RPZFy/b12enMgfJ8V7FCORrsx78KyWcopYepo1Lh5B8z7cvLfSegcoeMRpbiCyQVd1X2tB/e/ukMWDHA9VM4Fe/TjjKnvri8CuOnHYB0EEAasZHUS9NGn2VOZ5EXhAUGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YJ8MkeXyeapP1IqpPSB9PSqWpD70fd2WP1cv43wegVo=;
 b=xplWKCY4jTxrsg/UoBFekgD6sKKgUudMIu3SE3faf6gVYKXhqNqXUZ29Xl/lF7Et0pTshvAagft2CPwlc2ILBlPyORkKKNZdoTxJp2TXS7UMSR/dTOZMHDUpbMHrn203gI9QmAXO97XnV8H610XooRLyyfdkB4DIV326OMXhOTpewOaw2njnZcUZ8v2HwDi0xE8ILqhkMnYAtHYlu/PvRCA4WDADgGY4UtyhWL6i3RS69OQqSmS5jW5HMDqAKHHWQhZyVq4R9PbWnCm5qGFQuFgvbuKflKaX/IeS11bTkYVThqUIPcUANBUQaDlcEHdyP9KC7l4QYnnbXVzVPIDV1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS7PR11MB7834.namprd11.prod.outlook.com (2603:10b6:8:ed::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:39:39 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:39:39 +0000
Date: Fri, 11 Dec 2026 12:39:37 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Brian Nguyen <brian3.nguyen@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 4/6] drm/xe: Add per-VM TLB invalidation mask
Message-ID: <axxfiYlJbvysODeK@gsse-cloud1.jf.intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-12-brian3.nguyen@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211001041.2772922-12-brian3.nguyen@intel.com>
X-ClientProxiedBy: MW4P220CA0014.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::19) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS7PR11MB7834:EE_
X-MS-Office365-Filtering-Correlation-Id: 41e7187c-58fb-4018-04c2-08df57c6e0be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: inELpXyo5PyoMpPmXp3n3BpC6o9Pokelzu6oi57P+7dQNcvPfujhTglVJCluftN+UCE0rB0PWyAWqyH7jrjRgKsqXjzuV84BVKXWCqD9qSX5Buo1joVXIVxSWm7fx9mvghzHVHL71ZgrqiRGpNJJSRoiCnFBDEdGpc8qpb3u90q65+9OwtZLcY0G5UVzPckvWe6+R7vVLBTrypplvB2urAqgD4zruh9Vu7HK/w7qtHEy7F80j+HF6t9uZEowDE42wLKGgZiepdATyfdAavMclgSiN6j8/Gsv4DP+68soMFiVSxde8SJyiYZsI7ey5MVZG9LyPJzqLkSVSf/WrIiGp1xwQUE+qs+zzfn3yaFsHTm1ZIZv+t07YZSWT4LwhtS1LMc1HaSyuFte0Cyz+ZirQTVgQ2A36DlryAgSPeLZxCFZmH4Ga98cWZhYkDjOEBNBYLy2PkjFI9HwtEsyCq2DEqdpv4IIFChtdasQCcpzMJk8GDrIrjQpmtn1V3m73g5a1iG2P0VoW03C+1YgeRZ9nBDCHnO7J6wkGDIDO1rEWW6CI6e1YEpuKQM4Byi7x6ZXRXqE5JbQY7Y9YKoX2xnlNeAR6uS9QN3DWfUrimhkbLmTOmt21epHDM/lHC/YE+dQJy+Xh0JrQigxcfwjiMevkwp0FZBk28fx5wLvURH8cBs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rfDf8Zeij1B+CnozZzWE+Rp5yAfAdJ0uWk4SZkEYL7MtTNpCAVVnzQZxGD2e?=
 =?us-ascii?Q?teFHrZ7BkQyeqnm59BYTUmSBReM9v0qoj5pM/JLl/aSVwrgNAwISq8UfgugH?=
 =?us-ascii?Q?1sA5KfXk0imFW/xlKftZxrTst+H7nNOiagK6YwQUcm4QnMYs5xmX96f8Qyd/?=
 =?us-ascii?Q?26zDtqyIhtuD904LuScK4B9lfe0Qkx7VNoXDLIwfzClqeRe635eUN6zbB6Ex?=
 =?us-ascii?Q?FwjAJ8QNEfepgMa3pDnOFFGSMMMTWw1BLMB4cLJL3YbhjjKxu/DBl34xP+zW?=
 =?us-ascii?Q?6H5NStBjpxz0hQO+wSo8Fc87FFbmKrirY8RQ3BpCdMd5U5+aHUSi+bsn2fs1?=
 =?us-ascii?Q?jbhWHTLSI3WzQweGVOulIDbJc2S5nIAOBpUoFfjAyULzUh9xigGu7p+a6We0?=
 =?us-ascii?Q?rkkeNO8ffUZOEX8BN1kHpHlixCDXnOnoFGtlzfN9kxNoQA9PeyR3f56L0cVk?=
 =?us-ascii?Q?xDmYTotEEP0QXHMs/EYlGNByjtH0JyIJ267ne1oEZXFvNqiLopnWmoNYR0+I?=
 =?us-ascii?Q?HO5OXs55ag2d+JEIvypgSnbEflTg7UUA7/Nl/6WpwCdUzwflQqov7vJYC+Kt?=
 =?us-ascii?Q?AZxxquNYXrN+UsZsojfOq5T8Nx2uZR2QGwaxGI7RAeACwVWDAhqp42rWm7Ea?=
 =?us-ascii?Q?fgrK1xMpYc6CUX7vmiRxMr1CzQ2VxOGTBCyWQbQIbSsCFBR8vnnw++E4y+SB?=
 =?us-ascii?Q?IcLBWoYv/lZ5Rvd/F4r5pYieMY+x1ebmGnhvd0Ctm/wVT8Xu+0kyDF8A1OLf?=
 =?us-ascii?Q?I1O/EJ2d0/089O+JyatKnkXn+GwIookRM50yimb4ebBZ1ETpt/JiE9OYIi4h?=
 =?us-ascii?Q?nwKjoNNvDLSHW7kUp3ungq3nb0qREEqdr/P3S1NzOkI7N+9hTFiPlqA/gtM8?=
 =?us-ascii?Q?23+ZWWNx3ldkOwImlOlQNpgwyV48rQLsGvDdVpQnedVEQSh7smawyboFXQUC?=
 =?us-ascii?Q?GCuLBX3FRF6K+qtbiizKwZcHqPnZmqVWPhAWhpUCDM+2cuO77JvZeoNLXFXB?=
 =?us-ascii?Q?P6ibv33XspY7kKQhjfQKIKCUXDxTDuytKmzCdP32BkaFy2WcD1mL7qZNke09?=
 =?us-ascii?Q?+xKwJTNmR0L/DI5SmW63YoT7w4EVpjg9bCH9jr9HD1vZJvb36//fPhrRxfSr?=
 =?us-ascii?Q?b6k5rsSufThRWzXXuNZkKlclMLAJlGRDKoayoW1yuSlFN3M89FL4utZMcX3y?=
 =?us-ascii?Q?WsOn/6fqWDi/W5G+Pj+X9i/3kyIE3upCW1SS8umd2SnfcuAxElGzpZEtJVa7?=
 =?us-ascii?Q?b/sI+u6pUnxe2A8QIXAUVH+ZvZj/WCpBWpJsXMTYFRdjHiuUdtOnKaU7LePz?=
 =?us-ascii?Q?WydTfDIS6XJKcyZH8g5oIUVs0Dz8NvwkDzUiLHwZT11Bffitr8NIleUBJI64?=
 =?us-ascii?Q?1F8w+Ks6fQnqECovLULYRF0LVy+ymMhyXhJZ24asO6nybVEM/EVYHzXGb91x?=
 =?us-ascii?Q?Z4yuJgYiSpsBT8B3xS8FgPx5GmWxVZvtB62qG0AdO9ZrWT6q9XaHzIJg3NId?=
 =?us-ascii?Q?qLQnWsYtSLtKWdNfLG5D0WtPZosu6tDBZYj7eRfCdKD/Mjjbs/JSQ+LyQFIM?=
 =?us-ascii?Q?AcK2fHY5SvM9qUNb/i7d+CaF0EyMGP4E29JM0PszdfcqA/OEnwpJUd72e5sQ?=
 =?us-ascii?Q?dgcFL6CfF6QLVBUeMZeyNubLvr4BraYcHQNjqVwe20DFh1hXsJ2vZNCyu3u3?=
 =?us-ascii?Q?5Lkr7oCGI1cq+qCalCrDrg+M8wViufFHdmcAs2zS9c9RDnYuXUs1FrPMJGu1?=
 =?us-ascii?Q?5T4kbAdEmw=3D=3D?=
X-Exchange-RoutingPolicyChecked: GcgLRwm2nS+Xr6XaRpMhxoT0zv31LrnktYRw9HW/TGxQ+QE5/5cRZkqOx96BhcqIYPFXt0Ji5H7uteMUNw0QbGKWic4rAy7Kg2Due5h4oCYksG0zlfM2my1pbusJ5PqNXWLCl79jNqkITIfe+rj60xPIEaL2yRzmX2VkRH3pb/K3pE6bTLcclOM+w5zuqSWQWxYwWi6Pq4v8blirrgXMkFuwm9dSSewMDoLthtCPDI70vvitOVNM7yZAEGTqBc7XS1i1/p6i6Ih06uhbky0S6E+QTUzz13vfsETkI40UkZ62MepblwNbE+5k3foCW/wQLPQRFUvMWp0nHfA2JwxYKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 41e7187c-58fb-4018-04c2-08df57c6e0be
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:39:39.6892 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C8GaXRLBolhuspCrYLxbDVOMjPVdTzRsVIRDu1s0FOvrXez1MuaSTCuPuVfu3HepHnENdzAA1NEgLuilt5mf9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7834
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

On Thu, Dec 10, 2026 at 04:10:46PM -0800, Brian Nguyen wrote:
> Give each VM a mask of the TLB invalidation ids that cache its page
> tables, and use it in place of walking the GTs when invalidating the
> VM. This removes the assumption that a VM's invalidations always map to
> the GTs' TLB invalidations.
> 
> VM bind queues now allocate their dependency schedulers from the VM's
> mask, and range invalidations skip any TLB invalidation not in it.
> 
> Every VM is assigned the mask of all the GTs' TLB invalidations, so the
> set of invalidations sent is unchanged.
> 
> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_exec_queue.c      |  5 ++-
>  drivers/gpu/drm/xe/xe_svm.c             |  2 +-
>  drivers/gpu/drm/xe/xe_tlb_inval.c       | 50 +++++++++++++------------
>  drivers/gpu/drm/xe/xe_tlb_inval.h       |  1 +
>  drivers/gpu/drm/xe/xe_tlb_inval_types.h |  6 +--
>  drivers/gpu/drm/xe/xe_vm.c              |  9 +++--
>  drivers/gpu/drm/xe/xe_vm.h              |  5 +++
>  drivers/gpu/drm/xe/xe_vm_madvise.c      |  2 +-
>  drivers/gpu/drm/xe/xe_vm_types.h        |  5 +++
>  9 files changed, 52 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> index a3906d4ba8e2..76db9e9655ab 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -236,7 +236,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
>  	else
>  		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
>  
> -	if (q->flags & (EXEC_QUEUE_FLAG_MIGRATE | EXEC_QUEUE_FLAG_VM)) {
> +	if (q->flags & EXEC_QUEUE_FLAG_MIGRATE) {
>  		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
>  		if (err) {
>  			__xe_exec_queue_free(q);
> @@ -644,6 +644,9 @@ struct xe_exec_queue *xe_exec_queue_create_bind(struct xe_device *xe,
>  		int err = drm_syncobj_create(&q->ufence_syncobj,
>  					     DRM_SYNCOBJ_CREATE_SIGNALED,
>  					     NULL);
> +		/* VM bind queues take their VM's TLB invalidations */
> +		if (!err && (flags & EXEC_QUEUE_FLAG_VM))
> +			err = alloc_dep_schedulers(xe, q, user_vm->tlb_inval_mask);
>  		if (err) {
>  			xe_exec_queue_put(q);
>  			return ERR_PTR(err);
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57..d4a5dacece69 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -289,7 +289,7 @@ static void xe_svm_invalidate(struct drm_gpusvm *gpusvm,
>  	xe_device_wmb(xe);
>  
>  	err = xe_tlb_inval_range_tilemask_submit(xe, vm->usm.asid, adj_start, adj_end,
> -						 tile_mask, &batch);
> +						 tile_mask, vm->tlb_inval_mask, &batch);
>  	if (!WARN_ON_ONCE(err))
>  		xe_tlb_inval_batch_wait(&batch);
>  
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
> index 6b6a368fd4c4..b938e77b4ad9 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
> @@ -622,6 +622,20 @@ void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch)
>  	batch->num_fences = 0;
>  }
>  
> +/* Corresponding tiles to what tlb_inval caches */
> +static u8 tlb_inval_tile_mask(struct xe_device *xe, struct xe_tlb_inval *tlb_inval)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	for_each_tile(tile, xe, id)
> +		if ((tile->primary_gt && tlb_inval == &tile->primary_gt->tlb_inval) ||
> +		    (tile->media_gt && tlb_inval == &tile->media_gt->tlb_inval))
> +			return BIT(id);
> +
> +	return GENMASK(xe->info.tile_count - 1, 0);
> +}
> +
>  /**
>   * xe_tlb_inval_range_tilemask_submit() - Submit TLB invalidations for an
>   * address range on a tile mask
> @@ -629,10 +643,12 @@ void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch)
>   * @asid: Address space ID
>   * @start: start address
>   * @end: end address
> - * @tile_mask: mask for which gt's issue tlb invalidation
> + * @tile_mask: Tiles whose page tables changed
> + * @tlb_inval_mask: Mask of the TLB invalidations caching the page tables
>   * @batch: Batch of tlb invalidate fences
>   *
> - * Issue a range based TLB invalidation for gt's in tilemask
> + * Issue a range based TLB invalidation for each of @tlb_inval_mask
> + * caching a tile of @tile_mask.
>   * If the function returns an error, there is no need to call
>   * xe_tlb_inval_batch_wait() on @batch.
>   *
> @@ -640,40 +656,28 @@ void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch)
>   */
>  int xe_tlb_inval_range_tilemask_submit(struct xe_device *xe, u32 asid,
>  				       u64 start, u64 end, u8 tile_mask,
> +				       u32 tlb_inval_mask,
>  				       struct xe_tlb_inval_batch *batch)
>  {
>  	struct xe_tlb_inval_fence *fence = &batch->fence[0];
> -	struct xe_tile *tile;
>  	u32 fence_id = 0;
> -	u8 id;
> +	unsigned int i;
>  	int err = 0;
>  
>  	batch->num_fences = 0;
>  	if (!tile_mask)
>  		return 0;
>  
> -	for_each_tile(tile, xe, id) {
> -		if (!(tile_mask & BIT(id)))
> +	for (i = 0; i < XE_MAX_TLB_INVAL; i++) {
> +		struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
> +
> +		if (!(tlb_inval_mask & BIT(i)) ||
> +		    !(tlb_inval_tile_mask(xe, tlb_inval) & tile_mask))
>  			continue;
>  
> -		xe_tlb_inval_fence_init(&tile->primary_gt->tlb_inval,
> -					&fence[fence_id], true);
> +		xe_tlb_inval_fence_init(tlb_inval, &fence[fence_id], true);
>  
> -		err = xe_tlb_inval_range(&tile->primary_gt->tlb_inval,
> -					 &fence[fence_id], start, end,
> -					 asid, NULL);
> -		if (err)
> -			goto wait;
> -		++fence_id;
> -
> -		if (!tile->media_gt)
> -			continue;
> -
> -		xe_tlb_inval_fence_init(&tile->media_gt->tlb_inval,
> -					&fence[fence_id], true);
> -
> -		err = xe_tlb_inval_range(&tile->media_gt->tlb_inval,
> -					 &fence[fence_id], start, end,
> +		err = xe_tlb_inval_range(tlb_inval, &fence[fence_id], start, end,
>  					 asid, NULL);
>  		if (err)
>  			goto wait;
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
> index d8f2bf85bf83..f7e37bf882c4 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.h
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
> @@ -53,6 +53,7 @@ bool xe_tlb_inval_idle(struct xe_tlb_inval *tlb_inval);
>  
>  int xe_tlb_inval_range_tilemask_submit(struct xe_device *xe, u32 asid,
>  				       u64 start, u64 end, u8 tile_mask,
> +				       u32 tlb_inval_mask,
>  				       struct xe_tlb_inval_batch *batch);
>  
>  void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch);
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> index eec95f1a8f29..61abcdbeda06 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> @@ -174,11 +174,11 @@ struct xe_tlb_inval_fence {
>  /**
>   * struct xe_tlb_inval_batch - Batch of TLB invalidation fences
>   *
> - * Holds one fence per GT covered by a TLB invalidation request.
> + * Holds one fence per selected client covered by a TLB invalidation request.
>   */
>  struct xe_tlb_inval_batch {
> -	/** @fence: per-GT TLB invalidation fences */
> -	struct xe_tlb_inval_fence fence[XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE];
> +	/** @fence: per selected client TLB invalidation fences */
> +	struct xe_tlb_inval_fence fence[XE_MAX_TLB_INVAL];
>  	/** @num_fences: number of valid entries in @fence */
>  	unsigned int num_fences;
>  };
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca556..7477b2e8fdcc 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1757,6 +1757,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>  
>  	vm->size = 1ull << xe->info.va_bits;
>  	vm->flags = flags;
> +	vm->tlb_inval_mask = xe_tlb_inval_gt_mask(xe);
>  
>  	if (xef)
>  		vm->xef = xe_file_get(xef);
> @@ -1971,7 +1972,7 @@ static void xe_vm_close(struct xe_vm *vm)
>  
>  	if (!((vm->flags & XE_VM_FLAG_MIGRATION))) {
>  		struct xe_tile *tile;
> -		struct xe_gt *gt;
> +		unsigned int i;
>  		u8 id;
>  
>  		/* Wait for pending binds */
> @@ -1984,8 +1985,8 @@ static void xe_vm_close(struct xe_vm *vm)
>  				if (vm->pt_root[id])
>  					xe_pt_clear(xe, vm->pt_root[id]);
>  
> -			for_each_gt(gt, xe, id)
> -				xe_tlb_inval_vm(&gt->tlb_inval, vm);
> +			for_each_vm_tlb_inval(vm, i)
> +				xe_tlb_inval_vm(xe->tlb_inval.list[i], vm);
>  		}
>  	}
>  
> @@ -4638,7 +4639,7 @@ int xe_vm_invalidate_vma_submit(struct xe_vma *vma, struct xe_tlb_inval_batch *b
>  
>  	ret = xe_tlb_inval_range_tilemask_submit(xe, xe_vma_vm(vma)->usm.asid,
>  						 xe_vma_start(vma), xe_vma_end(vma),
> -						 tile_mask, batch);
> +						 tile_mask, vm->tlb_inval_mask, batch);
>  
>  	/* WRITE_ONCE pairs with READ_ONCE in xe_vm_has_valid_gpu_mapping() */
>  	WRITE_ONCE(vma->tile_invalidated, vma->tile_mask);
> diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> index ed590bad892c..06552efafba1 100644
> --- a/drivers/gpu/drm/xe/xe_vm.h
> +++ b/drivers/gpu/drm/xe/xe_vm.h
> @@ -21,6 +21,11 @@
>   */
>  #define MAX_FAULTS_SAVED_PER_VM	50
>  
> +/* Iterate over the ids of the TLB invalidations of @vm__ */
> +#define for_each_vm_tlb_inval(vm__, id__) \
> +	for ((id__) = 0; (id__) < XE_MAX_TLB_INVAL; (id__)++) \
> +		for_each_if((vm__)->tlb_inval_mask & BIT(id__))
> +
>  struct drm_device;
>  struct drm_printer;
>  struct drm_file;
> diff --git a/drivers/gpu/drm/xe/xe_vm_madvise.c b/drivers/gpu/drm/xe/xe_vm_madvise.c
> index 4bb544ee168b..1b4ff210359e 100644
> --- a/drivers/gpu/drm/xe/xe_vm_madvise.c
> +++ b/drivers/gpu/drm/xe/xe_vm_madvise.c
> @@ -327,7 +327,7 @@ static int xe_vm_invalidate_madvise_range(struct xe_vm *vm, u64 start, u64 end)
>  	xe_device_wmb(vm->xe);
>  
>  	err = xe_tlb_inval_range_tilemask_submit(vm->xe, vm->usm.asid, start, end,
> -						 tile_mask, &batch);
> +						 tile_mask, vm->tlb_inval_mask, &batch);
>  	if (!err)
>  		xe_tlb_inval_batch_wait(&batch);
>  
> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
> index 9e11c1142c3c..d225215b8d7a 100644
> --- a/drivers/gpu/drm/xe/xe_vm_types.h
> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
> @@ -437,6 +437,11 @@ struct xe_vm {
>  	u64 tlb_flush_seqno;
>  	/** @batch_invalidate_tlb: Always invalidate TLB before batch start */
>  	bool batch_invalidate_tlb;
> +	/**
> +	 * @tlb_inval_mask: Mask of the TLB invalidations caching the page
> +	 * tables, fixed at creation
> +	 */
> +	u32 tlb_inval_mask;
>  	/** @xef: Xe file handle for tracking this VM's drm client */
>  	struct xe_file *xef;
>  };
> -- 
> 2.43.0
> 
