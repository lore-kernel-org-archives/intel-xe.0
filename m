Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F937606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 20:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PcGxnwN0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5D6210E9FC;
	Fri, 11 Dec 2026 20:15:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1900C10E9FC
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 20:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797020107; x=1828556107;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=S1nltqznSe3xEpCXL0RPISdv+JqLAFd142Ojw/vetKU=;
 b=PcGxnwN0UhYYl7/FoDY9nCp4g3ee2C8MMv9GBfswcse6FG7p1VXCAN08
 whCZmuLfwhr5ZiKHkSuIZjLMLhpTy6JohejwbUPW6hq0zMwMgVUGg8cFS
 srCGNXy0jC5BukgOVpqdN6LiljWoQgUyHvNj/ddYrs2CFaUE7zk4c/nV4
 mRz8j1jwosadMBu1nJ0Q3ka9qbv6dr+73dLnjPVZRo3VGxpTnRejawF/Y
 UrPUoBUiyHZzuEG7E/1srX/yKEGzPiIF1D7o3ZnrPtj/UKlPqSxtXhjE8
 /Cugi6KMDQWD1wXeJqOpD9GJBPYxMyCQ9YXr/4W5WNswktJIJkEjAU7B0 w==;
X-CSE-ConnectionGUID: w4VfNu2xRNy5b/kPRB/Hzw==
X-CSE-MsgGUID: jBIvdvevT2KaTB8/Ki7b3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6046567"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6046567"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:15:07 -0800
X-CSE-ConnectionGUID: 6PKcjitITUa1J2OYvpZSIQ==
X-CSE-MsgGUID: Tn4e5tgJRQu+60bqiCZ+bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7465361"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:15:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:15:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:15:06 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.21) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:15:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MtJEOeU3lY2Dcr91MR/EgFtECJ3rN5iQNovdvqcw26gzXt3tq8/u2+Okdt6aU3lKvfIr4ayTXHZYsHvCglt/F2AOmt5kJjL27QJb7an5rs4UQZvPPUN1/t/tMTFSon28PUzIkhotHMeO9lnqTS/qLgT6TxhQpTKDxMPpXbrHi6gFgMpPAyHPU9A524P1HpPGy5Brj5He1dQ+oz0wQLN87Dv+qLIoPBfAijetgXZWofoqDocSqPkX7/U4UR7HQYOCnMMakg5qrUTexE5v7+xxJT2ncPeoqbKpuz9d6NlnSJmpCkGucl3Y2aGahnzNy+33wpU/foaU9B92HQgT46+FwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S1nltqznSe3xEpCXL0RPISdv+JqLAFd142Ojw/vetKU=;
 b=nPd7zNdaoR09SOXfE+Q5iE658PXqIfI3ZGmT0GCqgvcmn44sIxfWvo/K/z5LcIyhzIosTELdVEEqJrG9qkTDptOlSE9h7chKFFrl1No8Zv7GLzpRIrRTkoCg+Lrj7kXRfegsV2buBziuCm14Qtq9QCYFcMa1Pvhot6fWkiTInQ2c3ORlY23y/UXLw/FcUj1dFOANi1m57trvCpitzd5UVDvebP44ecIpyb1ewEKwgnv6UhIena+eVfKVBOb+4qb2vrQtV9Fv+u10+PylqCT0W+xNpIuKtvTdqO+Yp6ncq0ASunD2X4Zh8Uz4ua90x1vX8WZMhh0bcFYrJx7ICrWbnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LV0PR11MB975765.namprd11.prod.outlook.com (2603:10b6:408:601::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:15:03 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:15:02 +0000
Date: Fri, 11 Dec 2026 12:15:00 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Brian Nguyen <brian3.nguyen@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 1/6] drm/xe: Allow TLB invalidation clients with a
 non-GT backend
Message-ID: <axxZxGYChsjAAheT@gsse-cloud1.jf.intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-9-brian3.nguyen@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211001041.2772922-9-brian3.nguyen@intel.com>
X-ClientProxiedBy: MW4PR03CA0058.namprd03.prod.outlook.com
 (2603:10b6:303:8e::33) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LV0PR11MB975765:EE_
