Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98497606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 06:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZzrrjNoH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A8A91122C2;
	Thu, 17 Dec 2026 06:09:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29B011122C2
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 06:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797487773; x=1829023773;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Oh8A0rvnsvheSTaCJDommAArnhpPapoiakKy0FsuYX4=;
 b=ZzrrjNoH+u9AqX8J+ZJTGTXoSnRxlFH7aJU7LoK05bESWoy7r+R9k4n1
 FeNvmdsSq0zHB1pRH3QoA1GiJnwgPfbeYB2izTQykBBi43NhLVid00faa
 sPfLu7vNFEGj0GmyVvs0bopM4+PInH216RJ1O3szubN2u/S28TdMrJHkb
 47bXpCyai/fdJFZkyQrg/uX4o5VvQ/Xt2tDg6VRq2V0E80Q4R8EzJgF10
 218bIKwEyfUXEIDjU1pIdCZmP5etiPZ3ClsH980N1xapRxO6eMD5QWpIq
 PN9ITu4eG/pv0bs7fjHAZrtJ6S8tGRqNA63yQPcwOICHQ55ozNI5eZcAp w==;
X-CSE-ConnectionGUID: 6Ci9z/YcS9KHFcz5UyVO6Q==
X-CSE-MsgGUID: e5DAK6GhQ8mAqVFp5qxzQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="165712"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="165712"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:09:31 -0800
X-CSE-ConnectionGUID: 1o2sVq1XQAKa2OhDthzepw==
X-CSE-MsgGUID: g5lt/npvRxeod67oYd55yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17829686"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:09:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:09:27 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 22:09:27 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.37) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:09:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QmLY/aO3YXlY7sBpROujiWi21SgOqyY+K5bYdRcRzIdg1od/+Sjw/zsMiPg6mv991IBCILg8QPGBH4s/RNjdeJmPv5eO4Vuwmi3pHneEkuesatmNvC0a8Fm26ZQCaoLbKHqX1Wz9e/FDHP7N39QuZCWrpoUyQG/oBuNIgR3dJpxaqkGY3PGdedpnzIJl2AGPIIwKV+D/CzU6bZI4BTi73Y2KQVIBkHQ/G8+oJPh3pZLpWSABjVG9XzEiDLVbKinZ40DgCj2D7t2QtiipzRjNP4tkQXU/4BRPRl4k+g5bqDepEfWWvBRCRyo9XJnVSqkHkatzUfoAOCuYS8LUc2ro4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=99nobYW3M0K2PwOVKnsLMeIm1mvHWP0b+fc1y0mRfNg=;
 b=D1sUjPMw6VA3beUdskNAJYhiwZYnDvNrKhleOstOxIVV3aQ0lsYh2yk2MM69/tCba9oB1+vurbfBScNlRT97PyG1g4O5usBKsGxSFoJe1hFeHe8Q+eqEwLAixpShU9jc0YH/dETnsxeXY9RD0IocbFigNYEIOYanmo3jbZQdriQ34z3tmUkcb6c9Zz0ws91wdVM6+894Gohde2zrZHeoAKSY2i97Q6JcObOngneKl8kUK6gb9yDtd3sU3+Fjz3kMwzDPe/Xbuv8QnmGZiKSVhPSQJIwV+dY7gxCj6N5sf5PuAjAEtAQ1fWLFQ4OC+rSEkcG7FzZz5IUIAo5RTLsCxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB4960.namprd11.prod.outlook.com (2603:10b6:a03:2ac::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 06:09:20 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:09:20 +0000
Date: Wed, 16 Dec 2026 22:09:18 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 1/6] drm/xe/bo: check placement before early return in
 xe_bo_migrate()
Message-ID: <ayN8jiFY/2uq/4I6@gsse-cloud1.jf.intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-1-0c580467a11d@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-drm-tip-v1-1-0c580467a11d@intel.com>
X-ClientProxiedBy: MW4PR03CA0001.namprd03.prod.outlook.com
 (2603:10b6:303:8f::6) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB4960:EE_
