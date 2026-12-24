Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1A4606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 06:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I8phWRij
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7DEF10E11E;
	Thu, 24 Dec 2026 06:53:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 054CA10E11E
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 06:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798095234; x=1829631234;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=mibtiMhgJGHLf9LvMDDztk3WZU/NfH14Dm+pLKFBOVs=;
 b=I8phWRijMisI+LTz5y5hjjUY97WwRASvtKKEL9faxpkzoUDGzv/HHJgB
 0Cxu1C0vASYT5zrxDXnmR5OF7jhAxuht9zMsz3zkzXYAW4FIOTham55oV
 kfs2+hyTM1btzoM3n1jQHWOG5lZ/HUpKAeg4W4n6yrIS8WwjgWvpFjNfp
 ycXEbMrFN23DO9Kp5AKF4TPOzudsCApsjt9GHJjmlR+tsf2Aigq8wIic5
 pvHqG2Hs0gLcfK42XnN6K6fL/fbq3DoA3Kb2zqDBWIdy6TdRxXU2wqTJs
 +VZhvO8rXaYcYWbJIiqp6Ymb0zIYjs+3cdEkogFTfyFrwl8sG2a7bi48C A==;
X-CSE-ConnectionGUID: gm2HlDZiQsOGbxKb0NFg7w==
X-CSE-MsgGUID: lhu4zRr4QbuEnQ3tqYXj1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7075769"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7075769"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:53:39 -0800
X-CSE-ConnectionGUID: PbELPMf3RKe4Vp1vfjZSUA==
X-CSE-MsgGUID: v2MWoDEPTpG/Z0cTe5Fr4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19347391"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:53:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:53:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 22:53:38 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:53:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dkm8Hr/JOne4eO2fjDJZ8hUxc29Ux7No6ydF0/BHr7BaMNU6Gj6dQVZKh7QBiLiXUjLa3ndY6JimgNNQYBo7meU5itVDYMkro5T15vlgPSF4Z/8mbGFwBv64zrMlnFNHKNeenmUpJSghwefG8MTSIVEzBIgyFH5UxBMB+w+oJ2WeqTkQ2URqWIAaWUDLkZU/ktUcgsAbUaud6G7r9DRXhsAYuyh0za2QZyEXfCwVs7EhXnyVAH3YmhF1B7dF+Z/P+ixtZu0EWb238dP3Iw3dUfTMotAKQx2Ulj00EC12dHZ26ff5b6qocrsCMIqc3BuDND+CYyc4OcRsQSz3l8igNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mibtiMhgJGHLf9LvMDDztk3WZU/NfH14Dm+pLKFBOVs=;
 b=I/mx4N49rEeYtgr+tsXpIzdJ/hSVrD1Hb0nTvZ4DyVPgouq7+DEbcn9V8XMAW+HP1rY/yil1jzpV/UwOvAv9Bc21kNSq23ITRElWMh+9U0SJzVJ/t/pC5Vj+GbDG7LNYrHd9sO9BPATiSDiDhkNfRP/9SP6gdItKYFJ7hUnbugEpCGewxI5gXABv6zCzDgH83vcVT8bTtPAZ9dgM3meLRa/v5lx86lurOX5qz8g/uI/+2KhLDYncUxsNliZ1c9JXUTalPtEXaVKZkvzrHu64C9LjbIPcRXN4XsC0xt4IU4ubUmJNFV8StwDt3GAWlTOSJ7/Y8FngZiQR7FN8NnaA6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 06:53:36 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 06:53:35 +0000
Date: Wed, 23 Dec 2026 22:53:32 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Varun Gupta <varun.gupta@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <thomas.hellstrom@linux.intel.com>,
 <himal.prasad.ghimiray@intel.com>, <arvind.yadav@intel.com>
Subject: Re: [PATCH v3] drm/xe/svm: Avoid drm_pagemap_put() on
 xe_pagemap_create() failure
Message-ID: <ayzBbC757HpeXuIA@gsse-cloud1.jf.intel.com>
References: <20261223065230.579895-2-varun.gupta@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223065230.579895-2-varun.gupta@intel.com>
X-ClientProxiedBy: BYAPR11CA0006.namprd11.prod.outlook.com
 (2603:10b6:a03:80::45) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH0PR11MB7710:EE_
