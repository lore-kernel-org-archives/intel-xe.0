Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB5160A2600
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OEvZCtvO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D708310E694;
	Thu, 17 Dec 2026 23:32:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AA4C10E694
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 23:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797550357; x=1829086357;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=NM2Uq9dNGxZCystuYkrDg1mV7dJxDjLRhhAhf1WHRkM=;
 b=OEvZCtvOzoH1bMibdSUQtPwRR0GqizCBnE6Mwbwsj6m20xUtz+IoxZQj
 u4untdyWHceQZflpTlZCyhm7vOncAS6kvH0wk1MKKFFVoBUqTbO/jrEF8
 SHhGjJc0a5ShWPfoOn+mEWaxKBDBRoftOBh0cxbEh9aVN4x2o4bS8vfL5
 kKHiAlKrghD0wxvoUZsDP43SgZ8wI+9gWFO+yIOblGVo+CqFwBg9JEcF7
 30FPePR3uctmwZ339UlfWc09y61fnJ2koMlEhLoJin1nNbz3sggGApwFP
 zgQu5YWsPQG5+6sQ+ce6ZKQDHcIeBPlQYcdRg6d4gRHtH9iZThtLGIsHN A==;
X-CSE-ConnectionGUID: khOx4xJnRU2UgU1JrhRq4w==
X-CSE-MsgGUID: ucz/dM+8SAyguckcjcqtyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6600391"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6600391"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:32:37 -0800
X-CSE-ConnectionGUID: YwdMq03WSwaLw/ep9Z2jog==
X-CSE-MsgGUID: zXO7T31QSXeCMXCXnLmFfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17727151"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:32:37 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:32:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:32:36 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.0) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:32:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t9edv3YKHrz6tdSHvyuD0Dbsx0bthQ8o61QqJvTnbm9ov1+d7L9f8c/e/AsZRxfsRO0l4wP11oOhu3WSNTJcRRPpRK+pEKrBiq2H5L4DWwAlU/gWeXy1wP/SpC78BTgoiLX56oSXfe60PKsbrSgrSz7HO6mMYJnukeNw0CTfkLdEox1zyVkK4v4eZYR54yNjX/ssq+iOKr2zj7oG8joUuUaLCqCHv46YV2ymW68hVd5fzPY3EQTIB/wIfamj5CpNPA/tdUMihT84IZpOD18iCn27oe4UOkoBozGtmj/MZUuPvZ03NWSxM8maU58Zp9IYjIEapSFsJOBiZWcZjF2HZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NM2Uq9dNGxZCystuYkrDg1mV7dJxDjLRhhAhf1WHRkM=;
 b=XzwQl/yb/MUmZ/UBytbEsdt2FzYH0SfRHZrF/7DCDJuyZ01tP4W0mpSiipM0hP5IWSlD8YGvVpNaIf8h1+N+ZgAFNrueZdlsQk/fmQQqt8dd1aD0zKIcoYvcHJS0JHfDgplGTOWlLxuzEGp1n+LLucbV+NvhvlcXcgyskRPFhwfbW8iR7OwgmMUAejugCxdXJ5QxUeQPsV91enJHoHL6//YEC1x5ZgeOxP8ASKImaV8hU/22MC5lsejaXZVBqQviWnUPI+/hQnr9xRqYqYtlTOJnaVRoph0+gS9YUOI7yvwBOfFlIf+ymcOH4qpn5I6GIdYs2y1RmSd0FsIBJdyc1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS4PPFDA283F46A.namprd11.prod.outlook.com (2603:10b6:f:fc02::54)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 23:32:26 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 23:32:24 +0000
Date: Thu, 17 Dec 2026 15:32:22 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe/svm: Limit get_pages retries in the SVM page
 fault handler