X-MS-Office365-Filtering-Correlation-Id: be19ed78-b113-4cd4-c8d4-08df5c044a0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: UFU5BzhAvL+LfQRH10ISo2R0a0l6E7jsFqyjjjJ0EP4wBqL/oU7tOPSTH6ctaoNV5As4paejP+tInIGR41H8L3b7FFk9wXpI+pYQHH79U+t3o+b78pdJWsRlrUDoN+kD08YortvnzRgwPoMOVsSCr3/xJezuhOAiKLwdeMxHLOsdNCTH0/fsRr3OWpGGpyEw0U9XiHV7m0EFMzpQKiBkwhrG6o1Aoq7iH7609CwVgGibiJa0jNncTF2PNoulm99X16wace6y7cH4/uydXN+sn/Ol/Uh66C5wcy8KLfFfAuwS0OPhq3RvxzEP5fEWq1hnYHsXTqz4FpyFOXtl3mnWC4SWicC+H4fUvQKELnFJxW06fKu71NUMJnGqV4kcbaRjXgBQO2v7Tsjg+SX/D2eiYhztm1E01oQf4V/HzKiO6JXC0Y0ucQW+PTg1QE3lbnXDqz7IWhnczWGhR9ukBztNc5IWT4ANa9SWnAnna2lgGggpk4LvZVdIqOpdyWs2XuAtyrCkNDqKIXy0+Rpa1nXLsn3hq3dLAJVz3o5dfJ3wmF4NYhyrYiMFpugYOFvcIMNWpTXX3YTs+Lr2nfTtFhY4RzvazMD2q/FDAfS6vihvI5IdR9URds8O85u7GLD+3rlKMK4xZBsUptbnkWaYfj9Jl3j9EVi91DJcCS22rJeuqP4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?xdXAQ2FiV6pMTTB+SkQHcbyPS1BakY2I758YqT75oLL2l2TkJ8rTpFpJPg?=
 =?iso-8859-1?Q?RJxe608qDjF9AV4QUf6Spoa/XRjpht67rUG6i5MvWcLVAIsF3fwodNMGSw?=
 =?iso-8859-1?Q?CMcI/6lN3eEoSga8SqL8vNRYG17bWybBohxdQquWry2zg7AjZs7eeOAvj5?=
 =?iso-8859-1?Q?2avZNFBoa9QhF5Yep0y3KTpFgkG8LclNqscwNb/kMHBSeZeUNv4LHUNcba?=
 =?iso-8859-1?Q?HHtM/v7DBOYNrHM7apf1zZtDN4zjcw273FJmjFDmVI06WuMhxpgZmaMYzF?=
 =?iso-8859-1?Q?3nt42G75gNcnaASjSbHEBlrjRB87Rn4YmrinrfwRLfGBModMtgfUt1Brtx?=
 =?iso-8859-1?Q?U7jPYsTEA/oMmB7WYZG6G8xZNbzL/pSjY06pzNwbSb6VmxnyX642tnSUPR?=
 =?iso-8859-1?Q?mscjS/ooDS4AY/1lgtkZ86NdSS2CGRh1xNW8BEIdaHHQ97fvVG1Fn20zB5?=
 =?iso-8859-1?Q?/4OIrsXkLalN7bGKxargYkqaNHwumNh4c895TabnFJ9qvYRkjH9pRSwAzi?=
 =?iso-8859-1?Q?HpiMm5/Zw9JnHNsTkfTEBRmir2nZDLnpZ6QSJCvkjQ8+F9vp1SqF0h7WL+?=
 =?iso-8859-1?Q?sFmA3oPZu087GZ+jeI8cHtrSFnAW9RHxvy91y8i1RwEUExretpV0s/5GYR?=
 =?iso-8859-1?Q?3OBjCrUyYTQEHwawSBJ9X+aqUJ64jtGydfqbq8aFvrfED7AFOvjjRMpuLr?=
 =?iso-8859-1?Q?l562P44l3TwBM+as6FKrlEcAj5x18qtkP6cZ43V+2eu4xsrT7eMiPNRAQP?=
 =?iso-8859-1?Q?qj4tCI1vnJmK4abAR8riV2EBdKy/63IYrjEPndbbnBjwPvL5Ed51Fl3aqo?=
 =?iso-8859-1?Q?uOLzcwm452PDhVCVvtDFCf7Qg/gRVl6YWZPZL8ys5Sft0i+a2U+V2MIrPI?=
 =?iso-8859-1?Q?tv0VuJEi5mUutlPOEDwNswgSjQxmIr0wKEfDqLhlCqWt5AMuapyD8KNji6?=
 =?iso-8859-1?Q?9zaJmMpyHe5osonj7cqfmhxwsv0WWWI9psn5YJ3U/fVpxq+9lBgKEFNgvK?=
 =?iso-8859-1?Q?NCJABWo+kot3CayLzYlcFEihfpZYiGPJoo4skq0YFt0ZqFqvOMPPxB0KRS?=
 =?iso-8859-1?Q?pwFBSy7LkhSIqYlaJTEzG6FeVSonlm+sS3tnpyEs2FbTLkNeKLsyXhFMrZ?=
 =?iso-8859-1?Q?vjbBBUZ3ec8Cw8zT0pUGT2K8jNiftSZLJpAmBD/PjCKCvQCO3WmEJK0y2o?=
 =?iso-8859-1?Q?a8IQrkNo9O1DIgrd7W9B8Q8TUYoXZYTS4yBZSP1GCvEdacIhSJ65cNVO+f?=
 =?iso-8859-1?Q?tfKH3HTaE+FH0c4jCK895k3YATJ/YaYsbSa1HkC+Eqojko11mXoJRuIetn?=
 =?iso-8859-1?Q?446ZHnsHBDLkWtg1xPGtem7PoJGDwYm0XPhLUaFWf8vAY5Oxd5AKpl/RUT?=
 =?iso-8859-1?Q?NE7iPEDiBjGcUGo5DKVqmMsor9eGJwipzNo82Z81nLQZm9iW6W3UhgdGWy?=
 =?iso-8859-1?Q?LFQN1ogy2nagkiECyyYpXqnjR3Jj4beng/fyozClxbfKMLLvLcoxRCmJtB?=
 =?iso-8859-1?Q?kBeGbldUTEefoUfoCfZRn7jtZbJ/WfmbVX1opM4xlW2UYjspF21ckCLJ/G?=
 =?iso-8859-1?Q?nXFETOOkQzR9cHA/VlXdixo/XYw2DbTUd2kpMJCXEg6SH3CqRzzQVCOjFb?=
 =?iso-8859-1?Q?POupm/Z7oS5sfiIlKtv7ooQFIQpmrES/a+xsZofDTI5EDNlDEGpjKni9px?=
 =?iso-8859-1?Q?CMqCjGsvT6fFgCBWqcByoqo+lXN2VHrKOIlr+tEXS9Nle6QDHPA9Fak7ew?=
 =?iso-8859-1?Q?Nr9c7yecqqCBlYmPfLC3QVk4OMu6v1aoDkjDJygTPLUCiqF7EYgugXmdCa?=
 =?iso-8859-1?Q?sc2kcDfzmg=3D=3D?=
