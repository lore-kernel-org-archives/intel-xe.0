Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2535606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 02:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QU9TguPA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B036A10E439;
	Tue, 22 Dec 2026 02:17:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 855F610E473
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 02:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797905874; x=1829441874;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=NkQE+9u2EGrMfVjFX/8oFOmTiNeVJ8rYFNR3YO6eAVM=;
 b=QU9TguPAWW9RwLv5QyJBYM8kYRk0UUTyQvfw1xQynTwcS7hQUvwA6gCx
 WzI1EoM/z05K7vR+Tzro/9x+JJMUXLqhYVLnQTxheE0o//dwU0LL91OCI
 Wh5GAVzYz/7DeTCc+GLTvaDlluBjI8S6b3AqJZOYXbDew1Wbc7Z8k1Uhe
 Y179uZ7kDCavhcdZP4JPG9toTu78RFtEax0ZTti2hKsGHNf02PPhSf0QN
 Q5djjRwoUjKIPvXP7ncX3rBFLJu6iZH069UfW0Sk/pDpYK5pq4bECC32F
 A83gc56HQH0rsBNpYXuFOhyBmxxvsEwDygjzDULRACBdM1StYw6mfDtUH w==;
X-CSE-ConnectionGUID: 0H81151/ROK1jtsjo6loyA==
X-CSE-MsgGUID: Enx8oZrDRD+bJKkJ6mGJPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6920824"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6920824"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 18:17:54 -0800
X-CSE-ConnectionGUID: xhxIro68RpC0zuRvc8zNuw==
X-CSE-MsgGUID: I/aW+pymTty7cE0rv9NxZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18846040"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 18:17:53 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:17:52 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 18:17:52 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.29) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:17:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x3Z9/zSYdQSIqww5TXGSeLwo0d41C6yZ4B/uS2p6xGn8hGByDZ4YbQwHNf7bYF9LS2F8Ry7dG90eYyMfb2Uunc5QWd39PGjW42mvaRYT30FYlxTuToQN2jvxycJ26PiUlPHIi4KKMgTA1gljSO7Wf6mtAVRZSudCpRiQ0wB33WrKIOKYRe4B3kwPhwiwKwjbuBVxRiQd9c+CrgcHZm5fhU83aMU/2m5+p9tw4jzwCM1v9KxlAJLwQIfVfhewQfBV3xhAKKAix75ANI/dPoHB0cvN0r3cON51D8hBZoaN1aGyWqhqpv6xCwmNgLxbAMFOoHY0PL0lme65QlodzdS31Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NkQE+9u2EGrMfVjFX/8oFOmTiNeVJ8rYFNR3YO6eAVM=;
 b=ZXRW80tyCjJCFbWobIE5LQIWpkGjPrqot3ZvV22KUrbfz8KPjCKHQAUbtOvBwy9Q8YXHYIqXz2WhYC2+e0XNhooymL8HPf8mehwlB3EZ7JmG8GcxNQcopxAuxqswfhlesK6UMQBrH5wz/k+DjUMAXzb+MBCs/pQK9UXwDB9y18zSKAVrKqoDBoBz69zHUDMh9HgDMOv7oFFnPdC5l7QCLGdqrxxjl+QnH7hRfVScMislSePC0Enwu+ZI8xtl4k2xO8P/JsqQRRePmEHRonc/eHGIDhBva8wU/rZcj4JsDKTH7FuPKnvjytQKhKxrfn6ULKl1r9OEii8RAnpzJt1AHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB4847.namprd11.prod.outlook.com (2603:10b6:a03:2d9::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 02:17:35 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:17:34 +0000
Date: Mon, 21 Dec 2026 18:17:32 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 1/2] drm/xe/svm: Use drm_dbg for get_pages retry exhaustion
Message-ID: <ayndvFA091IrzJLu@gsse-cloud1.jf.intel.com>
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: BYAPR02CA0008.namprd02.prod.outlook.com
 (2603:10b6:a03:54::37) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB4847:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ac8a81b-6e9a-4059-10c3-08df5fd1bdbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|6133799003|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: cIevsFkjY/NzNjazVhIhXwGxsDWueQWHO3kW8uuOnBoQ00qKDRjx0HlPInPj6K+3Vkx0DiRYUBYItOUUFMwaYwezuCgC5lj6HDNjXPpwTPMCARn5O7ZaFdQfxYqE2u+mhjZDgY9Iuh9L/MefdbslDyXw20AfaEzIG9q2FJ1VimI5PybEMlnlZBW3wTNUkKIfK9cvza0SQ21L2VZhOFw8m6axrbz9MYPbSqvDObUNrIMFoRUKLPKZb+gTQaW0SOOwtrabYFt6qXF9sbQt5XiHQHjMtiAQ6WT153QGa25TUeAKNxA7dfwMITFiNjGnCXM0yeBNaA7G5AweSnNiw+94os8QpUvDcq2VtxRcMkKrCgTj3CKurSjTbXE4Sukz3J877VLvPa88yV5HN8KvtDVDDcwI8dq0HHtabJnw621ON2InNJZI+Acc3/zOo1fO3rFI6CjAKTnl4ByPL96CE+7zGyEKMrTsngZ9pC1SnrGu9OvnXxGY1ozHGbVAtzFK2A/zKp5U/e6UcUqtE/BFstPqpeTFz4KOi4lppwG1SLoWZ1D3Yn/ewqTAXIv2elyQwr9tIHqN/n+2w5z6RnfKk3byzQ2F5eUU3K2oMz8Nb37yPMGpRioaUymGgYnZLZdEC6tiXyTHLEogxZAq0xVxfjwbJUZbaVIKEVYKI+NEMgjvp4Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HrD6928pdCjp35ZybMlq8ZhdAmyUpqXd1sM7H12abBzMgMO4UH0mxkpyCUns?=
 =?us-ascii?Q?QnN6NNfmbHcY60CzICntrLKnI11g9F1BJK2lYgHX+6P6HN64hv0QrMi0brY0?=
 =?us-ascii?Q?7dcqf9ApZDlkKKybB1tTjnF2t6eX0Rj6HAgjvsHs7QyPdA/4f4HtFQJR9/Qd?=
 =?us-ascii?Q?NGpCgNNNcAG8F4JYYR43Xk7Dx+bEAqFkHWHcsZd2f9eMgE0QRS1KGsX8kq0T?=
 =?us-ascii?Q?k5mjFEN3dkMskYqK/UOSX666adCjppE3M6D1+DchVBNXsVUTFbti0zMMxWdk?=
 =?us-ascii?Q?zRrnDcJoyphnjGlq+jRgvRhGEdKfvSSghMvQIrpwyA9musAulprBtzIuHvOU?=
 =?us-ascii?Q?t8ATXNwWkYwCJImfZckq1gEDkejqr2jewjH7u7zuZ8IUvzOmvdmizt/1xOU+?=
 =?us-ascii?Q?a/fqFipUJgbfOgMIk2BY2x1yzYjAsYl2QEAjL5u1/9DmrMBqPJGTXWr4jJqy?=
 =?us-ascii?Q?VKU/r2Voqb0k3cNFBgnSw+DwDYP9wzTa8v+2e1RFWCVIrG0IFI6CE/otXw/x?=
 =?us-ascii?Q?9Qm+n5WVB4Gq5cnfZMGl2dh+KEq/6tH1sQNPV+HoYlvuysuINtbSsIgOVUb5?=
 =?us-ascii?Q?1LACXaCROok5D2RhChTWiAX/EjYsqFg7Muc59O/rB8AKn21ztFiAkv9GRffx?=
 =?us-ascii?Q?gjiKFf+Bj10WvRntaU2xa/L3tDSoSnmVJRH+owjf06jA04PUDxW53ruK4dKE?=
 =?us-ascii?Q?pf4LT0p+Rnlh/zMZ50kAJqHeSKYLV5OlNfgIu4uTSn2e6/+p75Y1bAnU4bDA?=
 =?us-ascii?Q?AYQNTnZT5bpwGu/iawbR1FPW+mOvMkEhWfva/cQm6mUOd0++eqSkqstRSjuj?=
 =?us-ascii?Q?NjrG9VYVzoyvSshGaoo5KjCl0eVzH8NIgE3xiKMvZAdEOrdC2YpVfgH/t01f?=
 =?us-ascii?Q?CjPWUus3mX+4jBKmILRitks78hyeRbgLyo0/NEsTRlsa1TB//poxLzmdE3l1?=
 =?us-ascii?Q?BX7HsZ2YRevg622OnAzK/93uLfhHTXWzkk92JTM1QuXc7D+V8LC/Db6TybR6?=
 =?us-ascii?Q?D3pXLUpRKzJW+z7/ThA60jPJyHnhP3U4kXXMyruvlbxb4tNtVFjzZ7/ySiZU?=
 =?us-ascii?Q?QUGli0mrPKUb4KoNZxGqFZq9z55TD+lhKz8hIKUaG77D+sE5/2AJvtCzc3mr?=
 =?us-ascii?Q?sVcLByXRWKdHL/pDKUl4JluXBZ1pCzlqzm6UAyObf7AeuPN5ZiJOLQLSQpQ6?=
 =?us-ascii?Q?0UxfTmfNFlbhK4YyBiPCCZbV3qoDMZ8xjcaoE2odPWtRvFdpXMGYibwFKv9F?=
 =?us-ascii?Q?/RxjGxZuusTKJdcV+wd26lGxj4XvJcn75V4FjAqcnvYyqHXBwtONoQDg/0Ol?=
 =?us-ascii?Q?//vJabHH1usG0vs0cnTrzHShxcFacWOkbO4GXHAf/DQdwFONSUHuF1aQ5R2J?=
 =?us-ascii?Q?lNSByLD+uNs5FkSaQ/wNLCwdhm/dJ5c3H6op09hlDnd/oyYIr2EY7ZTvc9pv?=
 =?us-ascii?Q?IliP2p1RDHHvcPmBWcxMM8wg4rGWeSO4fAJlWnTJbCiY+uFBDpDjy8S8J6vR?=
 =?us-ascii?Q?IDuJ+3cyEkY6dhBY0LhGrj7Kg+1UxaTZ4Cw1Xp7h6B6z3sk+IxzpqHfgjcyf?=
 =?us-ascii?Q?VNJcYlyeYtP0c9XcPx8ImdkMkuHgaqP4MJCPpMlKgkiy0iC55hT4yqOJjCxh?=
 =?us-ascii?Q?l8rCYxV6S8JIpZxjIkXyAERD6PRE0f2qNPWGTHBSI8iJ0xBSEIe5Q633NUh7?=
 =?us-ascii?Q?7/tHBLqsOtWLVhIfJcg97xUbod4UIvuzd6IxBMdFcr08G1bS++zmkaiLAGYh?=
 =?us-ascii?Q?MLpC471/BKX8CNDt+IHd/pZmQ63C4HY=3D?=
