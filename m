Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E24606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 00:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DcR1AHCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33F3F10E3FA;
	Tue, 22 Dec 2026 00:21:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F2EE10E3FA
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 00:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797898882; x=1829434882;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=i+31EZlvHyJus4PTpRpqJDMB4EdD8pB+4SwNogWHZys=;
 b=DcR1AHCYFQ14hn2DYimOIohOayFPEH1HJFYzNeImrId5brHufQc7XYfS
 DBE3pTe1nbnQH8Pt3kJoqXZz+slWP58Z+iGtF2cQowkuy+QYLaRkPggJ8
 uIKNDDGW3J8CFYPQ1nz5Kee8s1fG0+YXN0KWf9HfxecettBz2Zq2l2usA
 jzFauhpzX7393rE5gRa60NMEX/dplmr+TEJp/upBzpJSEypGeYZ7VknQe
 kNLoSS6+O88ywoFc9y4wtgjXpqmfbneYleQIa3ZFkqWNUsVX36Oy6XD7r
 Ktte12jVZ4UDQnzwgJGPBLoKxzyUUSsqM6NDPnzHYgn9sCnZUmuMur0R6 w==;
X-CSE-ConnectionGUID: v46sSswOTbWDmL3mnl6OMA==
X-CSE-MsgGUID: MdbtSF/bQCqNSv6SFuJxUw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6921838"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6921838"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:21:17 -0800
X-CSE-ConnectionGUID: lYaGHl5ORz+yWIjYvxw7mA==
X-CSE-MsgGUID: GNORJcVuQ5esymwDtSHAIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10451692"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:21:17 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:21:16 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 16:21:16 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.52) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:21:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UImqak6OSIhxSIg13vmJfCMmki7T6d0qGZr3ywdcMWq+xnLh6xiXCjp1ZKgC2xF3+6nuVFhcYVKigu4ViLjlAK+vBHKJoQNJZHc8mj9hKoXaf8Fg6ycICIhmV12wdngYEHRU02Xk7MICULdlN8eOOxjOOPgaJPgyRNTNq6cIAiJHcxrA9vxxG8jjGrw//R6cCHWKgC/+sCWUBfoqSlluanf1wETULuDqwM9iBJQF0/2naA5aDe+tZCMmmuI2O2Hu32fxz/FtGqfD0473U8jLEOmeJcKZzX/uEsXJ/eRa4eokS7Yac3xOBWmNSFW3CN4QZqkAthtyccICnK+CL5XdUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i+31EZlvHyJus4PTpRpqJDMB4EdD8pB+4SwNogWHZys=;
 b=FKoMq/9I4OhFPwJ7YmtvRi1K8WFqSgduC1H0qsOw1BLQMCeE+XbLgksT+u45yRD0AxsSZHzrzxvsmcQFyYE4U1czLpX31hC3ztNBte2C89iyvMl/x85lClXTpsvyv863tjpWDYl9+vHxFA0tHqxnfKzLicJ3U+vjdg24m+Ot/Dor5v7MHC8xneyUY2HpjedUZXQTwJeZzNgIYWwJ+wugU+C2mNYb4gBMrfVOaN8x7QMlrdmhAdTjwlgv/QvVu+DGiuScAg4yQ1hlI6JOji/YoKRLMli6hdmxfdLuteDSXByN4MHwcJPRUggnW17b38awlQxCOt2UNKYqpGt3nqwLiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MW3PR11MB4523.namprd11.prod.outlook.com (2603:10b6:303:5b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:21:13 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 00:21:13 +0000
Date: Mon, 21 Dec 2026 16:21:10 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 1/6] drm/xe/pagefault: drop vm->lock across -EAGAIN retries
Message-ID: <aynCdlH5K6glKGu8@gsse-cloud1.jf.intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-1-643450ccc271@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-1-643450ccc271@intel.com>
X-ClientProxiedBy: BY5PR13CA0012.namprd13.prod.outlook.com
 (2603:10b6:a03:180::25) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MW3PR11MB4523:EE_