X-MS-Office365-Filtering-Correlation-Id: 9abbdf50-6ade-4128-8362-08df618aa140
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|18002099003|22082099003|261022105027099003|261026140227099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: yumHW34J0fd+xh0qD0PQVkQUZm3zQ8IetCfi09bPvRJGyx3Aue5RvL+XpCIXWoR5wfTbis4iBaiokJVqrejzleA7MuSkCLtE43PKxjcPxeelk/7Zx1NBC+eiyXwbIA//7IpdI3WXGVAkO1tQoOCZEXLuDj9alI303gREKlLwxLSMM+y6bgEkBOGCABBSb9vTMeZwebmAC/J6TR1BDxpy4dMBu7+VVEA+t+loerA48odnNlDmrFrvezUlp5STkw55Vd8sqrFkSNWznlA+eWNgTqbgSQkljFMUfZpzYAxvFMgjwB2th2JTIQYSWpiHgysnvzrzyBYJyTy5YOQhYq4ofibPWmy1k75t2twVKTPmFxt1QlDi1tl2bGHBhHXGYgUB03Yk+3X1r/6GprxHOBEeqXhpyaOWvhxNyLqR4falC0OiQYMbDhlxPxFEFkklpsE4+Pu+ReL4hnG51VZTfvc+7LFnIoeNMtW62p8pUkems4PbIAARy+KYstM23Jrre2OOIz3DIDprjY+/UycwZIleU4bPxTFk/fcEcQKMDd6iThd/RH1X0xx6VpC2B8loCXu1vtqK91wLAZaF8XbBIB4qo3pM6H1e7pag990o9piVriWAkPe9IEBt16jULES6Jcvb0yOu3brxDlZOU233BBtAZIMqhwMHGLvKKu4U3xrjoug=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xo5LkCrADrGvTEm3gGVgIyKrPyKRl7OYulL+jb7s4fjv7mmB58ClA/Z8yT4R?=
 =?us-ascii?Q?V+YMX96Dmqpm8H9Rw/mwex8tlxyrRAmobVUwpVhdDOb/helE148vBuvDR7kD?=
 =?us-ascii?Q?Ua044G5tMncybIAaDoZ118pv1zF0jxdz7Hwur7fIqz6CAQ7cHP1lLld/XuVO?=
 =?us-ascii?Q?0ndYbIXnPe62blTb4W4zucbYsv2Ht3cREO/ogJ8nkRW/pi6alyg11fFRWrSu?=
 =?us-ascii?Q?fAcepCUviYivONtiydCTiMWJdCMYr+bTPZTdoteYvYWW5Cbd4dj5e2kldkX9?=
 =?us-ascii?Q?fAAEe+vfJdbvl8YmarhNZa0vHpSBVZhZkXVB1kHL5sXm5PDhV0Vc8JsGLGi9?=
 =?us-ascii?Q?blrshPZw7p5d7G+E+pHWrvlAvyBzlWFysHCl6Y9I1eJkXVSrZmm8tAe5RulZ?=
 =?us-ascii?Q?Yh5yvmzkDUtEc5ISxrkAH607NLqQ5B/27ynV66SY4Duik49idNk/3HciQkE2?=
 =?us-ascii?Q?7M09Iv7O053kejgo52Knp85ZBv35kx5BHg9d8uJ9M5ZBX8nyyTRQjg6drkaM?=
 =?us-ascii?Q?A6LDoKsAoc5iAxC1ZbtO7kx2i68gMYmXBvhY/E2Q/1W9Sr0uasUmhAxIvSjs?=
 =?us-ascii?Q?O7mWnaYCKKd5uUB8yQ/6q6jPVw6hFQk1wS3qWKecZsab8L2bj9IalUelZvqO?=
 =?us-ascii?Q?R5SaQSkEOlrcjHukx8occllHKYdLAmL15mHXua60sZhjS8xPvoR8yU2ca2+S?=
 =?us-ascii?Q?7NIXy80FQpojm9qWQZA3ZjXnT3UT9QhamP47KjT5kZGwxDA9u7WHr/ZGI4+1?=
 =?us-ascii?Q?kDyzVH2erKF+FRT6+gjQOT7eAQMdONwX7hnTZ9v0mmyxiQ6Io/BzEBZuy4Hu?=
 =?us-ascii?Q?YiPaUbkB6cmBM4mOJA8Gfcd9FDDg293jNuaveCg27xKZhMLQvppvFSaU2UT6?=
 =?us-ascii?Q?JDqXsADDRqcrd5Qdis+RDYnNkkMBqdHqWNwcCP/EC7TRrOz04TzU6ax7xoP6?=
 =?us-ascii?Q?M+gkSkMhoR5eAoF+LcOi/d/L9zlov1pqnhPQXiVgpX2fMbBLxY+WG8MhZyJP?=
 =?us-ascii?Q?qv9btep3Sn7AmLRcX9lWERAuRO/aWy92QzuS+2RpMdRKSuS1vQ34k85G7ZtI?=
 =?us-ascii?Q?7Qhkbk46ZxXHfkD7j7QdpaM+Q/u0ZxWxR92AUhGDsSWV9+YIRcaKp0D0GUg9?=
 =?us-ascii?Q?0F/C1pOMm+YEyzbIo2g+Pn/f2hJWrjBqZFU//bmhPq39TWO1VM+5eeoSSuoB?=
 =?us-ascii?Q?bo9/s0eo1wkA66bFp+J090Cghx7L8aBxgBiOvlvE9/f1h3Vwd5ar4zOCdjOu?=
 =?us-ascii?Q?69XSge6BvrHkGlpbqcZ8y2tJxXlvht1xcSj951Hn6M+6KSUbhMazAWzX+c6n?=
 =?us-ascii?Q?gXoQyYlTIte4/bZfbb13lipr5oqIui0ZvjQMNzLkwFbUtrJ8o5JM4A44+gpn?=
 =?us-ascii?Q?DG5ZDWX75y1Zik8TkWc38WxsGI5WXICdoDf7DUtaSJmVcd6y7hbJyWhQxTQ7?=
 =?us-ascii?Q?1/No0k31L4ZdaPn/wHaBtU1ZuSBgFjDeELTiRrEiJQfX3p1kNBJgm8/UMtVw?=
 =?us-ascii?Q?202antSELbn8SekCOeQ/+XfFB8ogJuO3ZUxjera0l5yAlIQ9V8ZBMTv1/mJI?=
 =?us-ascii?Q?NPvqlbMYnhVFUe3l/13vuhQFubTs3oKYjupSxR0rwqOIlbchlvBocmjF3gET?=
 =?us-ascii?Q?A4Z2lvaabVeq/t1Ue61fRvQWN9pnISRU/6Jhxe1pQeZuiOkhEGVxXI1tWqSq?=
 =?us-ascii?Q?UzaxFOvCneqYtgduH0SeMMlRlosJHAvHh1jxGIQ2nhzMbroREVHtwPjQnUBw?=
 =?us-ascii?Q?NTqj49GLD+nZzDHOAhCI09oV/yvU+Y0=3D?=