Message-ID: <ayRxBv0S8H6PUqaV@gsse-cloud1.jf.intel.com>
References: <20261217131208.1397925-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217131208.1397925-2-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: SJ0PR03CA0162.namprd03.prod.outlook.com
 (2603:10b6:a03:338::17) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS4PPFDA283F46A:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a9bd9cd-1828-421b-7256-08df5c9600f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003|261028144727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: g+TDYBu3sEUaJFaVN8ApiJmvq9FPWRjlezj143nYtfTMvGVgxqbOR/Tz/Shjvt8MiJ7aG7fZ3LTiZrOdljrwJPX+MdNWJU7TYlWFlW79KBvsLqnwWRs1Es8M4Snz4D8k7Utl7iY9+opffxvaLsQg2DYVvhRrj6PYNJjOG2cVN24gQanfYokrU7zdpXOvbwYRo7ZpXQUj1GIqU+8f/aWtRoW19gcmkAU+M2T9SCeeO99CkWX4YvUCxKJSIpn8zjAYhhKDAhTTRExUZ2A6bWmtNi5GUKpwjaPRcsx9gYU7FqcaR2WdsA049LZDJ1V6YNW75a7CllqiwekUgxcwroXsCTp2aHn5i8j57sxmr/RYZsZ70Ada4s1ktf94/OegmvmPC5dQl6PfKG8GNKiDSc/9RspZj82YtkG0Iy/W/AclRQwMLB9NrxMXhB3un0JMPIu30C7yx/YcH4tSZFX4Ue2arSIUBxTSz8w2qNtgiDzpMVmEMHo8Id6DPS9ZEcF0SpS+o3O1UJNvUvrgAAHAJu6bzCpUW0aTWJfskYaAlXOujR5qPDjOKsjbBtY8koUX891AIK0mj71PwJ3WQCsWm1oaiUtbGCIlCy3yptFfcrXcDTM82aVKoW/bOYVtIshHEvdCT67GJuIsPC+zz2fVatVE1Cn3CKdvp0R4FsNIl+bvLlw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GBvK4IIVnz+AaIcX7EXqQXpxspMWclDyY4G8lGRjpUe984+WLWQk0mcnX8HE?=
 =?us-ascii?Q?bs8dvVfDQ0CrJFeU7awhV7H1sOba7TlpcLfETe3+jKhKHC7NlPDl5bs1ipZ6?=
 =?us-ascii?Q?E/IwKs9Yc4rWtM7GdU5QVo3OWV7VjX6QVqERtLL9eTwKxjiCb8zSeWabOuMm?=
 =?us-ascii?Q?oT+mVNLdsqjJ/oZBciW3ltqBYDSAPDIBxtjJF9VajlzDXSK+SYby00RIz3cR?=
 =?us-ascii?Q?rdX1TBdMVpES/JpQnJ25kSwMSk9jUY528jAH/Kk/LXuiCJkfu0w7RIgZF+qI?=
 =?us-ascii?Q?LMloYFziY4WCUc4GLy4tsnfZ27j6744EY2IcBM2wDevKpYX3zkU4zh61JXsx?=
 =?us-ascii?Q?vmeF5Ji/1b2qRmnNRawlqGdlNPvjzZkplFi0l395st/qVedtAI1I3fIrye6U?=
 =?us-ascii?Q?ES8FB+Cx+wNMS8Sb5USGpfGrfBqhZnDc1l4kRw/76bYMZMyJkeRwJUu5osPf?=
 =?us-ascii?Q?OK61rrnavPAvTXzQ7TWko3g4/DU+qcYqRriMVDKRymVCi3VJiNxwlPx7n7Lv?=
 =?us-ascii?Q?Mr1p4hju4xGrDQ7iprD4gQv2DxPnZZ3l4wPaV1D2hmdscZkw3R4F+1QMYDK9?=
 =?us-ascii?Q?wyNTJZjyB996azlDKH5Ur5dl8lpZg0D2ufPfG4D8ci+KKnuSODgQe2XBtol+?=
 =?us-ascii?Q?uupQBVmG7nXN0x7JLhab6bTb1UZzU349wwt6n/vGsAP7D5xzqqbBL4O2MeCM?=
 =?us-ascii?Q?M0AJVUbX8kDDI50+o0EQmvp9RBdrkjcghnSdiWc61yTATzD+lFh9gm3cvUBX?=
 =?us-ascii?Q?rdP9LN9KphaCNQdVVjghiUj86Mmkb6nZsMWldks9HYsQfy0jwKzifzf92CAp?=
 =?us-ascii?Q?CFB+o4oFOPxJ9WbhQXKc07o4igrVfOWwThHE4ynNuA8iYUW454p4m7NJDO7Q?=
 =?us-ascii?Q?16vYoU4pd73JTkL0B6tEP823IPEGCgxZT6jmuw1yBe1RNJdvKZJ1LkU0WuJS?=
 =?us-ascii?Q?o1P9BqTWvs5Q7+lm7tfYAmM84ERngX+9L5icAhAp0hIvXRugt9ZG7Mr/lCst?=
 =?us-ascii?Q?socSGzfP4Za7ad11Lzzlcbg0gvf+LvKTq3EAySmTK4hqav6jbuthYDDE0ep3?=
 =?us-ascii?Q?KOwUl7g8j9bfAnK7ruT9ZIQuNQVal4kJOJDlftHaKWPHtCUf6YZpoLG25YsP?=
 =?us-ascii?Q?+Q1Ntw5pSnA28jE4274hU5Wly8Qe4GCPtXyesIbzOlCgu67vKr8O95PlNOfr?=
 =?us-ascii?Q?PP0MDx65w1BoOLNXXcEKo9NRZqEwolXquq/8u1jyHqtkxPZBWA6fG46Lfxp8?=
 =?us-ascii?Q?dXknABVwnXZWEPufo+KSI7f2TgFtvqLMr6sOa7ZcGPAQz+/PyTnmkcOTOXrp?=
 =?us-ascii?Q?ru+bffB/XpXPJDCdxSYxU98zEW+DU3XMha4uFxwakeqwKfWmEsq8yI5sRLb9?=
 =?us-ascii?Q?TkW8uQtKEVfWMoRc/BhiAc8LGpCu4YG94E1/6OwKXYtMoBbUuRFWCa9uFxMS?=
 =?us-ascii?Q?V3NywF8rJOA5yx41i4vLRT++Ut8X7WWwufbx98wTPDm4w/KvX4VPCWLEr8Ys?=
 =?us-ascii?Q?215rOpTnH0oBpPGHq0Kic4A5bO3kztOTK3/OYtoiPChi1x7R5C10Hk96ZjN5?=
 =?us-ascii?Q?7MZSIT1Or0l1jctaS3NsV2kHZd+UkniDO6Qz89SgOXRfbKeCduT3LiN43JJo?=
 =?us-ascii?Q?YKqEKxc8JqJwC5gaBa0DDdoa7aI8A75LlvkCQhj0MP+1gkTY3bP5tu7SYHuv?=
 =?us-ascii?Q?YhFRcuXdLg+H6pbtXXtnlQL2mL91Ws4gseLY9ZpGyQem4LmLWZFm8Yv+R0ys?=
 =?us-ascii?Q?XrbM47ftkPz0o6QPXvbDxi78GPTbRSE=3D?=