X-MS-Office365-Filtering-Correlation-Id: 68d0b032-9972-469a-9d66-08df5fc17ca2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: DsGERHviJwW3LJM4Vdsioh+m4s9+ylPIp6rOhUHzPI8OLB98IpG1y7RaYv0VU8jSiOvfI8FiqGAEMbt45XqbPE4+VAILf7q7NTgpYu7eGMeIp+08FANmMaf1xA1CBHAD3a+qsFyvt1I2oihFjQgpwDLiGSJCRIqqlFJSMh4BQupATqNHV7Dxzamgl6U752D5Ci2Af4YPbKTCQKxv0UDNbIOK4QPYwhirOEjG9FlmK7gF2DaPwo16pMtRORWh40x1nSnUpf6TH6LAC5/zOseuQZaoD6C7NkZnQhUBBPw1S64YLp5fsGy7uGWamU2VZ6+EPoQjzauwoIrUZ9vg9ly/RFMXuqmbEGiXofvwFjEhZX2j2V3ozBjb0aUSIIkGfKycxa6Vw72K91dd0v56sniHFmQZjaBoPM4XyRD3aVAjVz40iYhc9a8PYZXaaRwKg6WXeFibSD5UypZhWd/rDhm+SSyGYz0Gk+tkP2tOjwTItG71ZG/i2Xk94BIkMvdIa9/og1WZgrAtqr59OyToDfv0GrENTDZ3X/Malu4SEXwMB7avR4AvjnAsUameA9Cy+AS6tcfhpXyEHME8a7NB5zpcZ9z9Chdc02iIneR80OTQL+zf0K877rESATZMwKU/BbMyXouIWyI1VnOOR4HdTMWKt/NOzQ0Zo06U/5N9hstVvuI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Te/tJJ8UD1OPTL8wg8aDd+FeLJJzusl2shSK96WyxfI2NR4sPXuSiE6111dW?=
 =?us-ascii?Q?6beL0FsSf1dSP9Zij7aGHojXSpiQJk3bRP1dA7ATWihAKEBnUt5zjt3YJKZ8?=
 =?us-ascii?Q?ty26lOMcFrfhNVJDIdVqRCDmjFHt+i/78sS5BsEEf0n4QULFWqw0L8rx7Agx?=
 =?us-ascii?Q?ZB1F5p5BFz6fxibPrPkvh0OWl/tox0cG5fB2JaVNHuxOYBCaMcjqIXCplh9Y?=
 =?us-ascii?Q?eu08VwRTNFHgj6cJPXnb2e+W/tMTKn+sRaFdU+011JqKqpUc0TiZv+t7oX3W?=
 =?us-ascii?Q?jRNiRUoT92AOiiERgx2AMwMAQucKLR2vtmUGOYHvEVJWD1Zyq7J2RvrH8yZP?=
 =?us-ascii?Q?XuHMDJP26cz+UaA3Lwtm42pnSxFJGB+Aigt3LLq5Zm8TYko6EpB2j7KRwXQm?=
 =?us-ascii?Q?ki1Po0x0xyRBAHbzEaLDJ6GL1ckPkVk0+Sbw5SXjC5lnxTP2YeY13kyy8r8M?=
 =?us-ascii?Q?lv8LF0dwNZL26PAHSzYMLPsWOuLk8hgTNzGJsc7x8l5TzpPyYKUxZNdfYIhY?=
 =?us-ascii?Q?FBNl/NzkT6DRWHoTwH8nrCLeusZr1UyxCU/jXcqvAE6fCT5HAWlNshK39xLI?=
 =?us-ascii?Q?KICJsneOs9VerJ8vc9a08NFOzHvUsXoV70qPJjgfwhrl4R0wYgjQK5uuj7AY?=
 =?us-ascii?Q?MZwpL14cx0R6NNWwm8A8xc/5gQahcHbns+d+qoeZPdRjJ/OzfHoZCMdpV4QL?=
 =?us-ascii?Q?UiH5QiCdvtnHZ6j4QHQPmEKkTJ58zJ/5Q5hVR9PsdBLjCmmBnoqcsQs2Vr3F?=
 =?us-ascii?Q?DKhhh5/funuksfYbphJmode+j2XDSZ+Sc8O+tFr3xt/zPA/24FsgROp7gTb5?=
 =?us-ascii?Q?eqUs4rRFcIG0vvIfrulwpbJo492YHY02Sc+lX/S6q0yF4WnrqrdVdFklGuaX?=
 =?us-ascii?Q?SKCEMsrOTx92e6jzL85YxvIVg2JDD5gJu5/ThKX+J/lCH8HOeNmNFyL8doju?=
 =?us-ascii?Q?vNJ9Vrbihe0fyIa0fm7Iqwu3G30epvGJ2pFdlVSUmsfnIq51avw+EGdbUdRm?=
 =?us-ascii?Q?tv00coBJfdU0ppCFn9fmstIx2Q9G4sW1iHAb2DSjxSGE60weqZ+jUHQ0z0/L?=
 =?us-ascii?Q?Ai1uwFq+IQq1c+Vqqm06K2P9dOvxOuMlzUarXNmBqPOEakByIEMcXe3yqrM6?=
 =?us-ascii?Q?JLgPlyX+2V+ff2151D5Oca80HwnYUxnrUX5p2JetaBdAOM7n9UDwCIUytGJ2?=
 =?us-ascii?Q?yxQm+zbx43cFZQt3LMEyqUnE2AIDfz3vZ4jeTgWbsHu1iIs5C2d0gJBTnV9k?=
 =?us-ascii?Q?2jhzQ/eJJxbQR9Y6WgTNx64uQ94jKsOH/35rLOkiPWiBdB3gR1eu5wsWkAuF?=
 =?us-ascii?Q?JVeEl+ka8FoAgqDmk/Ji6tU2PM/M6y8GxtxgdY4ZNwclsJjsXPHuvDTscx+e?=
 =?us-ascii?Q?vpmG9iGtHQYrbMdh6FSnmQq3cRc8njYiTw47M0L/K6WBTxnaRH9RCj9I0I0i?=
 =?us-ascii?Q?bOXMp0GlpGCbKv5A2j/ldxt6xg+l8XSWOAth90ZVFl2k3tsVj69phrWHloPd?=
 =?us-ascii?Q?B5pIEMGcWQsIHU4rqwTjmsCPldjYVsNQ1HJllcpgS7Fq83VfzWkBK0MlLjkd?=
 =?us-ascii?Q?jcMSpEbGqXxeaC28uZY1uh8qj0nqnXSoIeJavpG0r5weZPbygd3FTjYkjmUP?=
 =?us-ascii?Q?hFvLJaIMVWfopwBFh+O/Ay/uhYJOiElaF48zzLBVVdFGKgmIxmQBhsFUwD/b?=
 =?us-ascii?Q?zmHmG/bAcm7qT+dLLqbwpoEYP5T4RjzJDCgEJKdiKZyR09kSKqyQf9doJGGx?=
 =?us-ascii?Q?UPCNWUKX9+UTV/1oa0WaQIJrGzhWFS4=3D?=