X-MS-Office365-Filtering-Correlation-Id: d6a9f5a4-32cc-43f4-3c49-08df57c37051
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261026140227099003|6133799003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: jpOYHOsDBHBon/K/7b40s43lcSZsORubVvasG+sHRjoUqBSrXHaImV9fleNjqkfThzN4XNrjWPYWwbeTv1HG6yimoB/nhKdHC8KhpWQ9Bb6QAGEcbGZsRimzItByQbicuFukG7l8eyVU/fuf6ClWQitaq3WNcHPs4PmcI96UvtuG5IU9u3ReJmEqRFOPgZfCNNPPAD8KWE3/+FP9l3xKTt0DUKPcgiaatnzdvH4JwS1lfP/1CqaMD41gjoxpksvUHeZO0fNuzgDTO/JCFJglThVoozuWtcohw6rNsuAZ4domC9uj1rKyEr8UX3wN0em3X1UhwVnEKGbm1ilGFO0H/8CtR6xs1lb0xhSpi4cpjNxbOu+sK3ohnTieZDMFKkFYThGrdzi1aWqYqn2BfpdeHbO8IiflbDhe3J0MUD5oNu58Zu2akL1iM2vHwZLAMGtHCk88Cugo/2f1lhPj5pMWqa4oXfgZvLfG9LNfrkTK813c7/rDxZcpjmg/DqHAoYor2lRdyEE8J5Hj8V/GXmbsgWiRbi7KpVjLbwquWvS/Ic9n5j4i/fJpCbMLYZnFUN2qY4XA87SL1cHq9Bp+LgOsxgVVUJJyebBeP4rw8AKzG+r0KwV0AQO2O7YN1mckXSRVv+rN6gAjBfFoMARLmRMIF0i0GqKP87p0kXN39JLeClw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(6133799003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?80kTINFHEzWMs8XfSlhK5V2nUPrYk7sM3no7W+nE6OcufkcthnMhFzyTPgzu?=
 =?us-ascii?Q?CVeTjhrSFsiaeCJJ3fynndKR/mVcFZRp55+HTA702UpZwMrYX2IOpQL2Oniy?=
 =?us-ascii?Q?u4yxXpzcF9Q1nIUKjCkYA+HXlxahd3iolpbFv/Kwxliy7IVrim3A0ISLdT96?=
 =?us-ascii?Q?J7xFNFle23MTTGPd2RB/EXafuiIbASWj2Fyjl8B0ObXklq7xFUCYjsOf+ajT?=
 =?us-ascii?Q?3/Q8I2dm0O2AlP0ZbleCvIdU7iKxYKH5GP72mRONDfse6o6S/OO3vSWMSR2t?=
 =?us-ascii?Q?/aMMZeaLVeGgz9HFGk+aA/TDSCo+qQWvqcjU6vG9ok9b4u9JLvBKhb/FIpZ2?=
 =?us-ascii?Q?TftjyCmtNJ26l7vGys/GQCV+ZqoD90eftpLU3fArs1ZbKYtnXHgaennH3DRr?=
 =?us-ascii?Q?fBkYDkN06ppT4bz/Zk3m7nQwnRZcpBoB9QBn2CHg0UOCZsC8ZislEnIt1aEz?=
 =?us-ascii?Q?OUVevtjSsupjCSOJQg2aTeaOymrKFKsssYFMTS4Wqt4IZ7F9BoLev5iI/pGJ?=
 =?us-ascii?Q?l+Ybprcd6OpeB0vfNmU2SZg/nBwu6JFACv1iVAQInKcsO/DrBnuGT8tfcnIS?=
 =?us-ascii?Q?5me5ifTjYMtib3rGW+NDwvcmPain/a+EZ1EziIAVd1qqtKdwEYpayXkRjUPp?=
 =?us-ascii?Q?mxapkAX47Y8LpYpYvNUvSlPaXhM8d4ebkBZH7mm/9ClTvgBwiUPuUPEiCgIk?=
 =?us-ascii?Q?HZ8pQ4k0IhF8uTQOVud7z21yxaB+ydn9o1cdKbWDmGtjX5fVgsaC4dnkbe4U?=
 =?us-ascii?Q?5loZXy1808u1lhjdHrSPVbeQ4rjZoiAZoxmXfyXJZ6QbU7eyZnD7BU5v2clz?=
 =?us-ascii?Q?9Lfn6QJ96dlWtIv4Sc98zDLmoFih7tnKHK2RGVzIMmpF9deE5uqMECPgIrQA?=
 =?us-ascii?Q?PYzBW7sy8DcaaQBgb3WXKkKFQo7pbmafrHFp4e4kmasCxbpTKvbvjXvsMLWF?=
 =?us-ascii?Q?uO7PkUeERAFxesEVVPVdWagcKmJmvmXkNoAigUnZtEDIGgj7ggccmMcoE6rZ?=
 =?us-ascii?Q?1cnqhVVY8jyw30rEWcaCm5AO5wbeRoLuCW8STeINDuYfJC6y1u2K4ujyvMhG?=
 =?us-ascii?Q?p4I3dvcyDWIFFMhLM+jGKbu9rv9CIf9LOLcYdSi/LHfYjnQ2eIYtygfEdc4u?=
 =?us-ascii?Q?VpOB7MNvflFgurbEx+BLz1gdALk+/p4I3dNngG1+wZlRBQUQO7SkaGVSXvj6?=
 =?us-ascii?Q?6YMBX3uCyTK206QOYhrpWgT/ARPVcPeebwXaXlRn+/2uqTom402LXSOYNPNV?=
 =?us-ascii?Q?wDkxYQu0flfvH4vv6b9aLspf9kQv1+Bf8Ooy/IXJB929VGjzS5CfWmDUC+o7?=
 =?us-ascii?Q?qx3ghkHsoN3/9s/bMe9s2e69ti5pA3uPmlPmk2F4ONJvc+jie7OkLywSrgYN?=
 =?us-ascii?Q?Di/8VQT5E4KoI5x8rCmPsSd4jYNShxp4NJ2nsZmzJ76uEko3SCEHcmpyJSqo?=
 =?us-ascii?Q?kbQ62awyGIf5QBSFuVSNFjrL+OpeptQzugEOu2BslpQHzCNbQFMW8Pe3y7TD?=
 =?us-ascii?Q?DcIMW2T+zTZwce3820Or1udm1ANBQIEMhrCNlCNuomqvH50N4miLk8RDAgVh?=
 =?us-ascii?Q?vwABmMOH6TlH8+kfaMjonG93FLZkxptAHmQ4HfUP6sUkmYE3fafBNiM7Z6Iq?=
 =?us-ascii?Q?FJXIRCoJVKDtUATFqr/EFl+iGmqC5ErTPdBuZLXRI7/X+7qBs041NE5wlLLf?=
 =?us-ascii?Q?s7Hs/gFHi5TMgkxiAnTb+OtJxmH7BJ3VJVwYwiBYqzJqpw5Jh7K3RFnS3ZXh?=
 =?us-ascii?Q?JzSQFJzABQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: Mev9TRUAnmvPHtRkypCkdZ4juTcQDXiuqdXkpnieYfeLTQPU5qIx4wQ/eHG1k3d1LlLPLXqy5I22DDFKkv57hAIg4iWbGIYgzUL0FENynxJniyFQOusx0WJvMD+0n94wNwVwIVAfGJ8wJvsghY6RiqhG7EnyKoQEnFCISIDpdortBFv2Ih5SOe86BN7n/ht6SUguWpd1pBegUcsE9pY/46P9kIbCW6rR2p+65g3Ylg+JA/h7s5+1k8TWyWQTVmNa3rPv2uIW1+RMfdWA4Hs98cgCvyxYiFyBkgZNnTHHdv66GBBNx0jkijxZTCMhnmR7JI1sKyLAGoZ2MRKiHU+SiA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d6a9f5a4-32cc-43f4-3c49-08df57c37051
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:15:02.6173 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1PZqlwXYGYKXeV0xO/Hcugdt0z6Xl5eFiCDPoaTHiDio5UffXYMDDhtTB6o6pyaCbqWtsUri5uc2RpaOqjazYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB975765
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

On Thu, Dec 10, 2026 at 04:10:43PM -0800, Brian Nguyen wrote:
> The TLB invalidation frontend currently ties every client to a GT
> and an associated GuC backend. However, this is a blind assumption
> and shouldn't be expected.
> 
> Split out the frontend initialization of various locks and workqueues
> from the initial call to the backend into a common function,
> allowing for specific backends to define their own tlb_inval
> initialization without being tied to a GT.
> 
> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_tlb_inval.c | 43 +++++++++++++++++++++++--------
>  drivers/gpu/drm/xe/xe_tlb_inval.h |  4 +++
>  2 files changed, 36 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
> index 1fd39434dc0e..a194ec7d9081 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
> @@ -166,20 +166,24 @@ static void primelockdep(struct xe_tlb_inval *tlb_inval)
>  }
>  
>  /**
> - * xe_gt_tlb_inval_init_early() - Initialize TLB invalidation state
> - * @gt: GT structure
> + * xe_tlb_inval_init_common() - Initialize TLB invalidation state
> + * @tlb_inval: TLB invalidation state, its backend @ops and @private set
> + * @xe: The xe device
> + * @timeout_wq: Workqueue for the fence timeouts
> + * @job_wq_name: Name of its job workqueue
>   *
> - * Initialize TLB invalidation state, purely software initialization, should
> - * be called once during driver load.
> + * Initialize the software state required for TLB invalidation.
>   *
> - * Return: 0 on success, negative error code on error.
> + * Return: 0 on success, negative error code on failure.
>   */
> -int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
> +int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
> +			     struct workqueue_struct *timeout_wq,
> +			     const char *job_wq_name)
>  {
> -	struct xe_device *xe = gt_to_xe(gt);
> -	struct xe_tlb_inval *tlb_inval = &gt->tlb_inval;
>  	int err;
>  
> +	xe_assert(xe, tlb_inval->ops);
> +
>  	tlb_inval->xe = xe;
>  	tlb_inval->seqno = 1;
>  	INIT_LIST_HEAD(&tlb_inval->pending_fences);
> @@ -194,19 +198,36 @@ int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
>  	primelockdep(tlb_inval);
>  
>  	tlb_inval->job_wq = drmm_alloc_ordered_workqueue(&xe->drm,
> -							 "gt-tbl-inval-job-wq",
> +							 job_wq_name,
>  							 WQ_MEM_RECLAIM);
>  	if (IS_ERR(tlb_inval->job_wq))
>  		return PTR_ERR(tlb_inval->job_wq);
>  
> -	tlb_inval->timeout_wq = gt->ordered_wq;
> +	tlb_inval->timeout_wq = timeout_wq;
>  	if (IS_ERR(tlb_inval->timeout_wq))
>  		return PTR_ERR(tlb_inval->timeout_wq);
>  
> +	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
> +}
> +
> +/**
> + * xe_gt_tlb_inval_init_early() - Initialize TLB invalidation state
> + * @gt: GT structure
> + *
> + * Initialize TLB invalidation state, purely software initialization, should
> + * be called once during driver load.
> + *
> + * Return: 0 on success, negative error code on error.
> + */
> +int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
> +{
> +	struct xe_tlb_inval *tlb_inval = &gt->tlb_inval;
> +
>  	/* XXX: Blindly setting up backend to GuC */
>  	xe_guc_tlb_inval_init_early(&gt->uc.guc, tlb_inval);
>  
> -	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
> +	return xe_tlb_inval_init_common(tlb_inval, gt_to_xe(gt), gt->ordered_wq,
> +					 "gt-tlb-inval-job-wq");
>  }
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
> index 665072b4b81d..a8bb8fdf0646 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.h
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
> @@ -10,12 +10,16 @@
>  
>  #include "xe_tlb_inval_types.h"
>  
> +struct xe_device;
>  struct xe_gt;
>  struct xe_guc;
>  struct xe_vm;
>  
>  int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
>  
> +int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
> +			     struct workqueue_struct *timeout_wq,
> +			     const char *job_wq_name);
>  void xe_tlb_inval_reset(struct xe_tlb_inval *tlb_inval);
>  int xe_tlb_inval_all(struct xe_tlb_inval *tlb_inval,
>  		     struct xe_tlb_inval_fence *fence);
> -- 
> 2.43.0
> 