X-Exchange-RoutingPolicyChecked: nz4j8vdGQQfm+/mmMGMItQM1vLw+Hz7OeMr7LMW+Hu48l6CSEXO/na/OBBTQ8Pm81E7KEU+Wo/qeXDGBnxIlkZH2s0b7lIcBDGx0GC4DSX29JKIdTLJnfTKMWHUh1O6HAIa8addEayWRCzRdaG3etnl3nJiDaApKjnTRX7m52e30acvjfll1FEtPDwgfJJpME8a7EVGKmCY4GdrIdbKV4rEah1ier17NTt1KDuh+VNLJVD0xEZEuZbV8hpj2e7O49ZKseSHe3qQUx4rgjnX9crWf1ufznv1jtjdauHm2afmmwTwzEHzra2Ty5HKzN5aWEES60iWaKwBykdo+DeEa4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ac8a81b-6e9a-4059-10c3-08df5fd1bdbc
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 02:17:34.8767 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tct2Z2Ud1JedwK6eo/JoVL1hZQcQ8Z1cjCQRhMYrm9c7/SS90ImIAz65HBFhbilWVzevxBa/8rZcnKnT8xeG0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4847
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

On Fri, Dec 18, 2026 at 03:45:52PM +0530, Himal Prasad Ghimiray wrote:
> With bounded get_pages retries, non-atomic and prefetch faults can now
> reach the retry-exhaustion path. Logging there with xe_log_err() lets
> user-triggerable permanent failures (e.g. truncated memfd) flood dmesg
> and emit CPER records. Use drm_dbg() and leave severity policy to
> xe_pagefault_queue_work().
> 
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_svm.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index 0a2e2f847f16..e7ba7b4fc9bc 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -1394,9 +1394,9 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>  			range_debug(range, "PAGE FAULT - RETRY PAGES");
>  			goto retry;
>  		} else {
> -			xe_log_err(gt, PAGEFAULT, err,
> -				   "Get pages failed, retry count exceeded, ASID=%u, GPUVM=%s\n",
> -				   vm->usm.asid, vm->svm.gpusvm.name);
> +			drm_dbg(&vm->xe->drm,
> +				"Get pages failed, retry count exceeded, asid=%u, gpusvm=%p, errno=%pe\n",
> +				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
>  		}
>  	}
>  	if (err) {
> -- 
> 2.43.0
> 