X-Exchange-RoutingPolicyChecked: CLn05ZAhHvYN6sD/l1H3iuJ9hKHX84c56R2Jl0rv2tJyKOciUF3XbQguyl+dCIWRaN9wSULQja3jUQWUZNfl8CXBqy29FSv8qVoKZKr8m48EQi9cG113o05m/nU7ma+s2BJtqarUiSkxIoIlv8bpC1NVazExTsAcXiGKybz8rbaIrcPXz2EPKi4YRwdG69NfY9tQC0O+qEQcfloQC+h0MGpLJqDWfAfvB+CGs6/93CLHufFknGRw1ezICHjJ/EnCKYXj1zcswYnHL/z/oNH/f+a6385KFmhCW1lIujbRdpbbO/2wdRpm0KYAl2Bn3lspniNi/tlQYuhgXcSdPFAB/w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 68d0b032-9972-469a-9d66-08df5fc17ca2
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 00:21:13.6398 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yp8b1VfifixJaOMH7zCs3w2dqFQjyFkc4qB3Ho1MNRta7lTOkjxuUxDo6cL3b692sZiq1cFtssQPiANLyDiXDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4523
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

On Mon, Dec 21, 2026 at 03:49:28PM +0000, Matthew Auld wrote:
> xe_pagefault_handle_vma() currently loops in place on -EAGAIN from
> xe_vma_userptr_pin_pages() and xe_vma_rebind() while holding
> vma->fault_lock and vm->lock in read mode. Since commit 457a17202e25
> ("drm/xe/userptr: Make the repin retry loop non-fatal"), userptr repin
> retries can span up to userptr_repin_timeout_ms (30s by default on NUMA
> systems, or indefinitely when set to 0).
> 
> Return -EAGAIN from xe_pagefault_handle_vma() so vma->fault_lock is
> released and retry from xe_pagefault_service() after dropping vm->lock,
> re-checking VM closure and re-looking up the VMA on each attempt. Guard
> the VMA pagefault stats and tracepoint so retries are not double-counted.
> 