X-Exchange-RoutingPolicyChecked: I7PPcIbtiC0acapQkhJQSLo3ASUiwOk22HR6xZfEMEORWhMQJEmjZmYtRGGf5BPh9SSRfdcLZZCAggOjBG2mK+jMdh7hDkl8pSDO3Vr+DC6HB+leNby1iNWtURWPyAxcn63/Fv8V239TLqEREZ5ADIqolMRJxH+xZNOMMRnOzP7LNSyYe7XVewDXGFomDlLgpumqYsQpiVIfti1hJmKfEwJYFs2rAvWafSpdBWgiEqJSXRlvKsNcrTDlOH6OLfPlEfmB6dbJLYyC2ZCLR+qZvWZvA17lSTbuqiBcllRRxh8MN0SMihGRl0tMn0pNTzGM1bF2frHjeDMPNhHQ8FNm6Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9abbdf50-6ade-4128-8362-08df618aa140
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 06:53:35.0417 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0C4J9ZcNi6h0kXewaYoDXvUFC97N8wcfTsmoiS3ZLam1wLS4MlqBwV8XRN8ad7QV7ZmbHSnQ8/iziq2fXJT45w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7710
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:22:30PM +0530, Varun Gupta wrote:
> When xe_pagemap_create() fails after drm_pagemap_init(), the error path
> releases any acquired resources and then calls drm_pagemap_put(), which
> invokes xe_pagemap_destroy_work() and attempts to unmap pages, release
> the memory region, and release the owner again, triggering devres
> warnings and a duplicate owner release.
> 
> Move drm_pagemap_init() after devm_memremap_pages() so failure paths
> unwind directly without calling drm_pagemap_put(). Since dpagemap.drm
> is not yet set during drm_pagemap_acquire_owner(), store the xe device
> in struct xe_pagemap and use it in xe_peer_to_dev() instead.
> 
> v2: Move drm_pagemap_init() after devm_memremap_pages() instead of
>     special-casing xe_pagemap_destroy_work() (Himal).
> v3: Use xpagemap->xe in xe_peer_to_dev(); vr may be freed before
>     destroy_wq is drained. (Sashiko)
> 
> Suggested-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Varun Gupta <varun.gupta@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_svm.c | 22 +++++++++++-----------
>  drivers/gpu/drm/xe/xe_svm.h |  2 ++
>  2 files changed, 13 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57..bdd5cfb38e83 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -881,7 +881,7 @@ static void xe_svm_put_pagemaps(struct xe_vm *vm)
>  static struct device *xe_peer_to_dev(struct drm_pagemap_peer *peer)
>  {
>  	if (peer->private == XE_PEER_PAGEMAP)
> -		return container_of(peer, struct xe_pagemap, peer)->dpagemap.drm->dev;
> +		return container_of(peer, struct xe_pagemap, peer)->xe->drm.dev;
>  
>  	return container_of(peer, struct xe_vm, svm.peer)->xe->drm.dev;
>  }
> @@ -1960,17 +1960,14 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
>  	dpagemap = &xpagemap->dpagemap;
>  	INIT_WORK(&xpagemap->destroy_work, xe_pagemap_destroy_work);
>  	xpagemap->vr = vr;
> +	xpagemap->xe = xe;
>  	xpagemap->peer.private = XE_PEER_PAGEMAP;
>  
> -	err = drm_pagemap_init(dpagemap, pagemap, &xe->drm, &xe_drm_pagemap_ops);
> -	if (err)
> -		goto out_no_dpagemap;
> -
>  	res = devm_request_free_mem_region(dev, &iomem_resource,
>  					   vr->usable_size);
>  	if (IS_ERR(res)) {
>  		err = PTR_ERR(res);
> -		goto out_err;
> +		goto out_free;
>  	}
>  
>  	err = drm_pagemap_acquire_owner(&xpagemap->peer, &xe_owner_list,
> @@ -1989,18 +1986,21 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
>  		err = PTR_ERR(addr);
>  		goto out_no_pages;
>  	}
> +
> +	err = drm_pagemap_init(dpagemap, pagemap, &xe->drm, &xe_drm_pagemap_ops);
> +	if (err)
> +		goto out_no_dpagemap;
> +
>  	xpagemap->hpa_base = res->start;
>  	return xpagemap;
>  
> +out_no_dpagemap:
> +	devm_memunmap_pages(dev, pagemap);
>  out_no_pages:
>  	drm_pagemap_release_owner(&xpagemap->peer);
>  out_no_owner:
>  	devm_release_mem_region(dev, res->start, res->end - res->start + 1);
> -out_err:
> -	drm_pagemap_put(dpagemap);
> -	return ERR_PTR(err);
> -
> -out_no_dpagemap:
> +out_free:
>  	kfree(xpagemap);
>  	return ERR_PTR(err);
>  }
> diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
> index ffc1cc808102..9c013dcf10a7 100644
> --- a/drivers/gpu/drm/xe/xe_svm.h
> +++ b/drivers/gpu/drm/xe/xe_svm.h
> @@ -80,6 +80,7 @@ static inline void xe_svm_range_put(struct xe_svm_range *range)
>   * @peer: Used for pagemap owner computation.
>   * @hpa_base: The host physical address base for the managemd memory.
>   * @vr: Backpointer to the xe_vram region.
> + * @xe: Backpointer to the xe device.
>   */
>  struct xe_pagemap {
>  	struct dev_pagemap pagemap;
> @@ -88,6 +89,7 @@ struct xe_pagemap {
>  	struct drm_pagemap_peer peer;
>  	resource_size_t hpa_base;
>  	struct xe_vram_region *vr;
> +	struct xe_device *xe;
>  };
>  
>  /**
> -- 
> 2.43.0
> 