X-Exchange-RoutingPolicyChecked: IhyHMyojAZcKxxwkiaL7kR16myjFdNVv2iP+IrDUWaHAKgRY+jrOSzKkrKJsovhW3wMjQFbyvYA1nOYfilKXO9MXRMeI53PAGo1+aZyPKgt7h1AWg+nscOcRr6f3pj9Xz2yy88ERFAQp6IWTw1vNgZdfwVfTKRP656pVCG7AWRmlvnWE838mDZFHNiHLSgem6FkDiGfi0WQRjEoLEQRm4GtmJ2hPEWpzhsOhrTjp9tazESfjDtQKmWS9uC73Kvk1WmKhQIV6XsQ8JPHEuJJwmhlWUgTtDlI289bVfpee0bYVb3m0Nqptn6Gjxv2cWhKZFBZ0XjeLh16Bj/69W8zyJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a9bd9cd-1828-421b-7256-08df5c9600f6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:32:24.2271 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8qxUoYqXhGqpPkFr1LUu/TUmyFL0Qy2fTmwrBGGq7XWZuuxWvpw06MRbURYkdelx2DFpf++sBB8if/X21b90JA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFDA283F46A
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

On Thu, Dec 17, 2026 at 06:42:09PM +0530, Himal Prasad Ghimiray wrote:
> For non-atomic faults, __xe_svm_handle_pagefault() retries get_pages
> errors (-EOPNOTSUPP, -EFAULT, -EPERM) with no limit, because
> !ctx.devmem_only is always true. Some of these errors never go away.
> For example, a writable MAP_SHARED memfd that is truncated to 0 bytes
> returns -EFAULT on every attempt. The page fault worker then spins
> while holding vm->lock until the process is killed.

Do we have IGT for this? I'm guessing clearly not as we would've catch
this one. Can we add one for this?

> 
> Allow at most 3 get_pages attempts. Atomic faults behave as before,
> because migrate_try_count already limits them to 3 attempts.
> 

I think this is reasonable approach.

One this I noticed is we don't have xe_pagefault_set_error / mnemonic
when get_pages fails, we should probably add that is a follow up.

Anyways this LGTM:
Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Fixes: ab498828fad7 ("drm/xe: Add SVM range invalidation and page fault")
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_svm.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57..0a2e2f847f16 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -1289,6 +1289,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>  	struct drm_pagemap *dpagemap;
>  	struct xe_tile *tile = gt_to_tile(gt);
>  	int migrate_try_count = ctx.devmem_only ? 3 : 1;
> +	int get_pages_try_count = 3;
>  	ktime_t start = xe_gt_stats_ktime_get(), bind_start, get_pages_start;
>  	int err = 0;
>  
> @@ -1384,7 +1385,9 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>  	/* Corner where CPU mappings have changed */
>  	if (err == -EOPNOTSUPP || err == -EFAULT || err == -EPERM) {
>  		ctx.timeslice_ms <<= 1;	/* Double timeslice if we have to retry */
> -		if (migrate_try_count > 0 || !ctx.devmem_only) {
> +		/* Bound retries: some failures, e.g. SIGBUS on a truncated file, are permanent */
> +		if (--get_pages_try_count > 0 &&
> +		    (migrate_try_count > 0 || !ctx.devmem_only)) {
>  			drm_dbg(&vm->xe->drm,
>  				"Get pages failed, falling back to retrying, asid=%u, gpusvm=%p, errno=%pe\n",
>  				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
> -- 
> 2.43.0
> 
