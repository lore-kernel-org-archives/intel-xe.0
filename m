Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B324B606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 06:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cGbXW377
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69D0110E02B;
	Thu, 17 Dec 2026 06:32:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5470210E02B
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 06:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797489123; x=1829025123;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=oMRXJJiLcfwcK6HXCzqTdXkglNoYArTV/JaNPYOQykY=;
 b=cGbXW377zBSHSFrG5eGSnkOdqoskQnjIGs8TuVZrET+GJKVyLtuVxaJZ
 YCY9uLKNbiqRFqxry/Kcxs7mEnShFavWBWq/5jnexXUX/7M/rKohBkEzi
 b9e5U8Vsm5uuaeOX5p+tE3NA0MFU471Ng9D3CxTMx/hFm01kqMwrDXIDT
 L1DKp+8lRQxvVh3nKC8rN3G0w/hAkKeau4WG7AEFblT8ZklhyIgMXZrbO
 qiMYcF+9cJdgFhT3LEfOt3f4aO4N1ui7Axk3KCRpzR85YCcDl/QMHjNHh
 SzbqLL/UUoF6oB/skRAzbSd9FlAn67C7CVfdSyFiVz2CulvErVQaGtPh1 A==;
X-CSE-ConnectionGUID: rtCak+bpTfqIHGchnEiMGw==
X-CSE-MsgGUID: EbX/tIP2RZatxJ8JMjS/Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6521853"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6521853"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:32:03 -0800
X-CSE-ConnectionGUID: sA+qHfwDTxmwo0eFEdf6iQ==
X-CSE-MsgGUID: arVj6xUlRlq85aQhUTBMxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17506186"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:32:03 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:32:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 22:32:02 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.21)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:32:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I4ZBsEiWuJwQr+fu37lhMaiN7uAGOJtMcl1p19ABYZZXLTV36+/vD2Oqf0SWxuw0zAqwzR+snqJkT+1+wyFQhcjhj7B3mzbQSp9WxQCzLrVzKWcJM1ysR3vx3/ZJkLTmn603/H2JOJCjWQD3Go4/2u6WhYDl1E+SQmyQxJ1aUEZe06cEGzhqOqMe90138Sx2tL8w/JQDYs5XcKBCJ4am27WB3PhwTSnW2ZMmvqhA9cMgJovIPaVXouet2dUfxsUZgnZjqfI1Dh8LXU1aeVfVYMiq66/PUUqWZfdZBT1ulWNQOzBBglh5suhaJ3hVX5A3c7tqHdGAVzWQS5m1V3yWHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cWAujQpttFQP8gLy1TbN3yobW1/8cjxu38LUZVf9Pdo=;
 b=MrCyt9Nm7McE5ufb6JnbsfaS1gnUov+sSyQRtH5SiR+rISP46kLYr5JbAFLWOgn2Ptbm6XQmEdbCZ4d/atmSp93lC/obcHFQ8YJUAlvpuA7jDT0iNtJFlh1wzHT5HpmWRrevA8xcDpI4NJSBJCFRqqVCE6HeWrwWvpgkuOb/IXf1lbv9NJsZ79tJYSJ1FBk1cwS1I5k1X65ThBD18Kji7NIGo7O1pe6s8KR9PDDCfIAOkg/r6ca/9n1e3fDMpt7Lr6nlb3ZciqKBgHJUuZI/prGErj1dG57SE75/w5OVN0hIUsHT+kuGAk9L1gmXTIOyg/yGPsHifAdKKKU14+KwWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LY0PR11MB051729.namprd11.prod.outlook.com (2603:10b6:404:214::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 06:31:58 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:31:58 +0000
Date: Wed, 16 Dec 2026 22:31:56 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 6/6] drm/xe/vm: fix off-by-one in prefetch region assert
Message-ID: <ayOB3BKxpHpG7agx@gsse-cloud1.jf.intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-6-0c580467a11d@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-drm-tip-v1-6-0c580467a11d@intel.com>
X-ClientProxiedBy: MW4PR02CA0025.namprd02.prod.outlook.com
 (2603:10b6:303:16d::11) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LY0PR11MB051729:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a76b517-7875-4026-b273-08df5c07737f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|261021123027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261009223027099003|4143699003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: yU8JaVY6DPjvEK7XOTBz7qu/jxUkZgRO2f5ikKz2KdiigAJ1mYbVW7K7HZ0YTC2RAl1xIlSOz9u2BgCTRNmHcK6B6VitD7TYLCC6pJqdYCCIWlGDLx4q26RZxZPyuTnwL2lpbPeBaP9l9f5OcCZYPmDkBS8GdrqU8LGkrYWw7VKHMTDMSGU1UHrH0XBH1zWOrr5j7vdnn/Cb9D1dZYKFO82LH0EFeHcAdqM2QO2wYechR1U0nFPZlvAApjsKdE3EsFU7koZ8aE8TKYyevczv8GbZA2JH1Ym+B7xMFM3q+bhNZWd6R1GD7VUNV+smD9jiWe9jNubjgLuRsB7EsGyqTwa5ItYF9bTFYQDLak+UNszVapVlSo2x/H1r84kT4AHkqGXsGwgTVoR+i+UxJtmGBRcScK7wcCaggPokjXTDQix75wzhK7gyEpN9izVjV6OGsDXGCQ+D094Hxn/F0TCjx7F7oRFTO5AiDBADvd6wV09Sx2oGLWsnar0qOyj3hXGCOmUSawUuqcKVAaeK0nt4swbL/NxtLbgWCSAPt0oC2tESU1cUdYW/o+jBlsCqMW4xgWleebCw++UhklxAJU5yR5HiQvDm+ebYRGnWic3hs6EzYTtpZgoDAk3HGbOSRK25R1Ae0B+NYP8TsSLIK25UX0sMEOSiBvGO/j2EejVSac0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261021123027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?m2hZ9fyc0BGDeevYzOnSeKIXl/FKznO0VeRnNFQHJdyAU+MVsQLZwLjcwW?=
 =?iso-8859-1?Q?4uhu63wtYATOchGe4ZvBer7xg4DK7lvB7Yfs9z2ce00WzHv3KuK8tDPIzl?=
 =?iso-8859-1?Q?MbFPxlguaNgd3x9Py++rTEKfDYeX+kxq1jMGRBlrvNAkASlzv4f7SpXl7D?=
 =?iso-8859-1?Q?PhPyK8Z4iiKC/Mo5J3T7b4+q1Ihja5ZBsgtgTGjtHo5y63xvBxQesz0L9i?=
 =?iso-8859-1?Q?dCIlriy7Hg348uSDcv7BnJJCkx5IugAkmchstGSJsYXBg3braPgyEvsf5O?=
 =?iso-8859-1?Q?2fZhBQt7TG2lzQOhkCncqikSGYiIbcQ5DZ7lcPQssb8dDMyt0Rwdtw29Sb?=
 =?iso-8859-1?Q?5VfQs5w2CUiuZikZrbCSsYgKDu8YuhvOatL3ES0DScbUyODcbDgjrAurwH?=
 =?iso-8859-1?Q?TmvskAjozvLoPR13PrxIiqmzbxZl7AMD+AXlXaAwKDHBjQJuHRB30pNa11?=
 =?iso-8859-1?Q?cgzFEDnrPA891Qim83XXui8nrOptXBKqOAXqP4GwnyoVeuzlI446lyschZ?=
 =?iso-8859-1?Q?7aUPDVNUQy1qu4cQgeF6U+mQt2ykqsNI87B/7Zeh1xFr+0x0vQgexed1/i?=
 =?iso-8859-1?Q?ZUolC+fTpL+vP0WLxQylf3ogm1lyDrxXlsvqndQ/d0TaAnKeNv0E6u46jl?=
 =?iso-8859-1?Q?7MLmJal5Zc6hvCuyvg1sPlizoSSB9MlzEZ02I0+DCB8dctBa13fwZabdmO?=
 =?iso-8859-1?Q?Zy5TgPbSscXX4lZr3BnN52KCpaqvR1Lv/CtLrRY+mEV6ifLzuDFxY6qAiV?=
 =?iso-8859-1?Q?c//Ue2aG67Z6+Tgt+rav7xjHp+67AMoXYS8Grr9aFg7UcK7E3nhpM8txQl?=
 =?iso-8859-1?Q?5tMGag7H5Q14Jhr5uw7hoIGmyMhnx+8honQvRWWJ8wJhG34dKa8QIAwWV9?=
 =?iso-8859-1?Q?asRyk35BWQVSSMFhg5kJmb/klbQTukWSWGUgN63NVlAZbQOCup2aaiMo4o?=
 =?iso-8859-1?Q?XWteDoPDuH4qBdEUwfJA9Wgitnoizr/wvb3efxWEvSMQ1ObASS3TZ5fUtp?=
 =?iso-8859-1?Q?4eHDitQ5eUGLFZCHDpu64IulzALrGGwEiG6jQAja8ZohmTvV4zj+X6CuNB?=
 =?iso-8859-1?Q?lkF6K6ZcxwDmwipPmAfFczKPybI5vkdvisOv/dWntdXKWCEpbF3M7UIWWy?=
 =?iso-8859-1?Q?zi0HUckycYDMokhfL/Q51CrdIDuCexpdXzzWub9u7Oc68ORVylCEzLY2bQ?=
 =?iso-8859-1?Q?qHDrXfyUiA8HhwsWUXADeL01To9/9LPIs8I2mb9Uy5B7n/tK8csiy3uJ8U?=
 =?iso-8859-1?Q?0+/u1FunUTGBNAnqsYcrI5WH4z0ERykVCDESvLaCbT+2r5jb9X4tlO3HGU?=
 =?iso-8859-1?Q?KltVjIbx8/+BXOwJyn3K8mNbxV3ZJwJv/psHS4F11wiwuF4LeuD6340MZ2?=
 =?iso-8859-1?Q?oWL2lupAtje9lNfycfayuP3EhdeXsGyesXjmiaIKAbth0Op8Xm6ux1sHl1?=
 =?iso-8859-1?Q?hmj+zolFN0/LSMmUl63NTzbKkx4xhFRJ3zdg4ppHOAh5kyycrsvyKgdEcy?=
 =?iso-8859-1?Q?av5L9wNR9xfyUqMSMeWoaWnzQ1VKKFeFNRDi/3tX6ZPd3cp8jyaWcFMvSf?=
 =?iso-8859-1?Q?M34MrDHS1PjV8qb1ZX3BlZDnCOTyCakPy43RHZSDIDTUO8kXsqhcz1kSaO?=
 =?iso-8859-1?Q?UMDZ92H8fyWCsYknPA45M8hh6+90ommHNyZ3oMTF+FTlirLfxhAW6rOPON?=
 =?iso-8859-1?Q?U8owyvphV56gCDiX9wVfnXrOedkOswX23rDVvKAUj/5qLjaA9RInEDIiF5?=
 =?iso-8859-1?Q?HtqGS6I5aLIXs006u7k9IJa7Twi1dLf2DXHZT+joJCLJp631xO/Sv+4sAR?=
 =?iso-8859-1?Q?bJGASblRUA=3D=3D?=