X-Exchange-RoutingPolicyChecked: E9o80kNPoHF9PSM/PUCUR5dgHElty6+qwooXaqu+Gh8mgg1sPzOE+dKHIVYPORpMOkLsXKJ9S+sQVQ2hf6pxBO+G01oVteUgGRQPsKHIFerQvByVa5cjojgOL6yDBqrltjFosm/LICJUvkKDXNaLeKIKOvc4z+FP7Yagd1aFAb/pi4VGe7pI7hXQ0J+SsCQEGsiI/8DaixobUjI/BRgYpPXCe8zssXJZzti4cTxYLbPF106wrGam/Z9lJ2ohugmtVKvpnm3BHXwgMuNDGjcQBZJnCrT7Oo1qD/tbAh4DLP36SJjNbv+j/+vYXizjbE5D2ud/nYTA2E9iLUTLHBNukQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: be19ed78-b113-4cd4-c8d4-08df5c044a0f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:09:20.3994 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pcLNXmFSSs/p5do++vb4LWfaBmPtVErktU06wXovaRAUzOqrtbSGRB3KRxY5JL9ZmEO/LPfwVFs+c9dqNKmgNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4960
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

On Wed, Dec 16, 2026 at 09:44:14PM +0000, Matthew Auld wrote:
> xe_bo_migrate() returns 0 early when bo->ttm.resource->mem_type already
> matches mem_type before calling xe_bo_can_migrate(). When a VRAM-only
> user BO is evicted to XE_PL_TT under VRAM pressure, a subsequent
> DRM_XE_VM_BIND_OP_PREFETCH to XE_PL_TT succeeds instead of returning
> -EINVAL and binds live GPU PTEs to the evicted system memory pages. On
> an LR / fault-mode VM, where exec does not re-validate BOs, the GPU can
> then access the VRAM-only BO directly in system memory without restoring
> it to VRAM (or restoring backed-up FlatCCS metadata on platforms where
> xe_bo_needs_ccs_pages() is true).
> 
> Validate that mem_type is an allowed placement before the early return,
> while preserving the early 0 return for already-resident ttm_bo_type_sg
> BOs (whose xe_bo_can_migrate() returns false) and keeping the mem_type
> check ahead of xe_bo_is_pinned().
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Cc: <stable@vger.kernel.org> # v6.12+
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_bo.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe..82a32259a731 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -4120,13 +4120,16 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
>  	xe_bo_assert_held(bo);
>  	tctx = tctx ? tctx : &ctx;
>  
> +	if (bo->ttm.type != ttm_bo_type_sg && !xe_bo_can_migrate(bo, mem_type))
> +		return -EINVAL;
> +
>  	if (bo->ttm.resource->mem_type == mem_type)
>  		return 0;
>  
>  	if (xe_bo_is_pinned(bo))
>  		return -EBUSY;
>  
> -	if (!xe_bo_can_migrate(bo, mem_type))
> +	if (bo->ttm.type == ttm_bo_type_sg)
>  		return -EINVAL;
>  
>  	xe_place_from_ttm_type(mem_type, &requested);
> 
> -- 
> 2.56.1
> 