I'm not getting the 'why' from this commit message...

Is the 'why' to allow IOCTLs which need the vm->lock in write mode to
come in make forward progress? I guess I don't see how a page fault
holding this lock is worse than a IOCTL.

What is bad if a work item runs for 30s without yield itself - I'm
fairly certain this go badly in workqueue core if this occurs but I'm
not seeing anything in this patch prevent this - i.e., on -EAGAIN we
don't yield work item rather just loop on lock. Likewise if an IOCTL is
looping on userptr for 30s we'd wait on the vm->lock for 30s.

In any case, all of this seems bad and unsure how this patch actually
helps anything.

Matt

> Fixes: 457a17202e25 ("drm/xe/userptr: Make the repin retry loop non-fatal")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_pagefault.c | 114 ++++++++++++++++++++------------------
>  1 file changed, 61 insertions(+), 53 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index fdc20ddfac27..038d09557041 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -146,7 +146,8 @@ static int xe_pagefault_begin(struct drm_exec *exec, struct xe_vma *vma,
>  }
>  
>  static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
> -				   struct xe_pagefault *pf, bool atomic)
> +				   struct xe_pagefault *pf, bool atomic,
> +				   bool retry)
>  {
>  	struct xe_vm *vm = xe_vma_vm(vma);
>  	struct xe_tile *tile = gt_to_tile(gt);
> @@ -167,11 +168,13 @@ static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
>  		return -EACCES;
>  	}
>  
> -	xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_COUNT, 1);
> -	xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_KB,
> -			 xe_vma_size(vma) / SZ_1K);
> +	if (!retry) {
> +		xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_COUNT, 1);
> +		xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_KB,
> +				 xe_vma_size(vma) / SZ_1K);
>  
> -	trace_xe_vma_pagefault(vma);
> +		trace_xe_vma_pagefault(vma);
> +	}
>  
>  	guard(mutex)(&vma->fault_lock);
>  
> @@ -183,58 +186,52 @@ static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
>  		return 0;
>  	}
>  
> -	do {
> -		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
> +	if (xe_vma_is_userptr(vma) &&
> +	    xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
> +		struct xe_userptr_vma *uvma = to_userptr_vma(vma);
>  
> -		if (xe_vma_is_userptr(vma) &&
> -		    xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
> -			struct xe_userptr_vma *uvma = to_userptr_vma(vma);
> -
> -			err = xe_vma_userptr_pin_pages(uvma);
> -			if (err == -EAGAIN) {
> -				cond_resched();
> -				continue;
> -			}
> -			if (err) {
> +		err = xe_vma_userptr_pin_pages(uvma);
> +		if (err) {
> +			if (err != -EAGAIN)
>  				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_USERPTR_PIN);
> -				return err;
> -			}
> +			return err;
> +		}
> +	}
> +
> +	/* Lock VM and BOs dma-resv */
> +	xe_validation_ctx_init(&ctx, &vm->xe->val, &exec,
> +			       (struct xe_val_flags) {});
> +	drm_exec_until_all_locked(&exec) {
> +		struct xe_bo *bo = xe_vma_bo(vma);
> +
> +		err = xe_pagefault_begin(&exec, vma, tile->mem.vram,
> +					 needs_vram == 1);
> +		drm_exec_retry_on_contention(&exec);
> +		xe_validation_retry_on_oom(&ctx, &err);
> +		if (err) {
> +			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_VALIDATE);
> +			break;
>  		}
>  
> -		/* Lock VM and BOs dma-resv */
> -		xe_validation_ctx_init(&ctx, &vm->xe->val, &exec,
> -				       (struct xe_val_flags) {});
> -		drm_exec_until_all_locked(&exec) {
> -			struct xe_bo *bo = xe_vma_bo(vma);
> -
> -			err = xe_pagefault_begin(&exec, vma, tile->mem.vram,
> -						 needs_vram == 1);
> -			drm_exec_retry_on_contention(&exec);
> +		/* Bind VMA only to the GT that has faulted */
> +		trace_xe_vma_pf_bind(vma);
> +		xe_vm_set_validation_exec(vm, &exec);
> +		fence = xe_vma_rebind(vm, vma, BIT(tile->id));
> +		xe_vm_set_validation_exec(vm, NULL);
> +		if (IS_ERR(fence)) {
> +			err = PTR_ERR(fence);
>  			xe_validation_retry_on_oom(&ctx, &err);
> -			if (err) {
> -				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_VALIDATE);
> -				break;
> -			}
> -
> -			/* Bind VMA only to the GT that has faulted */
> -			trace_xe_vma_pf_bind(vma);
> -			xe_vm_set_validation_exec(vm, &exec);
> -			fence = xe_vma_rebind(vm, vma, BIT(tile->id));
> -			xe_vm_set_validation_exec(vm, NULL);
> -			if (IS_ERR(fence)) {
> -				err = PTR_ERR(fence);
> -				xe_validation_retry_on_oom(&ctx, &err);
> +			if (err != -EAGAIN)
>  				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_REBIND);
> -				break;
> -			}
> -
> -			if (bo) {
> -				scoped_guard(spinlock, &vm->xe->ttm.lru_lock)
> -					xe_bo_bump_lru_locked(bo);
> -			}
> +			break;
>  		}
> -		xe_validation_ctx_fini(&ctx);
> -	} while (err == -EAGAIN);
> +
> +		if (bo) {
> +			scoped_guard(spinlock, &vm->xe->ttm.lru_lock)
> +				xe_bo_bump_lru_locked(bo);
> +		}
> +	}
> +	xe_validation_ctx_fini(&ctx);
>  
>  	if (!err) {
>  		/* Give hint to immediately ack faults */
> @@ -280,9 +277,9 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>  	struct xe_gt *gt = pf->gt;
>  	struct xe_device *xe = gt_to_xe(gt);
>  	struct xe_vm *vm;
> -	struct xe_vma *vma = NULL;
> +	struct xe_vma *vma;
>  	int err;
> -	bool atomic;
> +	bool atomic, retry = false;
>  	u32 asid = FIELD_GET(XE_PAGEFAULT_ASID_MASK, pf->consumer.id);
>  
>  	/* Producer flagged this fault to be nacked */
> @@ -300,6 +297,10 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>  
>  	xe_migrate_ulls_enter(gt_to_tile(gt)->migrate);
>  
> +retry:
> +	vma = NULL;
> +	xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
> +
>  	down_read(&vm->lock);
>  
>  	if (xe_vm_is_closed(vm)) {
> @@ -328,9 +329,16 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>  		err = xe_svm_handle_pagefault(vm, vma, pf, gt,
>  					      xe_pagefault_addr(pf), atomic);
>  	else
> -		err = xe_pagefault_handle_vma(gt, vma, pf, atomic);
> +		err = xe_pagefault_handle_vma(gt, vma, pf, atomic, retry);
>  
>  unlock_vm:
> +	if (err == -EAGAIN) {
> +		up_read(&vm->lock);
> +		retry = true;
> +		cond_resched();
> +		goto retry;
> +	}
> +
>  	if (err)
>  		trace_xe_pagefault_fail(xe, vm, vma, asid,
>  					xe_pagefault_addr(pf),
> 
> -- 
> 2.56.1
> 