X-Exchange-RoutingPolicyChecked: kf89sElC9pCbqr5eoo8CnW5J3ybGnI8vnUbL06MW7xSnaKj/NIo00bEzjpURh/uR08Zk6Wgnh3GwA1eIcb/TrW7ItkSwueWpG6+uKjOTYdd97NcvV2dnu6q9X7+DwylGWXiwlXeGkq/OdFRqnilK52rIQylUYGRid3dcWaXvfE6JrJNFrKV7ZwFoj+F06/Cxx5mE4V0RpqzZQCVH5L+QugEHcnMaDFhpmp/Flv8y1vhHBtBBKAPfPhgvrWOd8jvw5O5xgKKncQOZmYua15WDgnbeqsRLfjqI2S2s5hl908nbxvd3Qv32A1Q2ba5KdgZgtrwme19x8IbGiadcigtqYA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a76b517-7875-4026-b273-08df5c07737f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:31:58.3091 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wEvOvevq1EDv2ycYDZn3PAFF1QrTRrFks/MUqIylkcxjWZ+s5jbksnKmyZu2VrGfIH1ZKPteb6BCFZQZdzPPwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB051729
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

On Wed, Dec 16, 2026 at 09:44:19PM +0000, Matthew Auld wrote:
> region is used as an index into region_to_mem_type[], so
> op_lock_and_prep() should assert region < ARRAY_SIZE(region_to_mem_type)
> rather than <=.
> 
> Fixes: 0a34c12449de ("drm/xe: Move migrate to prefetch to op_lock_and_prep function")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_vm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index 01f61bd86336..c1fa5484992e 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3481,7 +3481,7 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
>  		if (!xe_vma_is_cpu_addr_mirror(vma)) {
>  			region = op->prefetch.region;
>  			xe_assert(vm->xe, region == DRM_XE_CONSULT_MEM_ADVISE_PREF_LOC ||
> -				  region <= ARRAY_SIZE(region_to_mem_type));
> +				  region < ARRAY_SIZE(region_to_mem_type));
>  		}
>  
>  		/*
> 
> -- 
> 2.56.1
> 
